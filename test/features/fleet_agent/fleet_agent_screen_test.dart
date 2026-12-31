import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/config/app_config.dart';
import 'package:open_vts/core/providers/core_providers.dart';
import 'package:open_vts/core/providers/shared_preferences_provider.dart';
import 'package:open_vts/core/router/route_paths.dart';
import 'package:open_vts/core/storage/storage_keys.dart';
import 'package:open_vts/core/storage/token_storage.dart';
import 'package:open_vts/core/theme/open_vts_theme.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_api.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_controller.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_screen.dart';
import 'package:open_vts/features/fleet_agent/fleet_voice.dart';
import 'package:open_vts/features/user/screens/user_home_screen.dart';
import 'package:open_vts/l10n/app_localizations.dart';
import 'package:open_vts/shared/models/user_role.dart';
import 'package:open_vts/shared/widgets/open_vts_role_home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Auth extends StateNotifier<AuthState> implements AuthController {
  _Auth(CurrentUser user) : super(AuthState.authenticated(user));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Storage extends Fake implements TokenStorage {
  _Storage(this.cachedActiveSession);
  @override
  final RoleSession cachedActiveSession;
}

class _Api extends Fake implements FleetAgentApi {
  @override
  void cancelPending() {}
}

class _ButtonController extends FleetAgentController {
  _ButtonController([String language = 'en'])
      : super(_Api(), FleetVoice(), language);
  final changes = <bool>[];
  @override
  bool get floatingEnabled => changes.isNotEmpty && changes.last;

  @override
  Future<bool> setFloating(bool enabled) async {
    changes.add(enabled);
    notifyListeners();
    return true;
  }
}

void _permission(WidgetTester tester, List<String> calls,
    {required bool Function() allowed, bool opens = true}) {
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    const MethodChannel('openvts/fleet_voice'),
    (call) async {
      calls.add(call.method);
      return switch (call.method) {
        'panelAllowed' => allowed(),
        'panelSettings' => opens,
        _ => false,
      };
    },
  );
}

Future<void> _resume(WidgetTester tester) async {
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
  await tester.pump();
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  await tester.pumpAndSettle();
}

class _Conversation extends FleetAgentController {
  _Conversation() : super(_Api(), FleetVoice(), 'en');

  @override
  bool get inConversation => true;
}

const _user = CurrentUser(
  id: '7',
  name: 'Manager',
  email: '',
  role: UserRole.user,
  access: MobileAccess(
    loaded: true,
    features: {'maps': true, 'routeOptimization': true},
  ),
);

Widget _app(Widget home, {bool dark = false, double scale = 1}) => MaterialApp(
      theme: OpenVtsTheme.light,
      darkTheme: OpenVtsTheme.dark,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: home,
    );

Future<void> _show(WidgetTester tester, FleetAgentController controller,
    {bool dark = false, double scale = 1}) async {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = const Size(320, 700);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(ProviderScope(overrides: [
    authControllerProvider.overrideWith((_) => _Auth(_user)),
    fleetAgentControllerProvider.overrideWith((_) => controller),
  ], child: _app(const FleetAgentScreen(), dark: dark, scale: scale)));
  await tester.pumpAndSettle();
}

RoleSession _session(CurrentUser user, String origin) {
  final claims = jsonEncode({
    'tokenUse': 'access',
    'sid': 'session-7',
    'signInOrigin': origin,
  });
  final payload = base64Url.encode(utf8.encode(claims)).replaceAll('=', '');
  return RoleSession(
    role: user.role,
    user: user,
    accessToken: 'header.$payload.signature',
    refreshToken: '',
  );
}

