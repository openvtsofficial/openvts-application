import 'dart:io';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/core/providers/core_providers.dart';
import 'package:open_vts/core/storage/local_cache.dart';
import 'package:open_vts/core/theme/open_vts_theme.dart';
import 'package:open_vts/core/utils/date_time_formatter.dart';
import 'package:open_vts/core/utils/unit_formatter.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/user/controllers/user_providers.dart';
import 'package:open_vts/features/user/models/user_dashboard_model.dart';
import 'package:open_vts/features/user/screens/dashboard/user_dashboard_screen.dart';
import 'package:open_vts/features/user/screens/dashboard/widgets/user_dashboard_chart.dart';
import 'package:open_vts/features/user/screens/dashboard/widgets/user_dashboard_vehicle_selector.dart';
import 'package:open_vts/features/user/services/user_dashboard_service.dart';
import 'package:open_vts/l10n/app_localizations.dart';
import 'package:open_vts/shared/models/user_role.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _User extends StateNotifier<AuthState> implements AuthController {
  _User(bool allowMap)
      : super(AuthState.authenticated(CurrentUser(
            id: 'test',
            name: 'Demo',
            email: '',
            role: UserRole.user,
            access: MobileAccess(loaded: true, features: {
              'vehicles': true,
              'dashboard': true,
              'maps': allowMap
            }))));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Service extends UserDashboardService {
  _Service() : super(ApiClient(Dio()));
  final time = DateTime(2026, 12, 26, 10, 32);
  List<int> widgets = [1, 2, 4, 5];
  int requests = 0;
  bool sampled = false;
  bool multiple = false;
  bool largeFleet = false;
  bool invalidRange = false;
  String? lastDashboard;
  String? usageVehicle;
  int? topRange;
  @override
  Future<UserDashboardTopAssets> getTopPerformingAssets(
      {required DateTime from,
      required DateTime to,
      int limit = 10,
      bool forceRefresh = false}) {
    topRange = to.difference(from).inDays;
    return super.getTopPerformingAssets(
        from: from, to: to, limit: limit, forceRefresh: forceRefresh);
  }

  @override
  Future<List<UserDashboardListItem>> getDashboards() async {
    requests++;
    return [
      UserDashboardListItem(
          id: 'main',
          name: 'Main Dashboard',
          version: 1,
          updatedAt: DateTime(2026, 12, 1)),
      if (multiple)
        UserDashboardListItem(
            id: 'ops', name: 'Operations', version: 1, updatedAt: time)
    ];
  }

  @override
  Future<UserDashboardDetail> getDashboardById(String id) async {
    lastDashboard = id;
    return UserDashboardDetail.fromJson({
      'id': id,
      'name': id == 'ops' ? 'Operations' : 'Main Dashboard',
      'updatedAt': '2026-12-01T08:00:00',
      'config': {
        'widgets': [
          for (final i in widgets)
            {
              'id': 'widget$i',
              'type': 'component_$i',
              if (invalidRange && i == 9)
                'props': {'from': '2025-01-01', 'to': '2025-12-31'},
            }
        ],
      }
    });
  }

  @override
  Future<UserDashboardFleetStatus> getFleetStatus(
          {bool forceRefresh = false}) async =>
      UserDashboardFleetStatus.fromJson({
        'totalVehicles': largeFleet ? 4000 : 52,
        if (largeFleet) 'serviceRestricted': 10,
        'withDevice': largeFleet ? 3988 : 50,
        'noDevice': 2,
        'buckets': {
          'total': largeFleet ? 3988 : 50,
          'running': largeFleet ? 3966 : 28,
          'idle': 5,
          'stopped': 11,
          'inactive': 4,
          'noData': 2,
          'connected': largeFleet ? 3971 : 33
        },
        'updatedAt': time.toIso8601String(),
      });
  final km = [235.0, 572.5, 400.0, 718.0, 603.0, 879.0, 312.0];
  final hours = [7.5, 13.0, 6.0, 26.0, 22.5, 30.0, 15.0];
  final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  @override
  Future<UserDashboardUsageLast7Days> getUsageLast7Days(
      {String? vehicleId, bool forceRefresh = false}) async {
    usageVehicle = vehicleId;
    return UserDashboardUsageLast7Days.fromJson({
      if (sampled && vehicleId == null)
        'scope': {'sampled': true, 'selected': 50, 'available': 52},
      'points': [
        for (int i = 0; i < 7; i++)
          {
            'day': '2026-12-${20 + i}',
            'label': days[i],
            'drivenKm': km[i],
            'engineHours': hours[i]
          }
      ],
      'totals': {
        'drivenKm': km.reduce((x, y) => x + y),
        'engineHours': hours.reduce((x, y) => x + y)
      },
      'updatedAt': time.toIso8601String()
    });
  }

  @override
  Future<UserDashboardWeeklyComparison> getWeeklyComparison(
          {String? vehicleId, bool forceRefresh = false}) async =>
      UserDashboardWeeklyComparison.fromJson({
        'points': [
          for (int i = 0; i < 7; i++)
            {
              'dayIndex': i,
              'label': days[i],
              'thisWeek': {'drivenKm': km[i], 'engineHours': hours[i]},
              'lastWeek': {
                'drivenKm': km[6 - i] * .8,
                'engineHours': hours[6 - i] * .85
              }
            }
        ],
        'totals': {
          'thisWeek': {
            'drivenKm': km.reduce((x, y) => x + y),
            'engineHours': 120
          },
          'lastWeek': {
            'drivenKm': km.reduce((x, y) => x + y) * .8,
            'engineHours': 102
          }
        },
        'updatedAt': time.toIso8601String()
      });
}

