import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/core/theme/open_vts_theme.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/user/controllers/user_report_controller.dart';
import 'package:open_vts/features/user/models/user_report_model.dart';
import 'package:open_vts/features/user/screens/reports/report_choice_sheet.dart';
import 'package:open_vts/features/user/screens/reports/report_rows.dart';
import 'package:open_vts/features/user/screens/reports/user_report_workspace_screen.dart';
import 'package:open_vts/features/user/screens/reports/user_reports_catalog_screen.dart';
import 'package:open_vts/features/user/services/user_report_service.dart';
import 'package:open_vts/l10n/app_localizations.dart';
import 'package:open_vts/shared/models/user_role.dart';

class _Auth extends StateNotifier<AuthState> implements AuthController {
  _Auth()
      : super(AuthState.authenticated(CurrentUser(
            id: '11',
            name: 'Fleet Tester',
            email: '',
            role: UserRole.user,
            access: MobileAccess(loaded: true, features: {
              for (final key in MobileAccess.userFeatures) key: true
            }, reports: {
              for (final k in MobileAccess.userReports) k: true
            }))));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Service implements UserReportService {
  final reads = <String?>[];
  final created = <ReportInput>[];
  int polls = 0;
  ReportJob job(UserReportKey key, String status) => ReportJob(
      id: 'j1',
      key: key,
      status: status,
      progress: 0.5,
      count: 2,
      createdAt: DateTime(2026, 9, 1));
  @override
  Future<Json> options({String? groupId}) async => {
        'groups': [],
        'vehicles': [
          {'id': 1, 'name': 'Truck 1', 'plateNumber': 'QA-001'}
        ]
      };
  @override
  Future<Json> lookup(UserReportKey key, String search,
          {Json? scope, String? after, ApiReadCancellation? stop}) async =>
      {
        'items': [
          {
            'id': 11,
            'vehicleId': 1,
            'vehicle': 'Truck 1',
            'name': 'Fuel level',
            'dataType': 'FLOAT',
            'unit': 'L',
            'updatedAt': '2026-12-10T06:00:00Z'
          }
        ],
      };
  @override
  Future<ReportJob> create(ReportInput input, String zone) async {
    created.add(input);
    return job(input.report, 'QUEUED');
  }

  @override
  Future<ReportJob> status(String id) async {
    polls++;
    return job(created.single.report, 'COMPLETED');
  }

  @override
  Future<ReportPage> rows(String id,
      {String? after, ApiReadCancellation? stop}) async {
    reads.add(after);
    return ReportPage([
      {
        'vehicleId': 1,
        'vehicle': after == null ? 'Truck 1' : 'Truck 2',
        'date': '2026-09-01',
        'km': 23.5,
        'running': 3661000
      }
    ], after == null ? '1' : null);
  }

  @override
  void dispose() {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _mount(_Service service, UserReportKey key,
    {Locale locale = const Locale('en'),
    bool dark = false,
    double scale = 1,
    bool catalog = false}) {
  return ProviderScope(
      key: UniqueKey(),
      overrides: [
        authControllerProvider.overrideWith((ref) => _Auth()),
        userReportControllerProvider.overrideWith((ref) => UserReportController(
            service, UserReportKey.values,
            zone: () async => 'Asia/Kolkata')),
      ],
      child: MaterialApp(
          locale: locale,
          theme: dark ? OpenVtsTheme.dark : OpenVtsTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child!),
          home: catalog
              ? const UserReportsCatalogScreen()
              : UserReportWorkspaceScreen(reportKey: key)));
}

void main() {
  void size(WidgetTester t, Size s) {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = s;
    addTearDown(t.view.resetDevicePixelRatio);
    addTearDown(t.view.resetPhysicalSize);
  }

  testWidgets(
      'create once, resume polling, page forward and back on a small phone',
      (t) async {
    size(t, const Size(360, 720));
    final service = _Service();
    await t.pumpWidget(_mount(service, UserReportKey.r01));
    await t.pumpAndSettle();
    expect(service.created, isEmpty);
    await t.tap(find.text('Select vehicle'));
    await t.pumpAndSettle();
    await t.tap(find.text('Truck 1'));
    await t.pumpAndSettle();
    await t.tap(find.text('Generate Report'));
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
    expect(service.created.single.payload('Asia/Kolkata')['vehicleScope'],
        {'mode': 'single', 'vehicleId': '1'});
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await t.pump(const Duration(seconds: 8));
    expect(service.polls, 0);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pump(const Duration(seconds: 4));
    await t.pumpAndSettle();
    expect(service.polls, 1);
    expect(find.textContaining('1:01:01'), findsOneWidget);
    await t.tap(find.byTooltip('Next page'));
    await t.pumpAndSettle();
    expect(find.text('Truck 2'), findsOneWidget);
    await t.tap(find.byTooltip('Previous page'));
    await t.pumpAndSettle();
    expect(service.reads, [null, '1', null]);
    await t.tap(find.text('Truck 1'));
    await t.pumpAndSettle();
    expect(find.text('View journey'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
  testWidgets('sensor selection retains version and resets with vehicle scope',
      (t) async {
    size(t, const Size(360, 760));
    final service = _Service();
    await t.pumpWidget(_mount(service, UserReportKey.r06));
    await t.pumpAndSettle();
    await t.tap(find.text('Select vehicle'));
    await t.pumpAndSettle();
    await t.tap(find.text('Truck 1'));
    await t.pumpAndSettle();
    await t.tap(find.text('Sensors'));
    await t.pumpAndSettle();
    await t.tap(find.text('Truck 1 · Fuel level'));
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Done · 1'));
    await t.pumpAndSettle();
    await t.tap(find.text('Generate Report'));
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
    expect(service.created.single.filters['selections'], [
      {'id': 11, 'updatedAt': '2026-12-10T06:00:00Z'}
    ]);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    await t.tap(find.text('Single vehicle'));
    await t.pumpAndSettle();
    await t.tap(find.text('All vehicles').last);
    await t.pumpAndSettle();
    expect(find.text('Truck 1 · Fuel level'), findsNothing);
    await t.pump(const Duration(seconds: 5));
    expect(service.polls, 0);
  });
  testWidgets('catalog search remains usable with the landscape keyboard open',
      (t) async {
    size(t, const Size(720, 360));
    addTearDown(t.view.resetViewInsets);
    await t.pumpWidget(_mount(_Service(), UserReportKey.r01, catalog: true));
    await t.pumpAndSettle();
    await t.tap(find.byType(TextField));
    t.view.viewInsets = const FakeViewPadding(bottom: 190);
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    await t.enterText(find.byType(TextField), 'r08');
    await t.pumpAndSettle();
    expect(find.text('R08'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('selection sheet handles multi-select with keyboard in landscape',
      (t) async {
    size(t, const Size(720, 360));
    addTearDown(t.view.resetViewInsets);
    await t.pumpWidget(_mount(_Service(), UserReportKey.r01));
    await t.pumpAndSettle();
    final context = t.element(find.byType(UserReportWorkspaceScreen));
    final result = pickReportItems(context, title: 'Choose vehicles', items: [
      {'id': 1, 'name': 'Truck 1'}
    ]);
    await t.pumpAndSettle();
    await t.tap(find.byType(TextField).last);
    await t.enterText(find.byType(TextField).last, 'Truck');
    t.view.viewInsets = const FakeViewPadding(bottom: 218);
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.text('Truck 1').hitTestable(), findsOneWidget);
    final editor = find.byType(EditableText).last;
    expect(t.widget<EditableText>(editor).focusNode.hasFocus, isTrue);
    expect(t.widget<EditableText>(editor).controller.text, 'Truck');
    t.view.resetViewInsets();
    await t.pumpAndSettle();
    expect(t.widget<EditableText>(editor).controller.text, 'Truck');
    await t.tap(find.text('Truck 1'));
    await t.pumpAndSettle();
    await t.tap(find.textContaining('· 1').last);
    await t.pumpAndSettle();
    expect((await result)!.single['id'], 1);
  });
  for (final (s, locale, dark, scale) in [
    (const Size(320, 568), 'pt', false, 2.0),
    (const Size(430, 932), 'es', true, 1.3),
    (const Size(600, 800), 'hi', false, 1.5),
    (const Size(768, 1024), 'ar', true, 2.0),
    (const Size(1024, 768), 'en', false, 1.0),
    (const Size(320, 640), 'ar', true, 1.5),
    (const Size(720, 360), 'en', false, 1.0),
    (const Size(800, 1050), 'hi', false, 1.2),
    (const Size(390, 820), 'fr', true, 1.0)
  ]) {
    testWidgets('all permitted workspaces lay out in $locale on $s', (t) async {
      size(t, s);
      final service = _Service();
      for (final k in UserReportKey.values) {
        await t.pumpWidget(_mount(service, k,
            locale: Locale(locale), dark: dark, scale: scale));
        await t.pumpAndSettle();
        expect(find.text(k.code), findsOneWidget, reason: k.code);
        await t.drag(find.byType(ListView).first, const Offset(0, -600));
        await t.pumpAndSettle();
        expect(t.takeException(), isNull, reason: k.code);
      }
      expect(service.created, isEmpty);
    });
  }
  test('invalid map coordinates are skipped and path breaks survive', () {
    final paths = journeyPaths({
      'paths': [
        [
          [28, 77],
          [29, 77]
        ],
        [
          [150, 800],
          ['err', 45],
          [28.3, 77.4]
        ]
      ]
    });
    expect(paths.map((v) => v.length), [2, 1]);
    expect(paths.last.first.latitude, 28.3);
  });
}