Future<void> _tap(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

void main() {
  for (final (role, origin) in [
    (UserRole.user, 'direct'),
    (UserRole.subuser, 'direct'),
    (UserRole.user, 'delegated'),
  ]) {
    testWidgets('Fleet Agent home placement for ${role.name} / $origin',
        (tester) async {
      final user = _user.copyWith(role: role);
      final session = _session(user, origin);
      SharedPreferences.setMockInitialValues({
        StorageKeys.apiBaseUrlOverride: AppConfig.defaultApiBaseUrl,
      });
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(ProviderScope(overrides: [
        authControllerProvider.overrideWith((_) => _Auth(user)),
        tokenStorageProvider.overrideWithValue(_Storage(session)),
        sharedPreferencesProvider.overrideWithValue(prefs),
      ], child: _app(const UserHomeScreen())));
      await tester.pumpAndSettle();
      final items =
          tester.widget<OpenVtsRoleHome>(find.byType(OpenVtsRoleHome)).items;
      final routes = items.map((item) => item.route).toList();
      if (origin == 'delegated') {
        expect(routes, isNot(contains(RoutePaths.userFleetAgent)));
      } else {
        final entry = items
            .singleWhere((item) => item.route == RoutePaths.userFleetAgent);
        expect(entry.enabled, isTrue);
        if (role == UserRole.user) {
          expect(routes, contains(RoutePaths.userOperations));
          expect(items.indexOf(entry),
              routes.indexOf(RoutePaths.userOperations) + 1);
        } else {
          expect(routes, isNot(contains(RoutePaths.userOperations)));
        }
      }
    });
  }

  testWidgets('Light mode offers a floating button and editable example',
      (tester) async {
    final controller = FleetAgentController(_Api(), FleetVoice(), 'en')
      ..language = 'en';
    await _show(tester, controller);
    expect(find.text('Floating button'), findsOneWidget);
    expect(find.byType(Switch), findsOneWidget);
    await tester.tap(find.byTooltip('Mute answers'));
    await tester.pump();
    expect(controller.readAloud, isFalse);
    final example = find.text('Where is my vehicle?');
    await tester.scrollUntilVisible(example, 160,
        scrollable: find
            .descendant(
                of: find.byType(ListView), matching: find.byType(Scrollable))
            .first);
    await tester.pumpAndSettle();
    await tester.tap(example);
    await tester.pump();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'Where is my vehicle?');
    expect(controller.phase, AgentPhase.idle);
    await tester.tap(find.byTooltip('New question'));
    await tester.pump();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty);
  });

  testWidgets('a single floating switch never starts audio or asks at launch',
      (tester) async {
    final controller = _ButtonController();
    final calls = <String>[];
    _permission(tester, calls, allowed: () => true);
    await _show(tester, controller);
    expect(calls, isEmpty);
    expect(find.byType(Switch), findsOneWidget);
    expect(find.text('Floating button'), findsOneWidget);
    expect(find.textContaining('20 seconds after each answer'), findsOneWidget);
    expect(find.textContaining('Android closes Open VTS'), findsOneWidget);
    expect(controller.floatingEnabled, isFalse);
    await _tap(tester, find.byType(Switch));
    expect(controller.floatingEnabled, isTrue);
    await _tap(tester, find.byType(Switch));
    expect(controller.changes, [true, false]);
    expect(calls, ['panelAllowed']);
    expect(controller.voiceOn, isFalse);
  });

  for (final grant in [true, false]) {
    testWidgets('permission return consumed once, granted = $grant',
        (tester) async {
      var allowed = false;
      final controller = _ButtonController();
      final calls = <String>[];
      _permission(tester, calls, allowed: () => allowed);
      await _show(tester, controller);
      await _tap(tester, find.byType(Switch));
      expect(calls, ['panelAllowed', 'panelSettings']);
      expect(controller.changes, isEmpty);
      allowed = grant;
      await _resume(tester);
      expect(controller.floatingEnabled, grant);
      expect(controller.changes, grant ? [true] : isEmpty);
      if (!grant) {
        expect(find.textContaining('allow Open VTS'), findsOneWidget);
      }
      // Permission changes on a later, unrelated resume cannot enable it.
      allowed = true;
      await _resume(tester);
      expect(controller.floatingEnabled, grant);
      expect(controller.changes, grant ? [true] : isEmpty);
      expect(calls.where((c) => c == 'panelSettings'), hasLength(1));
      expect(controller.voiceOn, isFalse);
    });
  }

  testWidgets('settings unavailable leaves the switch off and retryable',
      (tester) async {
    final controller = _ButtonController();
    final calls = <String>[];
    var allowed = false;
    _permission(tester, calls, allowed: () => allowed, opens: false);
    await _show(tester, controller);
    await _tap(tester, find.byType(Switch));
    expect(controller.changes, isEmpty);
    expect(find.textContaining('allow Open VTS'), findsOneWidget);
    allowed = true;
    await _tap(tester, find.byType(Switch));
    expect(controller.changes, [true]);
    expect(find.textContaining('allow Open VTS'), findsNothing);
    allowed = false;
    await _resume(tester);
    expect(controller.changes, [true, false]);
    expect(controller.voiceOn, isFalse);
  });

  testWidgets('floating conversation explains when listening ends',
      (tester) async {
    _permission(tester, [], allowed: () => true);
    final controller = _Conversation()
      ..voiceOn = true
      ..phase = AgentPhase.listening;
    await _show(tester, controller);
    expect(find.text('Ask your next question'), findsOneWidget);
    expect(find.textContaining('20 seconds of silence'), findsOneWidget);
  });

  testWidgets('Hindi floating switch fits large text in dark mode',
      (tester) async {
    final controller = _ButtonController('hi');
    _permission(tester, [], allowed: () => true);
    await _show(tester, controller, dark: true, scale: 1.6);
    expect(find.text('बात करने के लिए माइक दबाएँ'), findsOneWidget);
    expect(find.text('फ़्लोटिंग बटन'), findsOneWidget);
    await _tap(tester, find.byType(Switch));
    expect(controller.floatingEnabled, isTrue);
    expect(controller.voiceOn, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Direct question shows live signal, warnings and numbered choices',
      (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('openvts/fleet_voice'), (call) async => false);
    final voice = FleetVoice();
    final controller = FleetAgentController(_Api(), voice, 'hi')
      ..voiceOn = true
      ..phase = AgentPhase.listening
      ..question = 'मेरी गाड़ी कहाँ है?'
      ..reply = const FleetReply(
        kind: 'clarify',
        language: 'hi',
        message: 'कौन सी गाड़ी?',
        choices: [FleetChoice(label: 'गाड़ी A', token: 'internal')],
      );
    await _show(tester, controller);
    expect(find.text('सुन रहा हूँ…'), findsOneWidget);
    expect(find.text('गाड़ी A'), findsOneWidget);
    expect(find.textContaining('internal'), findsNothing);
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('माइक से आवाज़ नहीं मिल रही'), findsOneWidget);
    voice.micLevel.value = .5;
    await tester.pump();
    expect(find.textContaining('माइक से आवाज़ नहीं मिल रही'), findsNothing);
    expect(find.bySemanticsLabel('माइक का स्तर'), findsOneWidget);
  });
}