const _capture = String.fromEnvironment('DASHBOARD_CAPTURE');
const _key = ValueKey('dashboard-test');

Future<void> _shot(WidgetTester tester, String tag) async {
  if (_capture.isEmpty) return;
  final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(_key));
  await tester.runAsync(() async {
    final photo = await boundary.toImage(pixelRatio: 1.0);
    final data = await photo.toByteData(format: ui.ImageByteFormat.png);
    await File('$_capture-$tag.png').writeAsBytes(data!.buffer.asUint8List());
    photo.dispose();
  });
}

Future<void> _open(WidgetTester tester, Size size,
    {bool dark = false,
    double scale = 1,
    Locale locale = const Locale('en'),
    _Service? service,
    bool allowMap = true,
    String units = 'KM'}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(ProviderScope(
      overrides: [
        localCacheProvider.overrideWithValue(LocalCache(prefs)),
        appDateFormatterProvider.overrideWithValue(const AppDateFormatter(
            datePattern: 'DD MMM YYYY', use24Hour: true)),
        unitFormatterProvider.overrideWithValue(UnitFormatter(units: units)),
        authControllerProvider.overrideWith((_) => _User(allowMap)),
        userDashboardServiceProvider.overrideWithValue(service ?? _Service()),
      ],
      child: RepaintBoundary(
          key: _key,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: dark ? OpenVtsTheme.dark : OpenVtsTheme.light,
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(
                    textScaler: TextScaler.linear(scale),
                    padding: const EdgeInsets.only(top: 32, bottom: 24)),
                child: child!),
            home: const UserDashboardScreen(),
          ))));
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    dotenv.testLoad(fileInput: 'USE_MOCK_DATA=true');
    final font = FontLoader('Inter');
    for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      font.addFont(rootBundle.load('assets/fonts/inter/Inter-$weight.ttf'));
    }
    await font.load();
    await (FontLoader('MaterialIcons')
          ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf')))
        .load();
  });

  testWidgets(
      'Seven explicit zero values stay inspectable without empty chart space',
      (tester) async {
    final service = _Service()..sampled = true;
    service.km.fillRange(0, 7, 0);
    service.hours.fillRange(0, 7, 0);
    await _open(tester, const Size(360, 800), service: service);
    final chart = find.byType(DashboardChart).first;
    expect(tester.getSize(chart).height, lessThan(90));
    expect(find.textContaining('20 Dec – 26 Dec'), findsOneWidget);
    await _shot(tester, 'zero');
    await tester.tap(chart);
    await tester.pumpAndSettle();
    expect(find.textContaining('23 Dec  ·  0.0 km'), findsOneWidget);
  });

  testWidgets('Inspect a day, toggle engine hours and filter a single vehicle',
      (tester) async {
    final service = _Service()..sampled = true;
    await _open(tester, const Size(360, 800), service: service);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Open map'), findsOneWidget);
    expect(find.textContaining('50 / 52'), findsOneWidget);
    final chart = find.byType(DashboardChart).first;
    expect(tester.getBottomLeft(chart).dy, lessThanOrEqualTo(776));
    await tester.tap(chart);
    await tester.pumpAndSettle();
    expect(find.textContaining('718.0 km'), findsOneWidget);
    await tester.tap(find.text('Engine hours').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('26.0 h'), findsOneWidget);
    await _shot(tester, 'hours');
    await tester.tap(find.byType(UserDashboardVehicleSelector).first);
    await tester.pumpAndSettle();
    expect(find.text('Clear'), findsNothing);
    expect(find.text('OVT-1002').hitTestable(), findsNothing);
    await _shot(tester, 'picker');
    await tester.tap(find.textContaining('Service Van').hitTestable().last);
    await tester.pumpAndSettle();
    expect(service.usageVehicle, '2');
    expect(find.textContaining('50 / 52'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'No map shortcuts without permission, dashboard refresh and selection stay usable',
      (tester) async {
    final service = _Service()..multiple = true;
    await _open(tester, const Size(390, 844),
        allowMap: false, service: service);
    expect(find.text('Open map'), findsNothing);
    expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
    final initial = service.requests;
    await tester.tap(find.byTooltip('Refresh dashboard'));
    await tester.pumpAndSettle();
    expect(service.requests, greaterThan(initial));
    await tester.tap(find.text('Main Dashboard'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Operations'));
    await tester.pumpAndSettle();
    expect(service.lastDashboard, 'ops');
    expect(find.text('Operations'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Large counts and restricted vehicles stay legible across rotation',
      (tester) async {
    final data = _Service()..largeFleet = true;
    await _open(tester, const Size(360, 800), service: data);
    expect(find.text('4,000'), findsOneWidget);
    expect(find.text('Restricted'), findsOneWidget);
    await _shot(tester, 'large');
    await tester.tap(find.text('Engine hours').first);
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(800, 360);
    await tester.pumpAndSettle();
    expect(
        tester.widget<DashboardChart>(find.byType(DashboardChart).first).metric,
        DashboardMetric.hours);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Too long saved day/night range is recoverable from its date control',
      (tester) async {
    final data = _Service()
      ..widgets = [9]
      ..invalidRange = true;
    await _open(tester, const Size(360, 800), service: data);
    expect(find.textContaining('60 days'), findsOneWidget);
    expect(find.text('Range'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Weekly, ranked distances and day selection respect miles',
      (tester) async {
    final service = _Service()..widgets = [4, 5];
    await _open(tester, const Size(390, 900), units: 'MILES', service: service);
    expect(find.text('53.7 mi'), findsOneWidget);
    await tester.tap(find.byType(DashboardChart));
    await tester.pumpAndSettle();
    expect(find.textContaining('446.1 mi'), findsOneWidget);
    await tester.tap(find.text('Engine hours'));
    await tester.pumpAndSettle();
    expect(find.textContaining('26.0 h'), findsOneWidget);
    await tester.tap(find.text('Last 30 Days'));
    await tester.pumpAndSettle();
    expect(service.topRange, 30);
    expect(tester.takeException(), isNull);
  });

  for (final sample in [('en', 1.6), ('hi', 1.0), ('ar', 1.0), ('es', 1.3)]) {
    testWidgets(
        'Narrow phone with optional widgets and text scaling ${sample.$1}',
        (tester) async {
      final service = _Service()..widgets = [6, 9, 1, 2, 3, 4, 5];
      await _open(tester, const Size(320, 720),
          dark: true,
          locale: Locale(sample.$1),
          scale: sample.$2,
          service: service);
      expect(tester.takeException(), isNull);
      await _shot(tester, 'small-${sample.$1}');
      for (var i = 0; i < 6; i++) {
        await tester.drag(find.byType(ListView).first, const Offset(0, -440));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  test(
      'Scope counters require a genuine subset and restricted counts survive nested responses',
      () {
    expect(
        DashboardSample.parse(
            {'sampled': false, 'available': 55, 'selected': 50}),
        isNull);
    expect(
        DashboardSample.parse(
            {'sampled': true, 'available': 50, 'selected': 50}),
        isNull);
    expect(
        UserDashboardFleetStatus.fromJson({
          'buckets': {'serviceRestricted': 4}
        }).serviceRestricted,
        4);
  });

  for (final size in [const Size(360, 800), const Size(800, 1024)]) {
    for (final dark in [false, true]) {
      final tag = '${size.width.toInt()}-${dark ? "dark" : "light"}';
      testWidgets('Dashboard $tag', (tester) async {
        await _open(tester, size, dark: dark);
        expect(tester.takeException(), isNull);
        expect(find.text('52'), findsWidgets);
        Color? surfaceOf(String name) => tester
            .element(find.text(name))
            .findAncestorWidgetOfExactType<Material>()
            ?.color;
        expect(surfaceOf('Fleet Status'), isNotNull);
        expect(surfaceOf('Fleet Status'), surfaceOf('7-Day Usage'));
        await _shot(tester, tag);
        await tester.drag(
            find.byType(ListView).first, Offset(0, -size.height * .69));
        await tester.pumpAndSettle();
        await _shot(tester, '$tag-more');
        expect(tester.takeException(), isNull);
      });
    }
  }
}
