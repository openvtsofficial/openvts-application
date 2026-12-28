import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/providers/core_providers.dart';
import 'package:open_vts/core/storage/local_cache.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/notifications/models/app_notification.dart';
import 'package:open_vts/features/notifications/models/notification_center_state.dart';
import 'package:open_vts/features/notifications/widgets/notification_center_view.dart';
import 'package:open_vts/features/user/models/user_share_track_link_model.dart';
import 'package:open_vts/features/user/screens/track_links/widgets/user_share_track_link_card.dart';
import 'package:open_vts/l10n/app_localizations.dart';
import 'package:open_vts/shared/models/user_role.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Auth extends StateNotifier<AuthState> implements AuthController {
  _Auth()
      : super(const AuthState.authenticated(CurrentUser(
            id: 'local',
            name: 'Operator',
            email: '',
            role: UserRole.user,
            access: MobileAccess(
                loaded: true, features: {'maps': true, 'vehicles': true}))));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _mount(WidgetTester tester, Widget child, String locale) async {
  await tester.binding.setSurfaceSize(const Size(300, 568));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  SharedPreferences.setMockInitialValues({});
  final local = LocalCache(await SharedPreferences.getInstance());
  await tester.pumpWidget(ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => _Auth()),
        localCacheProvider.overrideWithValue(local),
      ],
      child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(2)),
                child: child!,
              ),
          home: Scaffold(body: child))));
  await tester.pumpAndSettle();
}

void main() {
  for (final locale in ['en', 'hi', 'ar', 'fr']) {
    testWidgets('long vehicle alert opens and marks only that row in $locale',
        (tester) async {
      final marked = <int>[];
      final notification = AppNotification.fromJson({
        'id': 19,
        'title': 'Geofence warning',
        'message': 'Vehicle entered the zone. ' * 18,
        'vehicle': {'id': 42, 'name': 'Test bus', 'plateNumber': 'ABC123'},
        'metadata': {
          'address': 'Station Road',
          'speedKph': 12,
          'privateField': 'hidden'
        },
        'createdAt': '2026-01-01T12:34:56Z',
        'isRead': false,
      });
      expect(notification.vehicleId, 42);
      expect(notification.plateNumber, 'ABC123');
      await _mount(
          tester,
          NotificationCenterView(
            state: NotificationCenterState(
                items: [notification], unreadCount: 12345, hasMore: false),
            onRefresh: () async {},
            onRetry: () async {},
            onLoadMore: () async {},
            onUnreadOnlyChanged: (_) {},
            onMarkAllAsRead: () async {},
            onMarkAsRead: (id) async {
              marked.add(id);
            },
          ),
          locale);
      final title = find.text('Geofence warning');
      await tester.scrollUntilVisible(title, 150,
          scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
      await tester.tap(title);
      await tester.pumpAndSettle();
      expect(marked, [19]);
      expect(find.text('Station Road'), findsOneWidget);
      expect(find.text('hidden'), findsNothing);
      expect(find.byIcon(Icons.map_outlined), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
    testWidgets('share and adjacent link actions fit narrow $locale display',
        (tester) async {
      final link = UserShareTrackLink.fromJson({
        'id': 'test',
        'uniqueCode': 'ABC' * 18,
        'isActive': true,
        'expiryAt': '2025-10-06T12:00:00Z',
        'createdAt': '2025-10-01T12:00:00Z',
        'vehicles': [
          {'id': 5, 'name': 'Long vehicle name ' * 10, 'plateNumber': 'ABC123'}
        ],
      });
      await _mount(
          tester,
          SingleChildScrollView(
              child: Padding(
            padding: const EdgeInsets.all(16),
            child: UserShareTrackLinkCard(
                link: link,
                publicUrl: 'https://example.test/track/abc',
                onCopy: () {},
                onOpen: () {},
                onQr: () {},
                onEdit: () {},
                onDelete: () {}),
          )),
          locale);
      final share = find.byKey(const ValueKey('share-track-url'));
      await tester.ensureVisible(share);
      await tester.pumpAndSettle();
      expect(share.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
