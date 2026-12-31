import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/core/api/api_exception.dart';
import 'package:open_vts/core/providers/core_providers.dart';
import 'package:open_vts/core/providers/network_status.dart';
import 'package:open_vts/core/router/route_paths.dart';
import 'package:open_vts/core/theme/open_vts_theme.dart';
import 'package:open_vts/core/utils/date_time_formatter.dart';
import 'package:open_vts/core/utils/unit_formatter.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/fleet_list/controllers/fleet_list_controller.dart';
import 'package:open_vts/features/fleet_list/models/fleet_entry.dart';
import 'package:open_vts/features/fleet_list/screens/fleet_list_screen.dart';
import 'package:open_vts/features/fleet_list/services/fleet_list_service.dart';
import 'package:open_vts/features/user/models/user_dashboard_model.dart';
import 'package:open_vts/features/user/screens/dashboard/widgets/user_dashboard_widget_registry.dart';
import 'package:open_vts/l10n/app_localizations.dart';
import 'package:open_vts/shared/models/user_role.dart';

const _access =
    MobileAccess(loaded: true, features: {'vehicles': true, 'maps': true});
const _user = CurrentUser(
    id: '7',
    name: 'Owner',
    email: 'owner@example.test',
    role: UserRole.user,
    access: _access);

class _Auth extends StateNotifier<AuthState> implements AuthController {
  _Auth() : super(const AuthState.authenticated(_user));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Map<String, dynamic> directoryRow(int id,
        {DateTime? time, bool blocked = false}) =>
    {
      'vehicleId': id,
      'vehicleNumber': 'MH 12 AB ${3400 + id}',
      'vehicleName': 'Delivery $id',
      'vehicleTypeSlug': id.isOdd ? 'truck' : 'car',
      'canViewLive': true,
      'service': {'liveAllowed': !blocked},
      'imei': 'device$id',
      'bindingVersion': 3,
      'serviceRevision': 5,
      'state': {
        'vehicleId': id,
        'sourceRevision': 'v1',
        'entityRevision': 1,
        'bindingVersion': 3,
        'speedKph': id.isOdd ? 52 : 0,
        'status': id.isOdd ? 'running' : 'stop',
        'serverTime': (time ?? DateTime.now()).toUtc().toIso8601String(),
        'ignition': id.isOdd,
        'latitude': 18.52,
        'longitude': 73.85,
      }
    };

class _Pending implements FleetListService {
  @override
  Future<Map<FleetStatus, int>> counts(String search, String scope) =>
      throw UnimplementedError();

  final pending = <Completer<FleetResults>>[];
  final cursors = <String?>[];
  @override
  Future<FleetResults> load(String search, FleetStatus status, String? cursor) {
    cursors.add(cursor);
    final next = Completer<FleetResults>();
    pending.add(next);
    return next.future;
  }

  @override
  void cancel() {}
  @override
  void dispose() {}
  @override
  Future<Map<FleetIdentity, double>> distances(List<FleetIdentity> vehicles) =>
      throw UnimplementedError();
}

Future<void> pumpDirectory(WidgetTester tester, List<RequestOptions> requests,
    {String language = 'en',
    bool dark = false,
    double scale = 1,
    double width = 390,
    double height = 844,
    List<Map<String, dynamic>>? sample,
    Map<String, dynamic>? history,
    String? exactHistoryError,
    Map<int, double> dailyKm = const {1: 18.6},
    bool previousBinding = false,
    Map<String, dynamic> Function(RequestOptions)? geocoder,
    String? dashboardType,
    bool miles = false}) async {
  dotenv.testLoad(fileInput: 'USE_MOCK_DATA=false');
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, height);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
  addTearDown(() => dio.close(force: true));
  dio.interceptors.add(InterceptorsWrapper(onRequest: (r, h) {
    requests.add(r);
    if (r.uri.path.endsWith('/history') &&
        r.queryParameters['maxPoints'] == 'all' &&
        exactHistoryError != null) {
      h.resolve(Response(requestOptions: r, statusCode: 200, data: {
        'action': false,
        'message': exactHistoryError,
        'data': null,
      }));
      return;
    }
    if (r.uri.path.startsWith('/geocoding/')) {
      h.resolve(Response(requestOptions: r, statusCode: 200, data: {
        'action': true,
        'data': geocoder?.call(r) ?? {'address': 'Test Road, Pune'},
      }));
      return;
    }
    if (r.uri.path.endsWith('/summary')) {
      h.resolve(Response(requestOptions: r, statusCode: 200, data: {
        'action': true,
        'data': {
          'scopeRevision': 'scope',
          'all': 101,
          'running': 54,
          'idle': 13,
          'stop': 26,
          'inactive': 21,
          'no_data': 0,
          'license_blocked': 1,
        },
      }));
      return;
    }
    final cursor = r.queryParameters['cursor'];
    final next = cursor == 'rev.100';
    final search = r.queryParameters['search'];
    final data = r.uri.path.endsWith('/history')
        ? history ?? {'segments': []}
        : r.uri.path.endsWith('/metrics')
            ? {
                'scopeRevision': 'scope',
                'rows': [
                  for (final id in r.queryParameters['ids']
                      .toString()
                      .split(',')
                      .map(int.parse))
                    if (dailyKm.containsKey(id))
                      {
                        'vehicleId': id,
                        'bindingVersion': previousBinding ? 2 : 3,
                        'serviceRevision': 5,
                        'imei': 'device$id',
                        'metricsAvailable': true,
                        'telemetry': {
                          'distanceToday': dailyKm[id],
                          'browserDayKey': r.queryParameters['dayKey']
                        }
                      }
                ]
              }
            : {
                'scopeRevision': 'scope',
                'queryRevision': 'rev',
                'rows': sample ??
                    (search == 'none'
                        ? []
                        : next
                            ? [directoryRow(101)]
                            : List.generate(100,
                                (i) => directoryRow(i + 1, blocked: i == 1))),
                'total': sample?.length ?? (search == 'none' ? 0 : 101),
                'pageStart': next ? 100 : 0,
                if (sample == null && search != 'none')
                  if (next)
                    'previousCursor': 'rev.0'
                  else
                    'nextCursor': 'rev.100',
              };
    h.resolve(Response(
        requestOptions: r,
        statusCode: 200,
        data: {'action': true, 'data': data}));
  }));
  final router = GoRouter(
      initialLocation:
          dashboardType == null ? RoutePaths.userList : '/dashboard',
      routes: [
        if (dashboardType != null)
          GoRoute(
              path: '/dashboard',
              builder: (_, __) => Scaffold(
                    body: SingleChildScrollView(
                        child: buildUserDashboardWidget(
                      config: UserDashboardWidgetConfig(
                          id: 'preview', type: dashboardType),
                      refreshTick: 0,
                    )),
                  )),
        GoRoute(
            path: RoutePaths.userList,
            builder: (_, __) => const FleetListScreen()),
        GoRoute(
            path: RoutePaths.userVehicleTracking,
            builder: (_, s) => Scaffold(
                body: Text('Target ${s.pathParameters['vehicleId']}'))),
        GoRoute(
            path: RoutePaths.userVehicleDetails,
            builder: (_, s) => Scaffold(
                body: Text('Details ${s.pathParameters['vehicleId']}'))),
        GoRoute(
            path: RoutePaths.userMap,
            builder: (_, __) => const Scaffold(body: Text('Fleet map'))),
      ]);
  addTearDown(router.dispose);
  await tester.pumpWidget(ProviderScope(
      overrides: [
        apiClientProvider
            .overrideWithValue(ApiClient(dio, activeUser: () => _user)),
        authControllerProvider.overrideWith((ref) => _Auth()),
        appDateFormatterProvider.overrideWithValue(AppDateFormatter(
            datePattern: 'dd/MM/yyyy', use24Hour: true, locale: language)),
        unitFormatterProvider
            .overrideWithValue(UnitFormatter(units: miles ? 'MILES' : 'KM')),
      ],
      child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: router,
          theme: dark ? OpenVtsTheme.dark : OpenVtsTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          locale: Locale(language),
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child!))));
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 200));
  await tester.pumpAndSettle();
}

extension on List<RequestOptions> {
  Iterable<RequestOptions> get geocoding =>
      where((r) => r.uri.path.startsWith('/geocoding/'));
  Iterable<RequestOptions> get metrics =>
      where((r) => r.uri.path.endsWith('/metrics'));
  Iterable<RequestOptions> get pages =>
      where((r) => r.uri.path.endsWith('/vehicles'));
}

void main() {
  for (final preview in [false, true]) {
    test(
        '${preview ? 'Dashboard preview' : 'List'} recovers only a transient failure on reconnect',
        () async {
      dotenv.testLoad(fileInput: 'USE_MOCK_DATA=false');
      final network = StreamController<bool>();
      final dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
      var calls = 0;
      dio.interceptors.add(InterceptorsWrapper(onRequest: (request, handler) {
        calls++;
        if (calls == 1) {
          return handler.reject(DioException(
              requestOptions: request, type: DioExceptionType.receiveTimeout));
        }
        if (calls == 3) {
          return handler.reject(DioException(
            requestOptions: request,
            type: DioExceptionType.badResponse,
            response: Response(requestOptions: request, statusCode: 403),
          ));
        }
        handler
            .resolve(Response(requestOptions: request, statusCode: 200, data: {
          'action': true,
          'data': {
            'rows': [directoryRow(1)],
            'total': 1,
            'pageStart': 0,
            'scopeRevision': 'scope',
            'queryRevision': 'rev',
          }
        }));
      }));
      final container = ProviderContainer(overrides: [
        offlineProvider.overrideWith((ref) => network.stream),
        authControllerProvider.overrideWith((ref) => _Auth()),
        apiClientProvider
            .overrideWithValue(ApiClient(dio, activeUser: () => _user)),
      ]);
      addTearDown(() async {
        container.dispose();
        await network.close();
        dio.close(force: true);
      });
      final list = preview ? fleetPreviewProvider(0) : fleetListProvider;
      final listener =
          container.listen(list, (_, __) {}, fireImmediately: true);
      network.add(true);
      await pumpEventQueue();
      expect(listener.read().failed, isTrue);
      network.add(false);
      await pumpEventQueue();
      expect(calls, 2);
      expect(listener.read().results?.total, 1);
      network.add(true);
      await pumpEventQueue();
      await container.read(list.notifier).refresh();
      network.add(false);
      await pumpEventQueue();
      expect(calls, 3);
      expect(listener.read().failed, isTrue);
      expect(listener.read().results, isNull);
    });
  }

  test(
      'List requires both capabilities, a matching workspace and a loaded snapshot',
      () {
    for (final role in [UserRole.user, UserRole.subuser]) {
      expect(_access.canAccessPath(role, RoutePaths.userList), isTrue);
      for (final missing in ['maps', 'vehicles']) {
        final access = MobileAccess(
            loaded: true, features: {..._access.features, missing: false});
        expect(access.canAccessPath(role, RoutePaths.userList), isFalse);
      }
      expect(_access.canAccessPath(role, RoutePaths.adminList), isFalse);
      expect(_access.canAccessPath(role, '/user/list/other'), isFalse);
    }
    expect(
        const MobileAccess.account()
            .canAccessPath(UserRole.admin, RoutePaths.adminList),
        isTrue);
    expect(
        const MobileAccess.account()
            .canAccessPath(UserRole.superadmin, RoutePaths.superadminList),
        isTrue);
    expect(
        const MobileAccess(loaded: true, navigation: {'maps', 'vehicles'})
            .canAccessPath(UserRole.team, RoutePaths.adminList),
        isTrue);
    expect(
        const MobileAccess(loaded: true, navigation: {'maps'})
            .canAccessPath(UserRole.team, RoutePaths.adminList),
        isFalse);
    expect(
        const MobileAccess.unavailable()
            .canAccessPath(UserRole.admin, RoutePaths.adminList),
        isFalse);
    expect(_access.canAccessPath(UserRole.driver, '/driver/list'), isFalse);
  });

  test('idle freshness, missing data, service denial and binding changes', () {
    final now = DateTime.utc(2026, 12, 15);
    final row = directoryRow(1, time: now);
    row['state']['speedKph'] = 3;
    row['groups'] = [
      {'name': 'North'},
      {'name': ' North '},
      null,
      {'name': ''}
    ];
    row['state']['odometer'] = 12231.6;
    row['state']['satellites'] = 10;
    FleetEntry entry() => FleetEntry.fromDirectory(row, 'scope', now);
    expect(entry().status, FleetStatus.idle);
    expect(entry().canTrack, isTrue);
    expect(entry().groups, ['North']);
    expect(entry().odometerKm, 12231.6);
    expect(entry().satellites, 10);
    row['imei'] = '';
    expect(entry().canTrack, isFalse);
    expect(entry().position, isNull);
    expect(entry().status, FleetStatus.noData);
    row['imei'] = 'device1';
    row['state']['serverTime'] =
        now.subtract(const Duration(seconds: 120)).toIso8601String();
    row['state']['status'] = 'running';
    row['state']['speedKph'] = 47;
    expect(entry().status, FleetStatus.stopped);
    row['state']['status'] = 'stop';
    expect(entry().status, FleetStatus.stopped);
    row['bindingVersion'] = 4;
    expect(entry().position, isNull);
    expect(entry().status, FleetStatus.noData);
    row['bindingVersion'] = 3;
    row['canViewLive'] = false;
    expect(entry().status, FleetStatus.restricted);
    expect(entry().groups, isEmpty);
    expect(entry().odometerKm, isNull);
    expect(entry().satellites, isNull);
    expect(entry().speed, isNull);
    expect(entry().metricsKey, isNull);
    row['isLicenseBlocked'] = true;
    expect(entry().status, FleetStatus.licenseBlocked);
    expect(entry().position, isNull);
    row['canViewLive'] = true;
    row['isLicenseBlocked'] = false;
    row['state']['serviceLiveUntil'] = now.toIso8601String();
    expect(entry().restricted, isTrue);
  });

  test(
      'late result ignored, expired cursor restarts once, access failure drops visible rows',
      () async {
    final service = _Pending();
    final c = FleetListController(service);
    addTearDown(c.dispose);
    final initial = c.refresh();
    c.filter(status: FleetStatus.running);
    const page = FleetResults([], 10, 0, null, 'rev.100');
    service.pending[1].complete(page);
    await Future<void>.delayed(Duration.zero);
    service.pending[0].complete(const FleetResults([], 999, 0, null, null));
    await initial;
    expect(c.state.results?.total, 10);
    final next = c.page(previous: false);
    service.pending[2]
        .completeError(const ApiException(message: 'expired', statusCode: 409));
    await Future<void>.delayed(Duration.zero);
    expect(service.cursors, [null, null, 'rev.100', null]);
    service.pending[3].complete(page);
    await next;
    final denied = c.refresh();
    service.pending[4].completeError(
        const ApiException(message: 'forbidden', statusCode: 403));
    await denied;
    expect(c.state.results, isNull);
    expect(c.state.failed, isTrue);
  });

  testWidgets(
      'uses inline addresses first and never exposes denied or stale locations',
      (tester) async {
    final requests = <RequestOptions>[];
    final current = directoryRow(1)..['address'] = 'Old location';
    current['state']['address'] = '  Central  Station  ';
    final denied = directoryRow(2, blocked: true)..['address'] = 'Hidden';
    final stale = directoryRow(3)..['address'] = 'Former tracker';
    stale['bindingVersion'] = 4;
    final unassigned = directoryRow(4)
      ..['imei'] = ''
      ..['address'] = 'No device';
    final formatted = directoryRow(5)..['formattedAddress'] = 'Wakad, Pune';
    await pumpDirectory(tester, requests,
        sample: [current, denied, stale, unassigned, formatted]);
    expect(find.text('Central Station'), findsOneWidget);
    expect(find.text('Wakad, Pune'), findsOneWidget);
    for (final hidden in [
      'Hidden',
      'No device',
      'Old location',
      'Former tracker'
    ]) {
      expect(find.text(hidden), findsNothing);
    }
    expect(requests.geocoding, isEmpty);
  });

  testWidgets(
      'identical positions use one lookup, cache through refresh and expand the address',
      (tester) async {
    final requests = <RequestOptions>[];
    final rows = [directoryRow(1), directoryRow(2)];
    await pumpDirectory(tester, requests, sample: rows);
    expect(requests.geocoding.single.uri.path, '/geocoding/reverse');
    expect(requests.geocoding.single.queryParameters,
        {'lat': 18.52, 'lng': 73.85});
    expect(find.text('Test Road, Pune'), findsNWidgets(2));
    final label = find.byKey(const ValueKey('fleet-location-1'));
    expect(tester.widget<Text>(label).maxLines, 2);
    await tester.tap(find.text('MH 12 AB 3401'));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(label).maxLines, isNull);
    await tester.tap(find.byTooltip('Refresh'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(requests.pages.length, 2);
    expect(requests.geocoding.length, 1);
    expect(find.text('Test Road, Pune'), findsNWidgets(2));
  });

  testWidgets(
      'refresh replaces a moved vehicle address and hides it after access is revoked',
      (tester) async {
    final requests = <RequestOptions>[];
    final row = directoryRow(1);
    await pumpDirectory(tester, requests,
        sample: [row],
        geocoder: (r) => {
              'address': r.queryParameters['lat'] == 18.52
                  ? 'First stop'
                  : 'Second stop'
            });
    expect(find.text('First stop'), findsOneWidget);
    Future<void> refresh() async {
      await tester.tap(find.byTooltip('Refresh'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
    }

    row['state']['latitude'] = 18.61;
    await refresh();
    expect(find.text('First stop'), findsNothing);
    expect(find.text('Second stop'), findsOneWidget);
    row['canViewLive'] = false;
    await refresh();
    expect(find.text('Second stop'), findsNothing);
    expect(find.byKey(const ValueKey('fleet-location-1')), findsNothing);
    expect(requests.geocoding.length, 2);
  });

  for (final digits in [2, 3]) {
    testWidgets(
        'matches unordered, deduplicated $digits-digit address cells by position',
        (tester) async {
      final requests = <RequestOptions>[];
      final first = directoryRow(1);
      first['state']['latitude'] = -23.34598;
      first['state']['longitude'] = 77.21;
      final second = directoryRow(2);
      second['state']['latitude'] = 18.52978;
      final third = directoryRow(3);
      third['state']['latitude'] = 18.52981;
      await pumpDirectory(tester, requests,
          sample: [first, second, third, directoryRow(4, blocked: true)],
          geocoder: (_) => {
                'data': {
                  'items': [
                    {
                      'lat': digits == 2 ? 18.52 : 18.529,
                      'lng': 73.85,
                      'address': 'Station Road'
                    },
                    {
                      'lat': digits == 2 ? -23.34 : -23.345,
                      'lng': 77.21,
                      'address': 'Market Street'
                    },
                  ]
                }
              });
      final call = requests.geocoding.single;
      expect(call.method, 'POST');
      expect(call.uri.path, '/geocoding/reverse/bulk');
      expect(call.data['points'], hasLength(3));
      String? text(int id) =>
          tester.widget<Text>(find.byKey(ValueKey('fleet-location-$id'))).data;
      expect(text(1), 'Market Street');
      expect(text(2), 'Station Road');
      expect(text(3), 'Station Road');
      expect(find.byKey(const ValueKey('fleet-location-4')), findsNothing);
    });
  }

  testWidgets('unavailable address preserves GPS and one-tap tracking',
      (tester) async {
    await pumpDirectory(tester, [],
        sample: [directoryRow(1)], geocoder: (_) => {'address': '  '});
    expect(find.text('18.52000, 73.85000'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('track-1')));
    await tester.pumpAndSettle();
    expect(find.text('Target 1'), findsOneWidget);
  });

  for (final type in ['component_10', 'vehicles_list']) {
    testWidgets(
        'dashboard $type previews three vehicles, then opens independent List',
        (tester) async {
      final requests = <RequestOptions>[];
      await pumpDirectory(tester, requests, dashboardType: type, sample: [
        directoryRow(1),
        directoryRow(2, blocked: true),
        directoryRow(3)..['imei'] = '',
      ]);
      expect(requests.single.queryParameters['limit'], 3);
      expect(find.text('MH 12 AB 3401'), findsOneWidget);
      expect(find.text('No tracking device assigned'), findsOneWidget);
      expect(find.byIcon(Icons.my_location_rounded), findsOneWidget);
      await tester.pump(const Duration(seconds: 31));
      expect(requests.length, 1);
      await tester.tap(find.text('List · 3'));
      await tester.pumpAndSettle();
      expect(requests.pages.last.queryParameters['limit'], 100);
      expect(find.byKey(const ValueKey('track-3')), findsNothing);
      await tester.tap(find.text('MH 12 AB 3403'));
      await tester.pumpAndSettle();
      expect(find.text('No tracking device assigned'), findsOneWidget);
      expect(requests.length, 4);
      expect(requests.where((r) => r.uri.path.endsWith('/summary')), isEmpty,
          reason:
              'The complete directory already contains every filtered vehicle.');
      expect(requests.metrics.single.queryParameters['ids'], '1');
    });
  }

  testWidgets(
      'bounded directory, batched daily distance, one-tap tracking and back',
      (tester) async {
    final requests = <RequestOptions>[];
    await pumpDirectory(tester, requests);
    expect(requests.first.uri.path, '/map/v2/vehicles');
    expect(
        requests.pages.single.queryParameters, {'limit': 100, 'sort': 'name'});
    expect(requests.length, 4);
    expect(
        requests.where((r) => r.uri.path.endsWith('/summary')), hasLength(1));
    for (final count in ['54', '13', '26', '21', '0']) {
      expect(find.text(count), findsWidgets);
    }
    expect(requests.metrics.single.uri.path, '/map/v2/metrics');
    final ids =
        requests.metrics.single.queryParameters['ids'].toString().split(',');
    expect(ids, containsAll(['1', '3']));
    expect(ids, isNot(contains('2')));
    expect(ids.length, lessThan(20));
    expect(find.text('18.6 km'), findsOneWidget);
    expect(find.text('MH 12 AB 3500'), findsNothing);
    expect(find.byKey(const ValueKey('track-2')), findsNothing);
    await tester.tap(find.text('MH 12 AB 3401'));
    await tester.pumpAndSettle();
    expect(requests.length, 4);
    expect(find.textContaining('18.6 km'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('track-1')));
    await tester.pumpAndSettle();
    expect(find.text('Target 1'), findsOneWidget);
    await tester.pump(const Duration(seconds: 31));
    expect(requests.length, 4);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.textContaining('18.6 km'), findsOneWidget);
    await tester.tap(find.byTooltip('Next'));
    await tester.pumpAndSettle();
    expect(requests.pages.last.queryParameters['cursor'], 'rev.100');
    expect(find.text('MH 12 AB 3501'), findsOneWidget);
    await tester.tap(find.byTooltip('Previous'));
    await tester.pumpAndSettle();
    expect(requests.pages.last.queryParameters['cursor'], 'rev.0');
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'daily timeline loads on demand and keeps the selected vehicle and units',
      (tester) async {
    final requests = <RequestOptions>[];
    await pumpDirectory(tester, requests, miles: true, history: {
      'summary': {
        'totalDistanceKm': 18.6,
        'movingTimeSec': 4200,
        'stopTimeSec': 660
      },
      'segments': [
        {
          'id': '1',
          'type': 'drive',
          'durationSec': 4200,
          'distanceKm': 18.6,
          'address': 'Morning departure',
          'startTime': '2026-12-15T04:00:00Z'
        },
        {
          'id': 'short',
          'type': 'stop',
          'durationSec': 179,
          'address': 'Short stop',
        },
        {
          'id': 'minimum',
          'type': 'stop',
          'durationSec': 180,
          'address': 'Three minutes',
        },
        {
          'id': '2',
          'type': 'stop',
          'durationSec': 660,
          'address': 'Warehouse gate',
          'startTime': '2026-12-15T05:10:00Z'
        },
      ],
    });
    await tester.tap(find.text('MH 12 AB 3401'));
    await tester.pumpAndSettle();
    expect(requests.length, 4);
    await tester.ensureVisible(find.text('History'));
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    final timelines = requests.where((r) => r.uri.path.endsWith('/history'));
    expect(timelines.single.uri.path, '/user/vehicles/by-imei/device1/history');
    expect(timelines.single.queryParameters['maxPoints'], 'all');
    expect(timelines.single.queryParameters['stopMin'], '3');
    expect(find.textContaining(' – '), findsWidgets);
    expect(find.text('Short stop'), findsNothing);
    expect(find.text('Three minutes'), findsOneWidget);
    expect(find.textContaining('11.6 mi'), findsWidgets);
    expect(find.textContaining('1 h 10 min'), findsWidgets);
    void expectNewestFirst() {
      final late = tester.getTopLeft(find.text('Warehouse gate')).dy;
      final early = tester.getTopLeft(find.text('Morning departure')).dy;
      final undated = tester.getTopLeft(find.text('Three minutes')).dy;
      expect(late, lessThan(early));
      expect(early, lessThan(undated));
    }

    expectNewestFirst();
    await tester.tap(find.text('Yesterday'));
    await tester.pumpAndSettle();
    expect(timelines.length, 2);
    expectNewestFirst();
    // A compact viewport can reveal more vehicles while the sheet animates.
    // Background batches must not issue more history calls or re-read a vehicle.
    final ids = requests.metrics
        .expand((r) => r.queryParameters['ids'].toString().split(','))
        .toList();
    expect(ids.toSet().length, ids.length);
    expect(requests.where((r) => !r.uri.path.endsWith('/metrics')).length, 5);
    final params = timelines.last.queryParameters;
    final from = DateTime.parse(params['from']).toLocal();
    final to = DateTime.parse(params['to']).toLocal();
    expect(from, DateUtils.addDaysToDate(DateTime.now(), -1));
    expect(to.add(const Duration(milliseconds: 1)),
        DateUtils.dateOnly(DateTime.now()));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('MH 12 AB 3401'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'History shows one Running row per journey with combined distance',
      (tester) async {
    await pumpDirectory(tester, [], history: {
      'segments': [
        {
          'type': 'drive',
          'startTime': '2026-12-15T04:00:00Z',
          'durationSec': 600,
          'distanceKm': 3.4,
          'address': 'Departure gate',
        },
        {
          'type': 'stop',
          'startTime': '2026-12-15T04:10:00Z',
          'durationSec': 40,
          'address': 'Traffic light',
        },
        {
          'type': 'drive',
          'startTime': '2026-12-15T04:10:40Z',
          'durationSec': 300,
          'distanceKm': 1.8,
          'address': 'Intermediate point',
        },
      ],
    });
    await tester.tap(find.text('MH 12 AB 3401'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('History'));
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.navigation_rounded), findsOneWidget);
    expect(find.textContaining('5.2 km'), findsOneWidget);
    expect(find.textContaining('15 min'), findsOneWidget);
    expect(find.text('Departure gate'), findsOneWidget);
    expect(find.text('Traffic light'), findsNothing);
    expect(find.text('Intermediate point'), findsNothing);
  });

  for (final tooLarge in [true, false]) {
    testWidgets(
        'History samples only when the exact row limit is hit ($tooLarge)',
        (tester) async {
      final requests = <RequestOptions>[];
      await pumpDirectory(tester, requests,
          exactHistoryError: tooLarge
              ? 'History has more than 20000 rows. Select a shorter range.'
              : 'Access denied');
      await tester.tap(find.text('MH 12 AB 3401'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('History'));
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      final calls = requests.where((r) => r.uri.path.endsWith('/history'));
      expect(calls.map((r) => r.queryParameters['maxPoints']),
          ['all', if (tooLarge) '600']);
      expect(calls.last.queryParameters['from'],
          calls.first.queryParameters['from']);
      expect(
          calls.last.queryParameters['to'], calls.first.queryParameters['to']);
      expect(calls.last.uri.path, calls.first.uri.path);
    });
  }

  for (final source in ['stopMarkers', 'points']) {
    testWidgets('row history shows out-of-order $source newest first',
        (tester) async {
      await pumpDirectory(tester, [], history: {
        source: [
          for (final hour in [7, 9, 8])
            {
              'address': 'Depot $hour',
              'latitude': 18.52,
              'longitude': 73.85,
              if (source == 'stopMarkers') ...{
                'startTime': DateTime.utc(2026, 12, 15, hour).toIso8601String(),
                'durationSec': 180,
              } else ...{
                'eventTime': DateTime.utc(2026, 12, 15, hour).toIso8601String(),
                'serverTime': '2026-12-15T10:00:00Z',
              },
            },
        ],
      });
      await tester.tap(find.text('MH 12 AB 3401'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('History'));
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      double top(int hour) => tester.getTopLeft(find.text('Depot $hour')).dy;
      expect(top(9), lessThan(top(8)));
      expect(top(8), lessThan(top(7)));
    });
  }

  testWidgets('server filter, debounced search, reset and preferred units',
      (tester) async {
    final requests = <RequestOptions>[];
    await pumpDirectory(tester, requests, miles: true);
    expect(find.text('32 mph'), findsWidgets);
    await tester.tap(find.text('Running').first);
    await tester.pumpAndSettle();
    expect(requests.pages.last.queryParameters['status'], 'running');
    await tester.enterText(find.byType(TextField), 'no');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField), 'none');
    await tester.pump(const Duration(milliseconds: 270));
    await tester.pumpAndSettle();
    expect(requests.pages.length, 3);
    expect(requests.pages.last.queryParameters['search'], 'none');
    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();
    expect(requests.pages.last.queryParameters, {'limit': 100, 'sort': 'name'});
    expect(find.text('MH 12 AB 3401'), findsOneWidget);
  });

  testWidgets(
      'stale tracker metrics are hidden, and expansion reveals actions near the bottom',
      (tester) async {
    final requests = <RequestOptions>[];
    await pumpDirectory(tester, requests, previousBinding: true);
    expect(requests.metrics.single.uri.path, '/map/v2/metrics');
    expect(find.text('18.6 km'), findsNothing);
    final title = find.text('MH 12 AB 3405');
    await tester.ensureVisible(title);
    await tester.pumpAndSettle();
    await tester.tap(title);
    await tester.pumpAndSettle();
    expect(find.text('History').hitTestable(), findsOneWidget);
    expect(find.text('18.6 km'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final locale in ['hi', 'ar']) {
    testWidgets('history at 320px with large $locale text', (tester) async {
      final requests = <RequestOptions>[];
      await pumpDirectory(tester, requests,
          width: 320,
          height: 660,
          language: locale,
          dark: locale == 'ar',
          scale: 2,
          history: {
            'summary': {
              'totalDistanceKm': 125.2,
              'movingTimeSec': 36000,
              'stopTimeSec': 1800
            },
            'segments': [
              {
                'type': 'stop',
                'durationSec': 1800,
                'address': 'Warehouse',
                'startTime': '2026-12-15T06:00:00Z'
              }
            ],
          });
      await tester.tap(find.text('MH 12 AB 3401'));
      await tester.pumpAndSettle();
      final history = find.byIcon(Icons.history_rounded);
      await tester.ensureVisible(history);
      await tester.pumpAndSettle();
      await tester.tap(history);
      await tester.pumpAndSettle();
      expect(requests.last.uri.path, '/user/vehicles/by-imei/device1/history');
      await tester.drag(
          find.byType(CustomScrollView).last, const Offset(0, -440));
      await tester.pumpAndSettle();
      expect(find.text('Warehouse'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Arabic, dark, 320px and double text with keyboard',
      (tester) async {
    await pumpDirectory(tester, [],
        width: 320, height: 620, scale: 2, dark: true, language: 'ar');
    expect(find.text('القائمة'), findsOneWidget);
    await tester.tap(find.text('MH 12 AB 3401'));
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
