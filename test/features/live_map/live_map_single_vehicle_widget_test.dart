import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/core/api/interceptors/role_api_interceptor.dart';
import 'package:open_vts/core/providers/core_providers.dart';
import 'package:open_vts/core/router/route_paths.dart';
import 'package:open_vts/core/socket/socket_service.dart';
import 'package:open_vts/core/storage/local_cache.dart';
import 'package:open_vts/core/storage/token_storage.dart';
import 'package:open_vts/features/admin/controllers/admin_providers.dart';
import 'package:open_vts/features/admin/models/admin_vehicle_model.dart';
import 'package:open_vts/features/admin/screens/map/admin_map_screen.dart';
import 'package:open_vts/features/admin/screens/vehicles/admin_vehicles_screen.dart';
import 'package:open_vts/features/admin/services/admin_vehicle_service.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/live_map/controllers/live_map_controller.dart';
import 'package:open_vts/features/live_map/controllers/live_map_providers.dart';
import 'package:open_vts/features/live_map/models/live_map_role_config.dart';
import 'package:open_vts/features/live_map/models/live_map_vehicle_target.dart';
import 'package:open_vts/features/live_map/screens/live_map_screen.dart';
import 'package:open_vts/features/live_map/screens/live_video_screen.dart';
import 'package:open_vts/features/live_map/services/live_map_events_service.dart';
import 'package:open_vts/features/live_map/services/live_map_vehicle_service.dart';
import 'package:open_vts/features/notifications/models/app_notification.dart';
import 'package:open_vts/features/notifications/models/notification_page.dart';
import 'package:open_vts/features/superadmin/models/superadmin_map_overlay_model.dart';
import 'package:open_vts/features/superadmin/models/superadmin_vehicle_history_model.dart';
import 'package:open_vts/features/superadmin/models/superadmin_vehicle_model.dart';
import 'package:open_vts/features/superadmin/services/superadmin_vehicle_service.dart';
import 'package:open_vts/l10n/app_localizations.dart';
import 'package:open_vts/shared/models/user_role.dart';
import 'package:open_vts/shared/models/vehicle_camera.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'camera_webview_fixture.dart';
import 'fleet_wire_fixture.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final (role, config, prefix) in [
    (UserRole.superadmin, LiveMapRoleConfig.superadmin(), 'superadmin'),
    (UserRole.admin, LiveMapRoleConfig.admin(), 'admin'),
    (UserRole.team, LiveMapRoleConfig.admin(), 'team/map'),
    (UserRole.user, LiveMapRoleConfig.user(), 'user'),
    (UserRole.subuser, LiveMapRoleConfig.user(), 'user'),
  ]) {
    _testMap('${role.name}: slow dashcam metadata is shared by live and replay',
        (tester, harness) async {
      harness.useRealVehicleService = true;
      harness.sessionRole = role;
      FlutterSecureStorage.setMockInitialValues({});
      final storage = TokenStorage(const FlutterSecureStorage());
      await storage.saveSessionForRole(
          role: role,
          accessToken: 'test',
          refreshToken: 'test',
          currentUserJson: jsonEncode(CurrentUser(
                  id: 'operator', role: role, name: 'Operator', email: '')
              .toJson()));
      final pending = Completer<void>();
      final paths = <String>[];
      harness.dio.interceptors.insertAll(0, [
        RoleApiInterceptor(storage),
        InterceptorsWrapper(onRequest: (request, handler) async {
          final path = request.uri.path;
          if (!path.endsWith('/details') && !path.endsWith('/replay')) {
            return handler.next(request);
          }
          paths.add(path);
          final details = path.endsWith('/details');
          if (details) await pending.future;
          handler.resolve(Response(
            requestOptions: request,
            statusCode: 200,
            data: {
              'action': true,
              'data': details
                  ? {
                      'vehicle': {
                        'id': 2,
                        'imei': 'imei-2',
                        'vehicleMeta': {
                          'videoDashcam': {
                            'useVehicleImei': false,
                            'terminalImei': '013800138000',
                            'channels': [
                              {'channel': 1, 'name': 'Front camera'},
                              {'channel': 2, 'name': 'Rear camera'}
                            ]
                          }
                        }
                      }
                    }
                  : {
                      'imei': 'imei-2',
                      ...request.queryParameters,
                      'points': _pathPoints(harness.clock),
                    }
            },
          ));
        }),
      ]);
      tester.view.physicalSize = const Size(360, 600);
      await tester.pumpWidget(harness.app(LiveMapScreen(
        config: config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
      )));
      await _flush(tester);
      await tester.tap(find.byKey(_markers(tester).single.key!));
      await _drawerAnimation(tester);
      await _flush(tester);
      expect(find.byKey(const ValueKey('map-loading-details')), findsOneWidget);
      expect(_markers(tester), hasLength(1));
      pending.complete();
      await _flush(tester);
      final liveCamera = find.byKey(const ValueKey('map-dashcam'));
      expect(liveCamera.hitTestable(), findsOneWidget);
      await tester.tap(liveCamera);
      await _drawerAnimation(tester);
      expect(find.text('Rear camera'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await _drawerAnimation(tester);
      await tester.tap(find.byKey(const ValueKey('map-drag-handle')));
      await _drawerAnimation(tester);
      await tester.tap(find.text('Replay'));
      await _drawerAnimation(tester);
      await _flush(tester);
      await tester.tap(find.text('Today').hitTestable());
      await _flush(tester);
      await _flush(tester);
      expect(find.byKey(const ValueKey('map-dashcam-replay')).hitTestable(),
          findsOneWidget);
      expect(paths, [
        '/api/$prefix/vehicles/by-imei/imei-2/details',
        '/api/$prefix/vehicles/by-imei/imei-2/replay',
      ]);
      expect(
          harness.requests.any((r) => r.uri.path.contains('/video/')), isFalse);
      expect(tester.takeException(), isNull);
    },
        config: config,
        variant: const TargetPlatformVariant({
          TargetPlatform.android,
          TargetPlatform.iOS,
        }));
  }

  for (final config in [
    LiveMapRoleConfig.superadmin(),
    LiveMapRoleConfig.admin(),
    LiveMapRoleConfig.user(),
  ]) {
    _testMap(
        '${config.role.name}: real HTTP service renders the selected map-v2 row',
        (tester, harness) async {
      harness.useRealVehicleService = true;
      await tester.pumpWidget(harness.app(LiveMapScreen(
          config: config,
          vehicleTarget:
              const LiveMapVehicleTarget(vehicleId: '2', imei: 'old-device'))));
      await _flush(tester);
      expect(_controller(tester).state.telemetry.vehicles.single.id, '2');
      expect(
          _controller(tester).state.telemetry.vehicles.single.imei, 'imei-2');
      expect(_markers(tester), hasLength(1));
      expect(_camera(tester).zoom, 16);
      expect(
          harness.requests.where(
              (request) => request.uri.path.endsWith('/map/v2/vehicles')),
          isEmpty);
      expect(tester.takeException(), isNull);
    }, config: config);

    _testMap(
        '${config.role.name}: cached snapshot hydrates a missing single marker',
        (tester, harness) async {
      harness.service.rows = [_row('2', harness.clock, location: false)];
      await tester.pumpWidget(harness.app(LiveMapScreen(
          config: config,
          vehicleTarget:
              const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
      await _flush(tester);
      expect(_markers(tester), isEmpty);
      final socket = harness.socket.telemetry.single..connect();
      final snapshot = {
        ...harness.packet('2'),
        'satellites': 0,
        'valid': false
      };
      socket.event('telemetry:snapshot', [
        {...snapshot, 'imei': 'imei-1'},
        {...snapshot, 'vehicleId': '3'}
      ]);
      await _flush(tester);
      expect(_markers(tester), isEmpty);
      socket.event('telemetry:snapshot', [snapshot]);
      await _flush(tester);
      expect(_markers(tester), hasLength(1));
      expect(_markers(tester).single.point.latitude, 28.614);
      expect(_camera(tester).zoom, 16);
      expect(_camera(tester).center.latitude, closeTo(28.614, 0.00001));
      socket.event('telemetry:update', {
        ...snapshot,
        'latitude': 28.7,
        'serverTime':
            harness.clock.add(const Duration(seconds: 2)).toIso8601String()
      });
      await _flush(tester);
      expect(
          _controller(tester).state.telemetry.vehicles.single.latitude, 28.614,
          reason:
              'Ordinary packets with invalid GPS do not move the admitted fix.');
      socket.event('telemetry:update', {
        ...harness.packet('2', latitude: 28.6142),
        'serverTime':
            harness.clock.add(const Duration(seconds: 3)).toIso8601String()
      });
      await _flush(tester);
      expect(_controller(tester).state.telemetry.vehicles.single.latitude,
          28.6142);
      expect(tester.takeException(), isNull);
    }, config: config);

    _testMap('${config.role.name}: Commands fits a short drawer and keyboard',
        (tester, harness) async {
      tester.view.physicalSize = const Size(360, 800);
      harness.textScale = 2;
      await tester.pumpWidget(harness.app(LiveMapScreen(
          config: config,
          vehicleTarget:
              const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
      await _flush(tester);
      await tester.tap(find.byKey(_markers(tester).single.key!));
      await _drawerAnimation(tester);
      final commandsTab = find.text('Commands');
      await tester.ensureVisible(commandsTab);
      await tester.tap(commandsTab);
      await _drawerAnimation(tester);
      await _flush(tester);
      expect(tester.takeException(), isNull);
      final dropdown = find.byType(DropdownButtonFormField<String>).last;
      await tester.ensureVisible(dropdown);
      await tester.pump();
      await tester.tap(dropdown);
      await _drawerAnimation(tester);
      await tester.tap(find.textContaining('Position Periodic Start').last);
      await _drawerAnimation(tester);
      final commandScroll = find.byType(CustomScrollView).last;
      final input = find.byType(TextField).last;
      await tester.drag(commandScroll, const Offset(0, -250));
      await _drawerAnimation(tester);
      expect(find.text('Replace command placeholders before sending'),
          findsOneWidget);
      await tester.enterText(input, 'TIMER,30#');
      await _drawerAnimation(tester);
      expect(find.text('Replace command placeholders before sending'),
          findsNothing);
      await tester.ensureVisible(input);
      await tester.pump();
      await tester.tap(input);
      addTearDown(tester.view.resetViewInsets);
      tester.view.viewInsets = const FakeViewPadding(bottom: 260);
      await _drawerAnimation(tester);
      expect(tester.takeException(), isNull);
      await tester.dragUntilVisible(
          find.descendant(of: commandScroll, matching: find.text('History')),
          commandScroll,
          const Offset(0, -160));
      await _drawerAnimation(tester);
      expect(
          find
              .descendant(of: commandScroll, matching: find.text('History'))
              .hitTestable(),
          findsOneWidget);
      expect(tester.takeException(), isNull);
      tester.view.resetViewInsets();
    }, config: config);

    _testMap(
        '${config.role.name}: single vehicle scopes actual markers, live updates, drawer and history',
        (tester, harness) async {
      const target = LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2');
      await tester.pumpWidget(
          harness.app(LiveMapScreen(config: config, vehicleTarget: target)));
      await _flush(tester);
      final controller = _controller(tester);
      expect(controller.state.telemetry.vehicles.map((vehicle) => vehicle.id),
          ['2']);
      expect(controller.state.telemetry.allCount, 1);
      expect(_markers(tester), hasLength(1));
      expect(_markers(tester).single.key, const ValueKey('imei:imei-2'));
      expect(harness.service.eventImeis, ['imei-2']);
      final socket = harness.socket.telemetry.single..connect();
      final subscription = socket.emits
          .singleWhere((event) => event.$1 == 'telemetry:subscribe')
          .$2 as Map;
      expect(subscription['imeis'], ['imei-2']);
      expect(subscription['scope'], isNull);

      final originalVehicle = controller.state.telemetry.vehicles.single;
      socket.event('telemetry:update:batch', {
        'records': [harness.packet('1', speed: 99, latitude: 28.8)]
      });
      await _flush(tester);
      expect(controller.state.telemetry.vehicles.single, same(originalVehicle));
      final markerBefore = _markers(tester).single.point;
      socket.event('telemetry:update:batch', {
        'records': [harness.packet('2', speed: 55, latitude: 28.6143)]
      });
      await _flush(tester);
      final liveVehicle = controller.state.telemetry.vehicles.single;
      expect(liveVehicle.id, '2');
      expect(liveVehicle.speed, 55);
      expect(liveVehicle.latitude, 28.6143);
      expect(_markers(tester), hasLength(1));
      expect(_markers(tester).single.key, const ValueKey('imei:imei-2'));
      expect(_markers(tester).single.point.latitude,
          inInclusiveRange(markerBefore.latitude, liveVehicle.latitude));
      await tester.pump(const Duration(milliseconds: 34));
      expect(_markers(tester).single.point.latitude,
          greaterThan(markerBefore.latitude));

      final vehicleImages = tester.widgetList<Image>(find.byType(Image)).where(
          (image) =>
              image.image is AssetImage &&
              (image.image as AssetImage).assetName.contains('/vehicleicons/'));
      expect(vehicleImages, isNotEmpty);
      for (final image in vehicleImages) {
        expect(image.color, isNull,
            reason: 'Vehicle assets retain their original status colors.');
        expect(image.colorBlendMode, isNull);
      }
      expect(
          find.ancestor(
              of: find.byType(FlutterMap),
              matching: find.byType(ColorFiltered)),
          findsNothing);

      await tester.tap(find.byTooltip('Vehicle details'));
      await _drawerAnimation(tester);
      expect(
          find.byKey(const ValueKey('fleet-directory-search')), findsNothing);
      expect(find.text('Details'), findsOneWidget);
      expect(_text('Vehicle 2'), findsAtLeastNWidgets(1));
      expect(_text('Vehicle 1'), findsNothing);
      expect(_text('Vehicle 3'), findsNothing);
      await tester.binding.handlePopRoute();
      await _drawerAnimation(tester);
      await tester.tap(find.byIcon(Icons.settings_rounded));
      await _drawerAnimation(tester);
      expect(find.text('Vehicle Label'), findsOneWidget);
      expect(find.text('History'), findsNothing);
      expect(find.text('Get History'), findsNothing);
      expect(find.text('Alerts'), findsNothing);
      expect(tester.takeException(), isNull);
    }, config: config);

    _testMap(
        '${config.role.name}: duplicate fixes preserve a pan and a fresh reconnect fix resumes tracking',
        (tester, harness) async {
      await tester.pumpWidget(harness.app(LiveMapScreen(
        config: config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
      )));
      await _flush(tester);
      final controller = _controller(tester);
      final socket = harness.socket.telemetry.single..connect();
      await _flush(tester);
      await _manuallyPositionMap(tester);
      final camera = _camera(tester);
      expect(camera.zoom, 17);

      await controller.refreshTelemetry();
      await _flush(tester);
      _expectCamera(tester, camera);
      harness.service.rows = [
        _row('2', harness.clock.add(const Duration(seconds: 2)),
            latitude: 28.6142)
      ];
      socket.drop();
      socket.connect();
      await _flush(tester);
      expect(controller.state.telemetry.vehicles.single.latitude, 28.6142);
      _expectCameraOnMarker(tester, _markers(tester).single);
      expect(_camera(tester).zoom, camera.zoom);
      expect(_controller(tester), same(controller));

      // A transient empty authorized response must not turn reappearance
      // into a new initial camera fit after the user has explored the map.
      await _manuallyPositionMap(tester);
      final explored = _camera(tester);
      harness.service.rows = [];
      await controller.refreshTelemetry();
      await _flush(tester);
      expect(controller.state.telemetry.vehicles, isEmpty);
      _expectCamera(tester, explored);
      harness.service.rows = [
        _row('2', harness.clock.add(const Duration(seconds: 2)),
            latitude: 28.6142)
      ];
      await controller.refreshTelemetry();
      await _flush(tester);
      expect(controller.state.telemetry.vehicles.single.id, '2');
      _expectCamera(tester, explored);
      expect(tester.takeException(), isNull);
    }, config: config);

    _testMap(
        '${config.role.name}: unavailable selected vehicle never falls back to the fleet',
        (tester, harness) async {
      await tester.pumpWidget(harness.app(LiveMapScreen(
        config: config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: 'missing', imei: 'imei-1'),
      )));
      await _flush(tester);
      final controller = _controller(tester);
      expect(controller.state.telemetry.vehicles, isEmpty);
      expect(controller.state.telemetry.allCount, 0);
      expect(controller.state.errorMessage, contains('unavailable'));
      expect(_markers(tester), isEmpty);
      expect(harness.socket.telemetry, isEmpty);
      expect(harness.service.eventImeis, isEmpty);
      expect(tester.takeException(), isNull);
    }, config: config);
  }

  _testMap('first delayed socket snapshot focuses the selected vehicle once',
      (tester, harness) async {
    harness.service.rows = [_row('2', harness.clock, location: false)];
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    expect(_markers(tester), isEmpty);
    final socket = harness.socket.telemetry.single..connect();
    final subscription = socket.emits
        .singleWhere((event) => event.$1 == 'telemetry:subscribe')
        .$2 as Map;
    expect(subscription['snapshot'], isTrue);
    expect(subscription['delivery'], 'immediate');
    socket.event('telemetry:snapshot', [
      harness.packet('1', latitude: 18.0),
      harness.packet('2', latitude: 19.076),
    ]);
    await _flush(tester);
    expect(_markers(tester), hasLength(1));
    expect(_camera(tester).zoom, 16);
    expect(_camera(tester).center.latitude, 19.076);
    expect(_camera(tester).center.longitude, 77.209);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'full-screen tracking resumes at the chosen zoom only on a fresh fix',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final map =
        tester.widget<FlutterMap>(find.byType(FlutterMap)).mapController!;
    final socket = harness.socket.telemetry.single..connect();
    map.move(_camera(tester).center, 16.2);
    await tester.pump();
    final packet = {
      ...harness.packet('2', latitude: 28.6151),
      'serverTime':
          harness.clock.add(const Duration(seconds: 10)).toIso8601String(),
      'deviceTime':
          harness.clock.add(const Duration(seconds: 10)).toIso8601String(),
    };
    socket.event('telemetry:update', packet);
    await _flush(tester);
    expect(_camera(tester).zoom, closeTo(16.2, 0.000001));
    expect(_camera(tester).center.latitude,
        closeTo(_markers(tester).single.point.latitude, 0.00001));
    expect(_camera(tester).center.latitude, greaterThan(28.6141));

    final centered = _camera(tester);
    await tester.drag(find.byType(FlutterMap), const Offset(90, 60));
    await tester.pump(const Duration(milliseconds: 300));
    final pausedCamera = _camera(tester);
    expect(pausedCamera.center, isNot(centered.center));
    _expectTrackingControls(single: true);
    socket.event('telemetry:update', packet);
    await _flush(tester);
    _expectCamera(tester, pausedCamera);
    socket.event('telemetry:update', {
      'imei': 'imei-2',
      'serverTime':
          harness.clock.add(const Duration(seconds: 15)).toIso8601String(),
      'ignition': false,
    });
    await _flush(tester);
    _expectCamera(tester, pausedCamera);
    socket.event('telemetry:update', {
      ...harness.packet('2', latitude: 28.6161),
      'serverTime':
          harness.clock.add(const Duration(seconds: 20)).toIso8601String(),
      'deviceTime':
          harness.clock.add(const Duration(seconds: 20)).toIso8601String(),
    });
    await _flush(tester);
    expect(
        _controller(tester).state.telemetry.vehicles.single.latitude, 28.6161);
    expect(_camera(tester).zoom, closeTo(pausedCamera.zoom, 0.000001));
    _expectCameraOnMarker(tester, _markers(tester).single);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'vehicle selection splits the real map 75/25 and tracks each drag without reloading',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final map = find.byType(FlutterMap);
    final element = tester.element(map);
    final controller = tester.widget<FlutterMap>(map).mapController!;
    final loads = harness.service.telemetryLoads;
    final full = tester.getRect(map);
    expect(full, Offset.zero & tester.view.physicalSize);
    final drawer = find.byKey(const ValueKey('vehicle-split-drawer'));
    expect(drawer, findsNothing);
    controller.move(controller.camera.center, 16.35);
    await tester.pump();
    final initial = full.height / 4;
    void expectSplit(double height) {
      _expectVehicleSplit(tester, full, height);
      expect(tester.element(map), same(element));
      expect(tester.widget<FlutterMap>(map).mapController, same(controller));
      expect(controller.camera.zoom, closeTo(16.35, .000001));
      _expectCameraOnMarker(tester, _markers(tester).single);
      expect(harness.service.telemetryLoads, loads);
      expect(harness.socket.telemetry, hasLength(1));
    }

    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    expectSplit(initial);
    final grip = find.byKey(const ValueKey('vehicle-split-handle'));
    final drag = await tester.startGesture(tester.getCenter(grip));
    var height = initial;
    for (final dy in [-67.0, -92.0, 31.0]) {
      await drag.moveBy(Offset(0, dy));
      await tester.pump(const Duration(milliseconds: 16));
      height -= dy;
      expectSplit(height);
    }
    await drag.up();
    await tester.pump(const Duration(seconds: 1));
    expectSplit(height);
    await tester.tap(find.text('Replay'));
    await _flush(tester);
    expectSplit(height);
    await tester.tapAt(full.topLeft + const Offset(95, 190));
    // flutter_map waits out the double-tap interval before reporting a tap.
    await tester.pump(const Duration(milliseconds: 350));
    await _flush(tester);
    expect(drawer, findsNothing);
    expect(tester.getRect(map), full);
    expect(tester.element(map), same(element));
    expect(controller.camera.zoom, closeTo(16.35, .000001));
    expect(tester.takeException(), isNull);
  });

  for (final (mode, single, size) in const [
    ('single vehicle', true, Size(390, 844)),
    ('fleet', false, Size(390, 844)),
    ('landscape single vehicle', true, Size(720, 300)),
  ]) {
    _testMap(
        '$mode map controls hide when the drawer crowds them and return on the right',
        (tester, harness) async {
      tester.view.physicalSize = size;
      await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget: single
            ? const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2')
            : null,
      )));
      await _flush(tester);
      if (!single) {
        final socket = harness.socket.maps.single..connect();
        socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
        _sendFleetScene(socket, harness.clock, count: 1);
        await _flush(tester);
      }
      final map = find.byType(FlutterMap);
      final full = tester.getRect(map);
      final controls = [
        if (single) find.byKey(const ValueKey('vehicle-recenter')),
        for (final label in ['Zoom in', 'Zoom out', 'Map type', 'Map details'])
          find.byTooltip(label),
      ];
      void expectRightSide() {
        for (final control in controls) {
          expect(control.hitTestable(), findsOneWidget);
          expect(tester.getCenter(control).dx, greaterThan(full.width * .75));
        }
      }

      expectRightSide();
      await tester.tap(find.byKey(_markers(tester).single.key!));
      await _flush(tester);
      _expectVehicleSplit(tester, full, full.height / 4);
      expectRightSide();

      final grip = find.byKey(const ValueKey('vehicle-split-handle'));
      Future<void> resizeMap(double height) async {
        await tester.drag(grip, Offset(0, height - tester.getSize(map).height));
        await _flush(tester);
        _expectVehicleSplit(tester, full, full.height - height);
      }

      await resizeMap(180);
      for (final control in controls) {
        expect(control, findsNothing);
      }
      if (size.height > 300) _expectLocationActions(tester);
      await resizeMap(math.min(320.0, full.height * .75));
      expectRightSide();
      expect(tester.takeException(), isNull);
    });
  }

  _testMap(
      'panning the split map waits for a new fix or the single recenter button',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final socket = harness.socket.telemetry.single..connect();
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    final recenter = find.byKey(const ValueKey('vehicle-recenter'));
    _expectTrackingControls(single: true);
    final original = _camera(tester);
    await tester.dragFrom(const Offset(100, 280), const Offset(90, 60));
    await _flush(tester);
    final paused = _camera(tester);
    expect(paused.center, isNot(original.center));
    expect(find.text('Details'), findsOneWidget);
    await tester.drag(find.byKey(const ValueKey('vehicle-split-handle')),
        const Offset(0, -83));
    await _flush(tester);
    _expectCamera(tester, paused);

    Future<void> update(int seconds, double latitude) async {
      final stamp =
          harness.clock.add(Duration(seconds: seconds)).toIso8601String();
      socket.event('telemetry:update', {
        ...harness.packet('2', latitude: latitude),
        'serverTime': stamp,
        'deviceTime': stamp,
      });
      await _flush(tester);
      expect(_controller(tester).state.telemetry.vehicles.single.latitude,
          latitude);
    }

    // Recenter immediately on a fresh fix, ignoring the drawer's height.
    await update(10, 28.6151);
    _expectCameraOnMarker(tester, _markers(tester).single);
    await tester.dragFrom(const Offset(100, 280), const Offset(90, 60));
    await _flush(tester);
    final secondPan = _camera(tester);
    await update(10, 28.6151);
    _expectCamera(tester, secondPan);
    _expectTrackingControls(single: true);
    // The button can restore tracking before another GPS packet arrives.
    final atTap = _markers(tester).single.point;
    await tester.tap(recenter);
    await _flush(tester);
    final recentered = _camera(tester);
    final afterTap = _markers(tester).single.point;
    expect(
        recentered.center.latitude,
        inInclusiveRange(
            atTap.latitude - .000001, afterTap.latitude + .000001));
    expect(recentered.center.longitude, closeTo(atTap.longitude, .000001));
    await update(20, 28.6161);
    _expectCameraOnMarker(tester, _markers(tester).single);
    await update(30, 28.6171);
    _expectCameraOnMarker(tester, _markers(tester).single);
    expect(_camera(tester).center.latitude,
        greaterThan(recentered.center.latitude));
    expect(_camera(tester).zoom, closeTo(original.zoom, .000001));
    expect(find.text('Details'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'manual camera before the first fix survives delayed location arrival',
      (tester, harness) async {
    harness.service.rows = [_row('2', harness.clock, location: false)];
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    await _manuallyPositionMap(tester);
    final camera = _camera(tester);
    final socket = harness.socket.telemetry.single..connect();
    socket.event('telemetry:update', harness.packet('2', latitude: 19.076));
    await _flush(tester);
    expect(_controller(tester).state.telemetry.vehicles.single.hasValidLocation,
        isTrue);
    _expectCamera(tester, camera);
    expect(tester.takeException(), isNull);
  });

  for (final panel in ['vehicle', 'settings']) {
    _testMap(
        '$panel panel reuses the map controller and its fresh selected telemetry',
        (tester, harness) async {
      await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
      )));
      await _flush(tester);
      final controller = _controller(tester);
      final socket = harness.socket.telemetry.single..connect();
      socket.event('telemetry:update',
          harness.packet('2', speed: 55, latitude: 28.6142));
      await _flush(tester);
      expect(controller.state.telemetry.vehicles.single.speed, 55);
      final loads = harness.service.telemetryLoads;
      late Finder panelContent;
      if (panel == 'vehicle') {
        await tester.tap(find.byKey(_markers(tester).single.key!));
        await _drawerAnimation(tester);
        panelContent = find.text('Details');
      } else {
        await tester.tap(find.byIcon(Icons.settings_rounded));
        await _drawerAnimation(tester);
        panelContent = find.text('Vehicle Label');
        expect(find.text('History'), findsNothing);
        expect(find.text('Alerts'), findsNothing);
      }
      final panelContainer =
          ProviderScope.containerOf(tester.element(panelContent));
      expect(panelContainer.read(liveMapControllerProvider.notifier),
          same(controller));
      await _flush(tester);
      expect(harness.service.telemetryLoads, loads);
      expect(harness.socket.telemetry, hasLength(1));
      expect(
          panelContainer
              .read(liveMapControllerProvider)
              .telemetry
              .vehicles
              .single
              .speed,
          55);
      socket.event('telemetry:update', {
        ...harness.packet('2', speed: 67, latitude: 28.6152),
        'serverTime':
            harness.clock.add(const Duration(seconds: 2)).toIso8601String(),
      });
      await _flush(tester);
      expect(
          panelContainer
              .read(liveMapControllerProvider)
              .telemetry
              .vehicles
              .single
              .speed,
          67);
      expect(controller.state.telemetry.vehicles.single.latitude, 28.6152);
      expect(harness.service.telemetryLoads, loads);
      expect(tester.takeException(), isNull);
    });
  }

  _testMap(
      'single vehicle speed and local-day distance follow accepted packets',
      (tester, harness) async {
    final stamp = harness.clock;
    final since = stamp.subtract(const Duration(minutes: 20));
    harness.service.rows = [
      {
        'vehicleId': '2',
        'vehicleName': 'Vehicle 2',
        'imei': 'imei-2',
        'telemetry': {
          ...harness.packet('2'),
          'serverTime': stamp.toIso8601String(),
          'browserDayKey': stamp.toLocal().toIso8601String().split('T').first,
          'odometer': 102,
          'browserDayBaseOdometer': 100,
          'distanceToday': 2,
          'motionState': 'running',
          'motionStateSince': since.toIso8601String(),
        },
      },
    ];
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final hud = find.byKey(const ValueKey('single-vehicle-tracking-status'));
    final socket = harness.socket.telemetry.single..connect();
    for (final index in [1, 2]) {
      socket.event('telemetry:update', {
        ...harness.packet('2', speed: 40.0 + index),
        'odometer': 102 + index,
        'serverTime': stamp.add(Duration(seconds: index)).toIso8601String(),
      });
      await _flush(tester);
      expect(
          find.descendant(of: hud, matching: find.text('${40 + index} km/h')),
          findsOneWidget);
      expect(
          find.descendant(
              of: hud, matching: find.textContaining('${2 + index}.00 km')),
          findsOneWidget);
    }
    await tester.tap(find.byTooltip('Vehicle details'));
    await _drawerAnimation(tester);
    expect(find.text('Running for'), findsNothing);
    expect(find.text('Stopped for'), findsNothing);
    expect(find.text('Running (20 min)'), findsOneWidget);
    final panel = find.byKey(const ValueKey('vehicle-split-drawer'));
    for (final value in ['42 km/h', '4.00 km']) {
      expect(
          find.descendant(of: panel, matching: find.text(value)).hitTestable(),
          findsOneWidget);
    }
  });

  _testMap('stopped time appears in the status badge above the fixed footer',
      (tester, harness) async {
    final stamp = harness.clock;
    harness.service.rows = [
      {
        ..._row('2', stamp),
        'status': 'stop',
        'telemetry': {
          ...harness.packet('2', speed: 0),
          'serverTime': stamp.toIso8601String(),
          'motionState': 'stop',
          'motionStateSince':
              stamp.subtract(const Duration(minutes: 30)).toIso8601String(),
        },
      },
    ];
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    await tester.tap(find.byTooltip('Vehicle details'));
    await _flush(tester);
    final status = find.byKey(const ValueKey('map-motion-status'));
    expect(tester.widget<Text>(status).data, 'Stopped (30 min)');
    expect(tester.getBottomLeft(status).dy,
        lessThan(tester.getTopLeft(find.byType(TabBar)).dy));
    expect(find.text('Stopped for'), findsNothing);
    _expectLocationActions(tester);
    await tester.tapAt(const Offset(78, 220));
    await tester.pump(const Duration(milliseconds: 350));
    await _flush(tester);
    expect(find.byKey(const ValueKey('vehicle-split-drawer')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  _testMap('metadata heartbeats do not make the Last GPS HUD appear fresh',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final originalLabel = _lastGpsLabel(tester);
    final originalFix =
        _controller(tester).state.telemetry.vehicles.single.locationServerTime;
    final socket = harness.socket.telemetry.single..connect();
    socket.event('telemetry:update', {
      'imei': 'imei-2',
      'serverTime':
          harness.clock.add(const Duration(seconds: 60)).toIso8601String(),
      'ignition': false,
    });
    await _flush(tester);
    expect(_lastGpsLabel(tester), originalLabel);
    expect(
        _controller(tester).state.telemetry.vehicles.single.locationServerTime,
        originalFix);
    socket.event('telemetry:update', {
      ...harness.packet('2', latitude: 28.6161),
      'serverTime':
          harness.clock.add(const Duration(seconds: 5)).toIso8601String(),
      'deviceTime':
          harness.clock.add(const Duration(seconds: 5)).toIso8601String(),
    });
    await _flush(tester);
    expect(_lastGpsLabel(tester), isNot(originalLabel));
    expect(
        _controller(tester).state.telemetry.vehicles.single.latitude, 28.6161);
    expect(
        _controller(tester).state.telemetry.vehicles.single.locationServerTime,
        harness.clock.add(const Duration(seconds: 5)));
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'History loads one day, links pins and runs, and clears back to live',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    final points = _pathPoints(harness.clock);
    Map<String, dynamic> segment(
            String id, String type, int a, int b, int seconds) =>
        {
          'id': id,
          'type': type,
          'startIndex': a,
          'endIndex': b,
          'startTime': points[a]['serverTime'],
          // A stationary segment may reuse one location for its full span.
          'endTime': a == b
              ? DateTime.parse(points[a]['serverTime'] as String)
                  .add(Duration(seconds: seconds))
                  .toIso8601String()
              : points[b]['serverTime'],
          'durationSec': seconds,
          'distanceKm': 1.2,
          'avgSpeedKph': 25.0,
          'maxSpeedKph': 36.0,
        };
    harness.service.historyPayload = {
      'points': points,
      'segments': [
        segment('a', 'drive', 0, 1, 200),
        segment('short', 'stop', 1, 1, 179),
        segment('b', 'drive', 1, 2, 100),
        segment('s', 'idle', 2, 2, 180)
      ],
      'stopMarkers': [
        {
          'segmentId': 's',
          'type': 'idle',
          'durationSec': 180,
          'latitude': 37.774,
          'longitude': -122.396,
          'address': 'Depot'
        }
      ],
      'analytics': {
        'totalDistanceKm': 2.4,
        'movingTimeSec': 300,
        'idleTimeSec': 180
      }
    };
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    final live = _camera(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    await tester.tap(find.text('History'));
    await _flush(tester);
    expect(harness.service.historyRequests, isEmpty);
    await tester.tap(find.text('Yesterday'));
    await _flush(tester);
    await _flush(tester);
    final req = harness.service.historyRequests.single;
    final now = DateTime.now();
    expect(req.from, DateTime(now.year, now.month, now.day - 1));
    expect(
        req.to,
        DateTime(now.year, now.month, now.day)
            .subtract(const Duration(milliseconds: 1)));
    expect(req.stopMinutes, 3);
    expect(req.imei, 'imei-2');
    expect(_markers(tester), isEmpty);
    final pin = find.byKey(const ValueKey('history-stop-1'));
    expect(pin.hitTestable(), findsOneWidget);
    expect(find.byKey(const ValueKey('history-stop-2')), findsNothing);
    await tester.tap(pin);
    await _flush(tester);
    await _flush(tester);
    expect(find.text('Depot').hitTestable(), findsOneWidget);
    expect(_camera(tester).zoom, closeTo(17, .01));
    final run = find.byKey(const ValueKey('history-row-running-0-2'));
    await tester.tap(run);
    await _flush(tester);
    expect(_camera(tester).zoom, lessThan(17));
    expect(find.byType(PolylineLayer), findsNWidgets(2));
    await tester.tap(find.byTooltip('History options'));
    await _flush(tester);
    expect(find.text('Export CSV'), findsOneWidget);
    await tester.tap(find.text('Stops and overspeed'));
    await _flush(tester);
    await _flush(tester);
    await tester.tap(find.byType(SwitchListTile));
    await _flush(tester);
    await tester.tap(find.text('Apply'));
    await _flush(tester);
    await _flush(tester);
    expect(harness.service.historyRequests.last.overspeedKph, 60);
    await tester.tap(find.text('Clear'));
    await _flush(tester);
    expect(pin, findsNothing);
    expect(_markers(tester), hasLength(1));
    _expectCamera(tester, live);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'History Custom loads on a single calendar tap and a late day cannot replace Today',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    await tester.tap(find.text('History'));
    await _flush(tester);
    await tester.ensureVisible(find.text('Custom'));
    await _flush(tester);
    await tester.tap(find.text('Custom'));
    await _flush(tester);
    expect(find.byType(CalendarDatePicker), findsOneWidget);
    expect(harness.service.historyRequests, isEmpty);
    final pending = Completer<LiveMapVehicleHistory>();
    harness.service.pendingHistory = pending;
    await tester.tap(find
        .descendant(
            of: find.byType(CalendarDatePicker), matching: find.text('1'))
        .first);
    await _flush(tester);
    await _flush(tester);
    expect(find.byType(CalendarDatePicker), findsNothing);
    expect(harness.service.historyRequests.single.from.day, 1);
    harness.service.pendingHistory = null;
    harness.service.historyPayload = {'points': []};
    await tester.ensureVisible(find.text('Today'));
    await _flush(tester);
    await tester.tap(find.text('Today'));
    await _flush(tester);
    pending.completeError(Exception('Stale response'));
    await _flush(tester);
    expect(harness.service.historyRequests, hasLength(2));
    expect(harness.service.historyRequests.last.from,
        DateUtils.dateOnly(DateTime.now()));
    expect(find.text('No history for this day.'), findsOneWidget);
    expect(find.text('Stale response'), findsNothing);
    await tester.tap(find.text('Clear'));
    await _flush(tester);
    expect(tester.takeException(), isNull);
  });

  for (final size in [
    const Size(320, 568),
    const Size(720, 360),
    const Size(768, 1024)
  ]) {
    _testMap('History stays usable at $size with large text',
        (tester, harness) async {
      tester.view.physicalSize = size;
      harness.textScale = 2;
      await tester.pumpWidget(harness.app(LiveMapScreen(
          config: harness.config,
          vehicleTarget:
              const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
      await _flush(tester);
      await tester.tap(find.byKey(_markers(tester).single.key!));
      await _flush(tester);
      // Expand the quarter-height panel to browse dates at 200% text size.
      await tester.tap(find.byKey(const ValueKey('map-drag-handle')));
      await _flush(tester);
      await tester.ensureVisible(find.text('History'));
      await tester.pump();
      await tester.tap(find.text('History'));
      await _flush(tester);
      await tester.tap(find.text('Today'));
      await _flush(tester);
      await _flush(tester);
      expect(find.text('Clear').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Clear'));
      await _flush(tester);
      expect(_markers(tester), hasLength(1));
    });
  }

  _testMap('clearing history restores the live camera until a new fix arrives',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    await _manuallyPositionMap(tester);
    tester
        .widget<FlutterMap>(find.byType(FlutterMap))
        .mapController!
        .rotate(25);
    await tester.pump();
    final liveCamera = _camera(tester);
    final container =
        ProviderScope.containerOf(tester.element(find.byType(FlutterMap)));
    final history =
        container.read(liveMapVehicleHistoryControllerProvider.notifier);
    await history.loadHistory(_historyRequest(tester, harness));
    await _flush(tester);
    await tester.pump(const Duration(milliseconds: 400));
    expect(history.state.history!.validPathPoints, hasLength(3));
    expect(_camera(tester).center.latitude, greaterThan(37));
    history.clearHistory();
    await _flush(tester);
    await _expectTrackingAfterNextFix(tester, harness, liveCamera);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'failed history does not undo a user gesture while the request loads',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    harness.service.pendingHistory = Completer<LiveMapVehicleHistory>();
    final container =
        ProviderScope.containerOf(tester.element(find.byType(FlutterMap)));
    final history =
        container.read(liveMapVehicleHistoryControllerProvider.notifier);
    final load = history.loadHistory(_historyRequest(tester, harness));
    await tester.pump();
    expect(history.state.isLoading, isTrue);
    await _manuallyPositionMap(tester);
    final userCamera = _camera(tester);
    harness.service.pendingHistory!
        .completeError(Exception('History unavailable'));
    await load;
    await _flush(tester);
    expect(history.state.errorMessage, 'History unavailable');
    await _expectTrackingAfterNextFix(tester, harness, userCamera);
    expect(tester.takeException(), isNull);
  });

  _testMap('first live GPS fix leaves active history camera intact',
      (tester, harness) async {
    harness.service.rows = [_row('2', harness.clock, location: false)];
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final container =
        ProviderScope.containerOf(tester.element(find.byType(FlutterMap)));
    final history =
        container.read(liveMapVehicleHistoryControllerProvider.notifier);
    await history.loadHistory(_historyRequest(tester, harness));
    await _flush(tester);
    await tester.pump(const Duration(milliseconds: 400));
    final historyCamera = _camera(tester);
    expect(historyCamera.center.latitude, greaterThan(37));
    final socket = harness.socket.telemetry.single..connect();
    socket.event('telemetry:snapshot', [harness.packet('2', latitude: 19.076)]);
    await _flush(tester);
    expect(
        _controller(tester).state.telemetry.vehicles.single.latitude, 19.076);
    _expectCamera(tester, historyCamera);
    history.clearHistory();
    await _flush(tester);
    expect(_camera(tester).center.latitude, closeTo(19.076, 0.000001));
    expect(_camera(tester).zoom, 16);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Log popup copies the full packet or formatted attributes and stays open',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    final writes = <String>[];
    var failNext = false;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        if (failNext) {
          failNext = false;
          throw PlatformException(code: 'unavailable');
        }
        writes.add(call.arguments['text'] as String);
      }
      return null;
    });
    addTearDown(() =>
        messenger.setMockMethodCallHandler(SystemChannels.platform, null));
    final raw = List.filled(120, '0100aaBB').join('\n');
    final attributes = {
      'gps': {'ok': true, 'distance': 0},
      'values': [null, 1, 'हिन्दी']
    };
    final json = const JsonEncoder.withIndent('  ').convert(attributes);
    harness.service.logRows = [
      for (var i = 0; i < 3; i++)
        {
          'id': '${i + 1}',
          'imei': 'imei-2',
          'packetType': 'test-log-$i',
          'serverTime':
              harness.clock.subtract(Duration(seconds: i)).toIso8601String(),
          if (i == 0) 'rawPacket': raw,
          if (i == 0) 'attributes': attributes,
          if (i == 1) 'attributes': '{"battery":90}',
        }
    ];
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    await tester.tap(find.byKey(const ValueKey('map-drag-handle')));
    await _flush(tester);
    await tester.tap(find.text('Logs'));
    await _flush(tester);
    await _flush(tester);
    await tester.tap(find.text('test-log-0'));
    await _flush(tester);
    final menu = find.byKey(const ValueKey('log-copy-menu'));
    final direct = find.byKey(const ValueKey('log-copy-single'));
    final close = find.descendant(
        of: find.byType(Dialog), matching: find.byIcon(Icons.close_rounded));
    expect(writes, isEmpty);
    await tester.tap(menu);
    await _flush(tester);
    await tester.tap(find.text('Raw packet').hitTestable().last);
    await _flush(tester);
    expect(writes, [raw]);
    expect(find.textContaining('Copied'), findsOneWidget);
    final contents = find.descendant(
        of: find.byType(Dialog), matching: find.byType(ListView));
    final copyJson = find.byKey(const ValueKey('log-copy-attributes'));
    await tester.dragUntilVisible(copyJson, contents, const Offset(0, -210));
    await _flush(tester);
    await tester.ensureVisible(copyJson);
    await _flush(tester);
    await tester.tap(copyJson);
    await _flush(tester);
    expect(writes, [raw, json]);
    final copyPacket = find.byKey(const ValueKey('log-copy-packet'));
    await tester.ensureVisible(copyPacket);
    await _flush(tester);
    await tester.tap(copyPacket);
    await _flush(tester);
    expect(writes, [raw, json, raw]);
    await tester.tap(close);
    await _flush(tester);

    await tester.tap(find.text('test-log-1'));
    await _flush(tester);
    expect(menu, findsNothing);
    failNext = true;
    await tester.tap(direct);
    await _flush(tester);
    expect(find.textContaining('Failed'), findsOneWidget);
    expect(writes, hasLength(3));
    await tester.tap(direct);
    await _flush(tester);
    expect(writes.last, '{"battery":90}');
    await tester.tap(close);
    await _flush(tester);
    await tester.tap(find.text('test-log-2'));
    await _flush(tester);
    expect(menu, findsNothing);
    expect(direct, findsNothing);
    expect(find.byType(Dialog), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  Future<void> openReplayTab(WidgetTester tester, _Harness harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    if (find.text('Replay').hitTestable().evaluate().isEmpty) {
      await tester.tap(find.byKey(const ValueKey('map-drag-handle')));
      await _flush(tester);
      await tester.ensureVisible(find.text('Replay'));
      await _flush(tester);
    }
    await tester.tap(find.text('Replay'));
    await _flush(tester);
    expect(find.byKey(const ValueKey('replay-days')).hitTestable(),
        findsOneWidget);
    expect(find.text('Get Replay'), findsNothing);
    expect(find.text('Date Time Range'), findsNothing);
    expect(harness.service.replayRequests, isEmpty);
  }

  _testMap('Map controls are independent circles with full 48dp touch targets',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final opener = _expectDrawerOpener(tester, single: false);
    final circles = find.byWidgetPredicate((widget) =>
        widget is Material &&
        widget.shape is CircleBorder &&
        widget.elevation == 1.5);
    expect(circles, findsNWidgets(6));
    for (final circle in circles.evaluate()) {
      if (identical(circle.widget, opener)) continue;
      expect(
          tester.getSize(find.byWidget(circle.widget)), const Size.square(36));
    }
    final bounds = <Rect>[];
    for (final label in [
      'Zoom in',
      'Zoom out',
      'Map type',
      'Map details',
      'Vehicles',
      'Close map'
    ]) {
      final box = tester.getRect(find.byTooltip(label));
      expect(box.size, const Size.square(48), reason: label);
      expect(bounds.any(box.overlaps), isFalse);
      bounds.add(box);
    }
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Replay date pills load one local day, ignore duplicate taps and cancel stale results',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    await openReplayTab(tester, harness);
    final service = harness.service;
    final pending = Completer<SuperadminVehicleReplay>();
    service.pendingReplay = pending;
    final today = DateUtils.dateOnly(DateTime.now());
    final before = DateTime.now();
    await tester.tap(find.text('Today').hitTestable());
    await _flush(tester);
    final request = service.replayRequests.single;
    expect(request.imei, 'imei-2');
    expect(request.limit, 5000);
    expect(request.from, today);
    expect(request.to.isBefore(before), isFalse);
    expect(request.to.isAfter(DateTime.now()), isFalse);
    await tester.tap(find.text('Today').hitTestable());
    await _flush(tester);
    expect(service.replayRequests, hasLength(1));
    service.pendingReplay = null;
    service.replayRows = [];
    await tester.tap(find.text('Yesterday').hitTestable());
    await _flush(tester);
    expect(request.token.isCancelled, isTrue);
    expect(service.replayRequests, hasLength(2));
    final previous = service.replayRequests.last;
    expect(previous.from, DateTime(today.year, today.month, today.day - 1));
    expect(previous.to, today.subtract(const Duration(milliseconds: 1)));
    expect(find.textContaining('No data available'), findsOneWidget);
    pending.complete(SuperadminVehicleReplay.fromJson(
        {'points': _pathPoints(harness.clock)}));
    await _flush(tester);
    expect(find.byTooltip('Clear replay'), findsNothing);
    expect(find.textContaining('No data available'), findsOneWidget);
    service.replayRows = null;
    await tester.tap(find.text('Yesterday').hitTestable());
    await _flush(tester);
    await _flush(tester);
    expect(find.byTooltip('Clear replay'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Replay Custom waits for OK, Cancel leaves the date and requests untouched',
      (tester, harness) async {
    tester.view.physicalSize = const Size(320, 680);
    await openReplayTab(tester, harness);
    await tester.ensureVisible(find.text('Custom'));
    await _flush(tester);
    await tester.tap(find.text('Custom').hitTestable());
    await _flush(tester);
    expect(find.byType(CalendarDatePicker), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await _flush(tester);
    expect(harness.service.replayRequests, isEmpty);
    await tester.tap(find.text('Custom').hitTestable());
    await _flush(tester);
    final now = DateTime.now();
    await tester.tap(find
        .descendant(
            of: find.byType(CalendarDatePicker), matching: find.text('1'))
        .first);
    await _flush(tester);
    expect(harness.service.replayRequests, isEmpty);
    expect(find.byType(CalendarDatePicker), findsOneWidget);
    await tester.tap(find.text('OK'));
    await _flush(tester);
    await _flush(tester);
    final req = harness.service.replayRequests.single;
    expect(req.from, DateTime(now.year, now.month, 1));
    expect(req.to.isAfter(DateTime.now()), isFalse);
    expect(DateUtils.isSameDay(req.to, req.from), isTrue);
    expect(find.byTooltip('Clear replay'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final leave in ['switch tab', 'dismiss drawer']) {
    _testMap('Replay cancels loading on $leave', (tester, harness) async {
      await openReplayTab(tester, harness);
      final wait = Completer<SuperadminVehicleReplay>();
      harness.service.pendingReplay = wait;
      await tester.tap(find.text('Yesterday').hitTestable());
      await _flush(tester);
      if (leave == 'switch tab') {
        await tester.tap(find.text('History'));
      } else {
        await tester.tap(find.byTooltip('Close drawer'));
      }
      await _flush(tester);
      expect(harness.service.replayRequests.single.token.isCancelled, isTrue);
      wait.complete(SuperadminVehicleReplay.fromJson(
          {'points': _pathPoints(harness.clock)}));
      await _flush(tester);
      expect(find.byTooltip('Clear replay'), findsNothing);
      if (leave == 'switch tab') {
        expect(find.byKey(const ValueKey('history-days')), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }

  _testMap('Replay separates twelve nearby stop buttons at fleet zoom',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    Map<String, dynamic> point(int stop, int offset, double speed) => {
          'eventTime': harness.clock
              .add(Duration(seconds: stop * 300 + offset))
              .toIso8601String(),
          'latitude': 28.61 + stop * .0001,
          'longitude': 77.21,
          'speedKph': speed,
          'ignition': false,
        };
    harness.service.replayRows = [
      for (var stop = 0; stop < 12; stop++) ...[
        point(stop, 0, 0),
        point(stop, 180, 0),
        point(stop, 225, 23),
      ],
    ];
    await openReplayTab(tester, harness);
    await tester.tap(find.text('Today').hitTestable());
    await _flush(tester);
    await _flush(tester);
    final map =
        tester.widget<FlutterMap>(find.byType(FlutterMap)).mapController!;
    map.move(const LatLng(28.61, 77.21), 10);
    await _flush(tester);
    final buttons = <Rect>[];
    for (var i = 1; i <= 12; i++) {
      final pin = find.byKey(ValueKey('replay-stop-$i'));
      expect(pin.hitTestable(), findsOneWidget);
      final box = tester.getRect(pin);
      expect(buttons.any(box.overlaps), isFalse, reason: 'Stop $i');
      buttons.add(box);
    }
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Replay numbers pins above endpoints, shows visits and closes only the stop sheet',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    Map<String, dynamic> point(int seconds, double lat, double speed) => {
          'eventTime':
              harness.clock.add(Duration(seconds: seconds)).toIso8601String(),
          'latitude': lat,
          'longitude': 77.21,
          'speedKph': speed,
          'ignition': false,
        };
    harness.service.replayRows = [
      point(0, 28.61, 0),
      point(180, 28.61, 0),
      point(200, 28.62, 23),
      point(260, 28.63, 0),
      point(500, 28.63, 0),
      point(550, 28.62, 18),
      point(580, 28.61, 0),
      point(880, 28.61, 0),
      point(920, 28.62, 25),
      point(960, 28.61015, 0),
      point(1140, 28.61015, 0),
    ];
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    await tester.tap(find.text('Replay'));
    await _drawerAnimation(tester);
    await _flush(tester);
    expect(find.text('Get Replay'), findsNothing);
    await tester.tap(find.text('Today').hitTestable());
    await _flush(tester);
    await _flush(tester);
    final first = find.byKey(const ValueKey('replay-stop-1'));
    final second = find.byKey(const ValueKey('replay-stop-2'));
    expect(first.hitTestable(), findsOneWidget);
    expect(second.hitTestable(), findsOneWidget);
    final nearby = find.byKey(const ValueKey('replay-stop-4'));
    expect(nearby.hitTestable(), findsOneWidget);
    expect(tester.getRect(first).overlaps(tester.getRect(nearby)), isFalse);
    expect(find.text('1 +1'), findsOneWidget);
    final close = find.byKey(const ValueKey('replay-stop-close'));
    expect(close, findsNothing);
    await tester.tap(first);
    await _flush(tester);
    expect(close.hitTestable(), findsOneWidget);
    expect(find.textContaining('#1'), findsOneWidget);
    expect(find.textContaining('#3'), findsOneWidget);
    expect(find.text('3m'), findsOneWidget);
    expect(find.text('5m'), findsOneWidget);
    expect(find.text('28.61000, 77.21000'), findsOneWidget);
    await tester.tap(close);
    await _flush(tester);
    expect(close, findsNothing);
    expect(first.hitTestable(), findsOneWidget);
    await tester.tap(second);
    await _flush(tester);
    expect(find.textContaining('#2'), findsOneWidget);
    expect(find.text('4m'), findsOneWidget);
    await tester.tap(close);
    await _flush(tester);
    await tester.tap(nearby);
    await _flush(tester);
    expect(find.textContaining('#4'), findsOneWidget);
    expect(find.text('28.61015, 77.21000'), findsOneWidget);
    await tester.tap(close);
    await _flush(tester);
    // Pan a crowded stop directly under the toolbar. Keep its location,
    // but leave both the numbered head and the controls tappable.
    final map =
        tester.widget<FlutterMap>(find.byType(FlutterMap)).mapController!;
    final camera = map.camera;
    final zoomButton = tester.getCenter(find.byTooltip('Zoom out'));
    final anchor = zoomButton + const Offset(0, 32);
    final delta = tester.getCenter(find.byType(FlutterMap)) - anchor;
    const gps = LatLng(28.61, 77.21);
    final centre = camera.project(gps) + math.Point<double>(delta.dx, delta.dy);
    map.move(camera.unproject(centre), camera.zoom);
    await _flush(tester);
    final projected = map.camera.project(gps) - map.camera.pixelOrigin;
    expect(projected.x, closeTo(anchor.dx, 2));
    expect(projected.y, closeTo(anchor.dy, 2));
    for (final control in ['Zoom in', 'Zoom out', 'Map type', 'Map details']) {
      expect(
          tester
              .getRect(first)
              .overlaps(tester.getRect(find.byTooltip(control))),
          isFalse);
    }
    expect(first.hitTestable(), findsOneWidget);
    await tester.tap(first);
    await _flush(tester);
    expect(find.text('28.61000, 77.21000'), findsOneWidget);
    await tester.tap(close);
    await _flush(tester);
    await tester.tap(find.byTooltip('Clear replay'));
    await _flush(tester);
    expect(first, findsNothing);
    expect(second, findsNothing);
    expect(tester.takeException(), isNull);
  });

  _testMap('clearing replay restores the live camera until the next fix',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    await _manuallyPositionMap(tester);
    tester
        .widget<FlutterMap>(find.byType(FlutterMap))
        .mapController!
        .rotate(20);
    await tester.pump();
    // The marker must be visible to open the actual vehicle drawer.
    tester
        .widget<FlutterMap>(find.byType(FlutterMap))
        .mapController!
        .move(_markers(tester).single.point, _camera(tester).zoom);
    await tester.pump();
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    await tester.pump(const Duration(milliseconds: 400));
    final centered = _camera(tester);
    await tester.dragFrom(const Offset(100, 250), const Offset(55, 35));
    await _flush(tester);
    final liveCamera = _camera(tester);
    expect(liveCamera.center, isNot(centered.center));
    await tester.tap(find.text('Replay'));
    await _drawerAnimation(tester);
    await _flush(tester);
    expect(find.text('Get Replay'), findsNothing);
    await tester.tap(find.text('Today').hitTestable());
    await _flush(tester);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byTooltip('Clear replay'), findsOneWidget);
    expect(_camera(tester).center.latitude, greaterThan(37));
    await tester.tap(find.byTooltip('Clear replay'));
    await _flush(tester);
    await _expectTrackingAfterNextFix(tester, harness, liveCamera);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'a snapped location during vehicle focus catches up without another packet',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final socket = harness.socket.telemetry.single..connect();
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    socket.event('telemetry:update', harness.packet('2', latitude: 19.076));
    await _flush(tester);
    await tester.pump(const Duration(milliseconds: 400));
    expect(_camera(tester).zoom, 16);
    expect(_camera(tester).center.latitude, inInclusiveRange(19.07, 19.08));
    expect(_markers(tester).single.point.latitude, 19.076);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'changing target while vehicle details are open safely replaces the map scope',
      (tester, harness) async {
    final target = ValueNotifier<LiveMapVehicleTarget?>(
        const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'));
    addTearDown(target.dispose);
    await tester.pumpWidget(harness.app(ValueListenableBuilder(
      valueListenable: target,
      builder: (context, value, child) =>
          LiveMapScreen(config: harness.config, vehicleTarget: value),
    )));
    await _flush(tester);
    final previous = _controller(tester);
    final previousSocket = harness.socket.telemetry.single..connect();
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _drawerAnimation(tester);
    expect(find.text('Details'), findsOneWidget);
    // Queue a details rebuild as the selected-map ProviderScope is replaced.
    previousSocket.event(
        'telemetry:update', harness.packet('2', speed: 67, latitude: 28.6142));
    target.value = const LiveMapVehicleTarget(vehicleId: '3', imei: 'imei-3');
    await _flush(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(previous.mounted, isFalse);
    expect(previousSocket.disconnected, isTrue);
    expect(find.text('Details'), findsNothing);
    expect(_controller(tester).state.telemetry.vehicles.single.id, '3');
    expect(_markers(tester).single.key, const ValueKey('imei:imei-3'));
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'changing selected target recreates its scope and ordinary map uses the fleet scene',
      (tester, harness) async {
    final target = ValueNotifier<LiveMapVehicleTarget?>(
        const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'));
    addTearDown(target.dispose);
    await tester.pumpWidget(harness.app(ValueListenableBuilder(
      valueListenable: target,
      builder: (context, value, child) =>
          LiveMapScreen(config: harness.config, vehicleTarget: value),
    )));
    await _flush(tester);
    final oldController = _controller(tester);
    final oldSocket = harness.socket.telemetry.single..connect();
    expect(oldController.state.telemetry.vehicles.single.id, '2');

    target.value = const LiveMapVehicleTarget(vehicleId: '3', imei: 'imei-3');
    await _flush(tester);
    final nextController = _controller(tester);
    expect(nextController, isNot(same(oldController)));
    expect(oldController.mounted, isFalse);
    expect(oldSocket.disconnected, isTrue);
    expect(nextController.state.telemetry.vehicles.single.id, '3');
    expect(_markers(tester).single.key, const ValueKey('imei:imei-3'));
    oldSocket.event('telemetry:update', harness.packet('2', speed: 99));
    await _flush(tester);
    expect(nextController.state.telemetry.vehicles.single.id, '3');

    target.value = null;
    await _flush(tester);
    final fleetSocket = harness.socket.maps.single..connect();
    fleetSocket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(fleetSocket, harness.clock, count: 3);
    await _flush(tester);
    final fleetController = _controller(tester);
    expect(fleetController.state.telemetry.vehicles, hasLength(3));
    expect(fleetController.state.telemetry.allCount, 3);
    expect(_markers(tester), hasLength(3));
    expect(_markers(tester).map((marker) => marker.key).toSet(), {
      const ValueKey('imei:imei-1'),
      const ValueKey('imei:imei-2'),
      const ValueKey('imei:imei-3'),
    });
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'pending or failed geofences never cover or hide the selected vehicle',
      (tester, harness) async {
    harness.delayedGeofences = Completer<List<SuperadminMapGeofence>>();
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    expect(_markers(tester), hasLength(1));
    expect(find.text('Loading geofences'), findsNothing);
    harness.delayedGeofences!.completeError(StateError('Overlay unavailable'));
    await _flush(tester);
    expect(_markers(tester), hasLength(1));
    expect(find.text('geofences unavailable'), findsNothing);
    expect(tester.takeException(), isNull);
  }, config: LiveMapRoleConfig.superadmin(), showGeofence: true);

  _testMap(
      'production fleet map handles 5000 scene leaves, lazy paging and global search',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 5000, clusterOnly: true);
    await _flush(tester);
    expect(_controller(tester).state.telemetry.allCount, 5000);
    final cluster = find.byWidgetPredicate(
        (widget) => widget.runtimeType.toString() == '_VehicleClusterMarker');
    expect(cluster, findsOneWidget);
    final zoomBefore = _camera(tester).zoom;
    await tester.tap(cluster);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    expect(_camera(tester).zoom, greaterThan(zoomBefore));
    await tester.pump(const Duration(milliseconds: 400));
    final focused = _camera(tester);
    _sendFleetScene(socket, harness.clock, count: 5000, revision: 2);
    await _flush(tester);
    _expectCamera(tester, focused);
    expect(_markers(tester).length, lessThanOrEqualTo(250));
    expect(harness.requests, isEmpty);
    await tester.tap(find.byIcon(Icons.keyboard_arrow_up_rounded));
    await _drawerAnimation(tester);
    await _flush(tester);
    expect(
        find.byKey(const ValueKey('fleet-directory-search')), findsOneWidget);
    expect(_controller(tester).state.fleet!.directory, hasLength(100));
    expect(harness.requests.any((r) => r.uri.path.contains('map-telemetry')),
        isFalse);
    await tester.enterText(
        find.byKey(const ValueKey('fleet-directory-search')), 'vehicle-19999');
    await tester.pump(const Duration(milliseconds: 350));
    await _flush(tester);
    expect(
        harness.requests
            .where((r) => r.uri.path.endsWith('/vehicles'))
            .last
            .queryParameters['search'],
        'vehicle-19999');
    final row = _controller(tester).state.fleet!.directory.single;
    expect(row.id, '19999');
    expect(row.hasValidLocation, isTrue);
    await tester.tap(find.byKey(const ValueKey('19999')));
    await _flush(tester);
    await _drawerAnimation(tester);
    expect(find.text('Details'), findsNothing);
    final field = find.byKey(const ValueKey('fleet-directory-search'));
    expect(field, findsOneWidget);
    expect(tester.widget<TextField>(field).controller!.text, 'vehicle-19999');
    _expectListFocus(tester, LatLng(row.latitude, row.longitude));
    expect(_camera(tester).zoom, greaterThanOrEqualTo(18));
    expect(
        harness.requests.where((r) => r.uri.path.endsWith('/vehicles/19999')),
        isEmpty);
    expect(harness.socket.maps, hasLength(1));
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'actual admin vehicle card opens a single map and closing preserves list search',
      (tester, harness) async {
    final listService = _AdminVehicleService();
    final router = GoRouter(
      initialLocation: RoutePaths.adminVehicles,
      routes: [
        GoRoute(
          path: RoutePaths.adminVehicles,
          builder: (context, state) => const AdminVehiclesScreen(),
        ),
        GoRoute(
          path: RoutePaths.adminVehicleTracking,
          builder: (context, state) => AdminMapScreen(
            vehicleTarget: LiveMapVehicleTarget(
              vehicleId: state.pathParameters['vehicleId']!,
              imei: state.uri.queryParameters['imei'] ?? '',
            ),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...harness.overrides,
        adminVehicleServiceProvider.overrideWithValue(listService),
      ],
      child: MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await _flush(tester);
    final listSearch = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        (widget.decoration?.hintText?.startsWith('Search vehicle,') ?? false));
    await tester.enterText(listSearch, 'Vehicle 2');
    await _flush(tester);
    final listContainer = ProviderScope.containerOf(
        tester.element(find.byType(AdminVehiclesScreen)));
    final listController =
        listContainer.read(adminVehiclesControllerProvider.notifier);
    expect(listController.state.searchQuery, 'Vehicle 2');
    expect(find.byTooltip('Track vehicle'), findsOneWidget);
    await tester.tap(find.byTooltip('Track vehicle'));
    await _flush(tester);
    expect(find.byType(AdminMapScreen), findsOneWidget);
    expect(_controller(tester).state.telemetry.vehicles.single.id, '2');
    expect(_markers(tester), hasLength(1));
    await tester.tap(find.byTooltip('Close map'));
    await _flush(tester);
    expect(router.routeInformationProvider.value.uri.path,
        RoutePaths.adminVehicles);
    expect(find.byType(AdminVehiclesScreen), findsOneWidget);
    expect(find.byType(AdminMapScreen), findsNothing);
    expect(listContainer.read(adminVehiclesControllerProvider.notifier),
        same(listController));
    expect(listController.state.searchQuery, 'Vehicle 2');
    expect(tester.widget<TextField>(listSearch).controller!.text, 'Vehicle 2');
    expect(listService.loads, 0);
    expect(
        harness.requests.where((r) => r.uri.path.endsWith('/admin/vehicles')),
        hasLength(2));
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'map zoom buttons retain follow and clear the controls on short screens',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final before = _camera(tester);
    final plus = find.byTooltip('Zoom in');
    final minus = find.byTooltip('Zoom out');
    await tester.tap(plus);
    await tester.pump();
    expect(_camera(tester).zoom, before.zoom + 1);
    expect(_camera(tester).center, before.center);
    await tester.tap(minus);
    await tester.pump();
    _expectCamera(tester, before);
    _expectTrackingControls(single: true);
    for (final size in [const Size(320, 568), const Size(720, 300)]) {
      tester.view.physicalSize = size;
      await _flush(tester);
      final controls = [
        plus,
        minus,
        find.byTooltip('Map type'),
        find.byTooltip('Map details'),
        find.byTooltip('Close map'),
        find.byKey(const ValueKey('vehicle-recenter')),
      ];
      final targets = <Rect>[];
      for (final control in controls) {
        expect(control.hitTestable(), findsOneWidget);
        final rect = tester.getRect(control);
        expect(rect.width, greaterThanOrEqualTo(48));
        expect(rect.height, greaterThanOrEqualTo(48));
        expect(targets.any((other) => rect.overlaps(other)), isFalse);
        targets.add(rect);
      }
      expect(tester.takeException(), isNull);
    }
  });

  _testMap('map zoom works with a two-finger twist without rotating the map',
      (tester, harness) async {
    tester.view.physicalSize = const Size(320, 568);
    harness.textScale = 2;
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final map = find.byType(FlutterMap);
    final interactions =
        tester.widget<FlutterMap>(map).options.interactionOptions;
    expect(InteractiveFlag.hasRotate(interactions.flags), isFalse);
    expect(InteractiveFlag.hasDrag(interactions.flags), isTrue);
    expect(InteractiveFlag.hasPinchZoom(interactions.flags), isTrue);
    final before = _camera(tester);
    final center = tester.getCenter(map) + const Offset(0, 90);
    final a =
        await tester.startGesture(center - const Offset(40, 0), pointer: 1);
    final b =
        await tester.startGesture(center + const Offset(40, 0), pointer: 2);
    for (var i = 1; i <= 5; i++) {
      final delta = Offset(40 + 5.0 * i, 14.0 * i);
      await a.moveTo(center - delta);
      await b.moveTo(center + delta);
      await tester.pump(const Duration(milliseconds: 32));
    }
    await a.up();
    await b.up();
    await _flush(tester);
    expect(_camera(tester).rotation, 0);
    expect(_camera(tester).zoom, greaterThan(before.zoom));
    expect(find.byTooltip('Reset north'), findsNothing);
    expect(tester.takeException(), isNull);
  });
  _testMap(
      'All fits the fleet between controls and ignores stale bounds after a filter change',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.padding = const FakeViewPadding(top: 35, bottom: 44);
    addTearDown(tester.view.resetPadding);
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    const bounds = [77.20, 27.18, 77.96, 28.62];
    _sendFleetScene(socket, harness.clock,
        count: 50, clusterOnly: true, bounds: bounds);
    await _flush(tester);

    void expectOverview() {
      final camera = _camera(tester);
      double y(LatLng point) =>
          camera.nonRotatedSize.y / 2 +
          (camera.project(point) - camera.project(camera.center)).y;
      expect(y(const LatLng(28.62, 77.20)),
          greaterThan(tester.getBottomLeft(find.text('All')).dy + 20));
      expect(
          y(const LatLng(27.18, 77.96)),
          lessThan(tester
                  .getTopLeft(find.byIcon(Icons.keyboard_arrow_up_rounded))
                  .dy -
              20));
    }

    expectOverview();
    final initial = _camera(tester);
    await tester.tap(find.text('Stop'));
    await _flush(tester);
    _sendFleetScene(socket, harness.clock,
        count: 1, revision: 2, bounds: const [77.96, 27.18, 77.96, 27.18]);
    await _flush(tester);
    expect(_camera(tester).zoom, greaterThan(initial.zoom));
    await tester.tap(find.text('All'));
    await _flush(tester);
    _sendFleetScene(socket, harness.clock,
        count: 50, revision: 3, clusterOnly: true, bounds: bounds);
    await _flush(tester);
    expectOverview();
    _expectCamera(tester, initial);

    final open = find.byIcon(Icons.keyboard_arrow_up_rounded);
    final closePoint = tester.getCenter(find.byTooltip('Close map'));
    await tester.tap(open);
    await _drawerAnimation(tester);
    await tester.tapAt(closePoint);
    await _drawerAnimation(tester);
    expect(open, findsOneWidget);
    expect(find.byKey(const ValueKey('fleet-directory-search')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Map drawers share a six-dot grip and tab scrolling never resizes or closes Details',
      (tester, harness) async {
    tester.view.physicalSize = const Size(360, 720);
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    harness.socket.telemetry.single.connect();
    await _flush(tester);

    final grip = find.byKey(const ValueKey('map-drag-handle'));
    void expectGrip() {
      expect(grip.hitTestable(), findsOneWidget);
      final dots =
          find.descendant(of: grip, matching: find.byType(DecoratedBox));
      expect(dots, findsNWidgets(6));
      final centers = [
        for (var i = 0; i < 6; i++) tester.getCenter(dots.at(i))
      ];
      expect(centers.map((p) => p.dx).toSet(), hasLength(3));
      expect(centers.map((p) => p.dy).toSet(), hasLength(2));
      expect(tester.getSize(grip), const Size.square(48));
      expect((centers.first.dx + centers.last.dx) / 2,
          closeTo(tester.getCenter(grip).dx, .5));
      expect(tester.getCenter(grip).dx, lessThan(40));
    }

    await tester.tap(find.byTooltip('Vehicle details'));
    await _drawerAnimation(tester);
    expectGrip();
    expect(find.byKey(const ValueKey('fleet-directory-search')), findsNothing);
    final initialTop = tester.getTopLeft(grip);
    await tester.tap(find.text('Replay'));
    await _flush(tester);
    expect(tester.getTopLeft(grip), initialTop);
    await tester.tap(find.text('Details'));
    await _flush(tester);
    expect(tester.getTopLeft(grip), initialTop);

    Future<void> expectFreeResize() async {
      final start = tester.getCenter(grip).dy;
      await tester.drag(grip, const Offset(0, -83));
      await _flush(tester);
      expect(tester.getCenter(grip).dy, closeTo(start - 83, 1));
      await tester.fling(grip, const Offset(0, 39), 880);
      await _flush(tester);
      expect(tester.getCenter(grip).dy, closeTo(start - 44, 1));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.getCenter(grip).dy, closeTo(start - 44, 1));
    }

    await expectFreeResize();
    final listTop = tester.getTopLeft(grip);
    await tester.tap(grip);
    await _flush(tester);
    expect(tester.getTopLeft(grip).dy, lessThan(listTop.dy - 100));
    await tester.tap(grip);
    await _flush(tester);
    expect(tester.getTopLeft(grip).dy, closeTo(listTop.dy, 1));
    await tester.binding.handlePopRoute();
    await _drawerAnimation(tester);

    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _drawerAnimation(tester);
    await _flush(tester);
    expectGrip();
    expect(tester.getBottomLeft(grip).dy,
        closeTo(tester.getTopLeft(find.byType(TabBar)).dy, 10));
    await expectFreeResize();
    final detailsTop = tester.getTopLeft(grip);
    final tabsTop = tester.getTopLeft(find.byType(TabBar));
    final overview = find.byKey(const ValueKey('map-vehicle-overview'));
    final scroll = tester.widget<ListView>(overview).controller!;
    await tester.drag(overview, const Offset(0, -110));
    await _flush(tester);
    expect(scroll.offset, greaterThan(10));
    expect(tester.getTopLeft(grip), detailsTop);
    expect(tester.getTopLeft(find.byType(TabBar)), tabsTop);

    await tester.fling(overview, const Offset(0, 200), 1400);
    await _flush(tester);
    expect(scroll.offset, closeTo(0, 1));
    expect(tester.getTopLeft(grip), detailsTop);

    await tester.drag(grip, const Offset(0, -139));
    await _flush(tester);
    expect(tester.getTopLeft(grip).dy, closeTo(detailsTop.dy - 139, 1));
    await tester.drag(grip, const Offset(0, 183));
    await _flush(tester);
    final low = tester.getTopLeft(grip);
    expect(low.dy, closeTo(initialTop.dy, 1));
    await tester.tap(find.text('Replay'));
    await _drawerAnimation(tester);
    await _flush(tester);
    final replay = find.byKey(const ValueKey('replay-days'));
    final dateScroll =
        find.descendant(of: replay, matching: find.byType(Scrollable)).first;
    final datePosition = tester.state<ScrollableState>(dateScroll).position;
    expect(datePosition.axis, Axis.horizontal);
    expect(datePosition.pixels, 0);
    await tester.drag(replay, const Offset(-800, 0));
    expect(datePosition.pixels, greaterThan(10));
    await _flush(tester);
    expect(find.text('Custom').hitTestable(), findsOneWidget);
    await tester.drag(replay, const Offset(0, -95));
    await _flush(tester);
    expect(find.text('Custom').hitTestable(), findsOneWidget);
    expect(find.byKey(const ValueKey('replay-days')).hitTestable(),
        findsOneWidget);
    expect(tester.getTopLeft(grip), low);
    await tester.drag(grip, const Offset(0, -328));
    await _flush(tester);
    expect(tester.getTopLeft(grip).dy, closeTo(low.dy - 328, 1));
    await tester.tap(grip);
    await _flush(tester);
    expect(tester.getTopLeft(grip).dy, lessThan(low.dy - 328));
    await tester.tap(grip);
    await _flush(tester);
    expect(tester.getTopLeft(grip).dy, closeTo(low.dy - 328, 1));
    await tester.tap(find.byTooltip('Close drawer'));
    await _drawerAnimation(tester);
    expect(grip, findsNothing);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Vehicle rows scroll independently and only the header resizes the list',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 100, clusterOnly: true);
    await _flush(tester);
    await tester.tap(find.byIcon(Icons.keyboard_arrow_up_rounded));
    await _drawerAnimation(tester);
    await _flush(tester);

    final search = find.byKey(const ValueKey('fleet-directory-search'));
    final firstRow = find.byKey(const ValueKey('1'));
    final list = find.ancestor(of: firstRow, matching: find.byType(ListView));
    final rows = tester.widget<ListView>(list).controller!;
    final top = tester.getTopLeft(search);
    final start = tester.getCenter(list);
    final camera = _camera(tester);
    await tester.dragFrom(start, const Offset(0, -140));
    await _flush(tester);
    expect(tester.getTopLeft(search), top);
    expect(rows.offset, greaterThan(70));
    expect(firstRow.hitTestable(), findsNothing);
    final position = rows.offset;

    // The handle works in both directions even with the list scrolled.
    final grip = find.byKey(const ValueKey('map-drag-handle'));
    await tester.drag(grip, const Offset(0, -230));
    await _flush(tester);
    final raised = tester.getTopLeft(search);
    expect(raised.dy, lessThan(top.dy - 100));
    expect(rows.offset, closeTo(position, 1));
    await tester.drag(grip, const Offset(0, 220));
    await _flush(tester);
    expect(tester.getTopLeft(search).dy, greaterThan(raised.dy + 100));
    expect(rows.offset, closeTo(position, 1));

    // Reaching the first or last row must never transfer a drag to the sheet.
    final resized = tester.getTopLeft(search);
    final rowPoint = resized + const Offset(90, 93);
    rows.jumpTo(0);
    await tester.pump();
    await tester.flingFrom(rowPoint, const Offset(0, 110), 1200);
    await _flush(tester);
    expect(tester.getTopLeft(search), resized);
    expect(rows.offset, closeTo(0, 1));
    rows.jumpTo(rows.position.maxScrollExtent);
    await _flush(tester);
    await tester.flingFrom(rowPoint, const Offset(0, -130), 1200);
    await _flush(tester);
    expect(tester.getTopLeft(search), resized);
    expect(find.text('Details'), findsNothing);
    _expectCamera(tester, camera);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Fleet choices keep the list open until an outside tap, and only the marker opens details',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 3);
    await _flush(tester);
    final field = find.byKey(const ValueKey('fleet-directory-search'));
    expect(_controller(tester).state.telemetry.allCount, 3);
    expect(field, findsNothing);
    await tester.tap(find.byIcon(Icons.keyboard_arrow_up_rounded));
    await _drawerAnimation(tester);
    await _flush(tester);
    final rows = _controller(tester).state.fleet!.directory;
    for (final index in [0, 2]) {
      final row = rows[index];
      await tester.tap(find.byKey(ValueKey(row.id)));
      await _flush(tester);
      expect(field, findsOneWidget);
      expect(find.text('Details'), findsNothing);
      _expectListFocus(tester, LatLng(row.latitude, row.longitude));
      expect(
          harness.requests
              .any((r) => r.uri.path.endsWith('/vehicles/${row.id}')),
          isFalse);
    }
    final top = tester.getTopLeft(field);
    await tester.drag(
        find.byKey(const ValueKey('map-drag-handle')), const Offset(0, -230));
    // Allow the resize debounce and camera movement to finish.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(tester.getTopLeft(field).dy, lessThan(top.dy));
    _expectListFocus(tester, LatLng(rows[2].latitude, rows[2].longitude));
    await tester.tapAt(const Offset(25, 118));
    await _drawerAnimation(tester);
    expect(field, findsNothing);
    expect(find.text('Details'), findsNothing);
    final marker = _markers(tester)
        .firstWhere((m) => m.key == const ValueKey('imei:imei-3'));
    final full = tester.getRect(find.byType(FlutterMap));
    final beforeSelection = _camera(tester).zoom;
    await tester.tap(find.byKey(marker.key!));
    await _flush(tester);
    expect(find.text('Details'), findsOneWidget);
    expect(find.text('Logs'), findsOneWidget);
    expect(find.text('Replay'), findsOneWidget);
    _expectVehicleSplit(tester, full, full.height / 4);
    _expectCameraOnMarker(tester, marker);
    final zoom = _camera(tester).zoom;
    expect(zoom, closeTo(math.max(beforeSelection, 17.0), .000001));
    await tester.drag(find.byKey(const ValueKey('vehicle-split-handle')),
        const Offset(0, -137));
    await _flush(tester);
    _expectVehicleSplit(tester, full, full.height / 4 + 137);
    _expectCameraOnMarker(tester, marker);
    expect(_camera(tester).zoom, closeTo(zoom, .000001));
    _expectTrackingControls(single: false);
    await tester.binding.handlePopRoute();
    await _flush(tester);
    expect(find.text('Details'), findsNothing);
    expect(tester.getRect(find.byType(FlutterMap)), full);
    expect(harness.socket.maps, hasLength(1));
    expect(tester.takeException(), isNull);
  });

  Future<_Connection> openFleetDrawer(
      WidgetTester tester, _Harness harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 1);
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    expect(find.byKey(const ValueKey('map-vehicle-overview')), findsOneWidget);
    return socket;
  }

  const pip = MethodChannel('openvts/map_pip');
  final floatButton = find.byKey(const ValueKey('map-picture-in-picture'));
  final floatingStatus = find.byKey(const ValueKey('floating-map-status'));
  void mockPip(WidgetTester tester, {bool allowed = true, bool video = false}) {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(pip, (call) async {
      if (call.method == 'supported') return true;
      expect(call.method, video ? 'enterVideo' : 'enter');
      return allowed;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(pip, null));
  }

  Future<void> expandPip(WidgetTester tester) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      pip.name,
      const StandardMethodCodec()
          .encodeMethodCall(const MethodCall('changed', false)),
      (_) {},
    );
    await _flush(tester);
  }

  _testMap(
      'floating map keeps the selected vehicle live, restores the tab and stops when hidden',
      (tester, harness) async {
    mockPip(tester);
    final socket = await openFleetDrawer(tester, harness);
    final controller = _controller(tester);
    await tester.tap(find.text('Replay'));
    await _flush(tester);
    expect(tester.getSize(floatButton), const Size.square(48));
    await tester.tap(floatButton);
    await _flush(tester);
    controller.didChangeAppLifecycleState(AppLifecycleState.inactive);
    tester.view.physicalSize = const Size(164, 123);
    await _flush(tester);
    expect(socket.disconnected, isFalse);
    expect(floatingStatus, findsOneWidget);
    expect(find.text('Vehicle 1'), findsOneWidget);
    expect(find.text('Replay'), findsNothing);
    expect(find.byTooltip('Zoom in'), findsNothing);
    expect(tester.getSize(find.byType(FlutterMap)), const Size(164, 123));
    final interest =
        socket.emits.lastWhere((e) => e.$1 == 'map:set-interest').$2;
    expect(interest['selectedId'], 1);
    socket.event('map:state', {
      ...fleetEnvelope(interest: interest['interestRevision'] as int),
      'sequence': 1,
      'states': [
        fleetWireVehicle(1,
            revision: 2, now: harness.clock.add(const Duration(seconds: 8)))
          ..['latitude'] = 28.625
          ..['speedKph'] = 61.0,
      ],
      'removeIds': [],
    });
    await _flush(tester);
    expect(controller.state.telemetry.vehicles.single.latitude, 28.625);
    expect(find.textContaining('61'), findsOneWidget);
    tester.view.physicalSize = const Size(256, 192);
    await _flush(tester);
    expect(tester.getSize(find.byType(FlutterMap)), const Size(256, 192));
    expect(harness.socket.maps, hasLength(1));
    controller.didChangeAppLifecycleState(AppLifecycleState.resumed);
    tester.view.physicalSize = const Size(390, 844);
    await expandPip(tester);
    expect(floatingStatus, findsNothing);
    expect(floatButton, findsOneWidget);
    expect(tester.widget<TabBar>(find.byType(TabBar)).controller!.index, 2);
    expect(socket.disconnected, isFalse);
    controller.didChangeAppLifecycleState(AppLifecycleState.inactive);
    expect(socket.disconnected, isTrue);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'A route rebuild in PiP keeps the current vehicle, camera actions and telemetry subscription',
      (tester, harness) async {
    mockPip(tester);
    harness.service.cameras = true;
    late StateSetter rebuild;
    await tester.pumpWidget(harness.app(StatefulBuilder(builder: (_, update) {
      rebuild = update;
      return LiveMapScreen(
          config: LiveMapRoleConfig.admin(),
          vehicleTarget:
              LiveMapVehicleTarget(vehicleId: 2.toString(), imei: 'imei-2'));
    })));
    await _flush(tester);
    final controller = _controller(tester);
    final connection = harness.socket.telemetry.single..connect();
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    await tester.tap(floatButton);
    await _flush(tester);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    try {
      tester.view.physicalSize = const Size(176, 132);
      await _flush(tester);
      rebuild(() {});
      await _flush(tester);
      expect(_controller(tester), same(controller));
      expect(connection.disconnected, isFalse);
      expect(floatingStatus, findsOneWidget);
      expect(_markers(tester), hasLength(1));
      expect(find.textContaining('reconnecting'), findsNothing);
    } finally {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }
    tester.view.physicalSize = const Size(390, 844);
    await expandPip(tester);
    expect(find.byKey(const ValueKey('map-dashcam')), findsOneWidget);
    expect(harness.socket.telemetry, hasLength(1));
    expect(tester.takeException(), isNull);
  });

  _testMap('an access timeout offers access retry without polling a new fleet',
      (tester, harness) async {
    final socket = await openFleetDrawer(tester, harness);
    final auth =
        ProviderScope.containerOf(tester.element(find.byType(LiveMapScreen)))
            .read(authControllerProvider.notifier) as _Auth;
    final user = auth.state.user!;
    final connections = harness.socket.maps.length;
    auth.publish(user.copyWith(access: const MobileAccess.unavailable()));
    await _flush(tester);
    expect(socket.disconnected, isTrue);
    expect(find.byType(FlutterMap), findsNothing);
    expect(find.text('Live tracking reconnecting…'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await _flush(tester);
    expect(auth.refreshes, 1);
    expect(harness.socket.maps.length, connections);
    auth.publish(user);
    await _flush(tester);
    expect(harness.socket.maps.length, connections + 1);
    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.text('Live tracking reconnecting…'), findsNothing);
  });

  _testMap(
      'floating map clears data during an access timeout and revalidates the same selection',
      (tester, harness) async {
    mockPip(tester);
    final socket = await openFleetDrawer(tester, harness);
    final auth =
        ProviderScope.containerOf(tester.element(find.byType(LiveMapScreen)))
            .read(authControllerProvider.notifier) as _Auth;
    final user = auth.state.user!;
    await tester.tap(floatButton);
    await _flush(tester);
    tester.view.physicalSize = const Size(174, 130);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    try {
      auth.publish(user.copyWith(access: const MobileAccess.unavailable()));
      await _flush(tester);
      expect(socket.disconnected, isTrue);
      expect(find.byType(FlutterMap), findsNothing);
      expect(find.text('Vehicle 1'), findsNothing);
      expect(find.text('Live tracking reconnecting…'), findsOneWidget);
      auth.publish(user.copyWith(id: 'other'));
      await _flush(tester);
      expect(find.byType(FlutterMap), findsNothing);
      expect(find.text('Vehicle 1'), findsNothing);
      auth.publish(user);
      await _flush(tester);
      expect(floatingStatus, findsOneWidget);
      expect(find.text('Vehicle 1'), findsNothing);
      final next = harness.socket.maps.last..connect();
      next.event('map:open', fleetEnvelope(scene: 0, interest: 0));
      await _flush(tester);
      _sendFleetScene(next, harness.clock, count: 2);
      await _flush(tester);
      expect(
          next.emits
              .lastWhere((m) => m.$1 == 'map:set-interest')
              .$2['selectedId'],
          1);
      expect(_markers(tester), hasLength(1));
      expect(find.text('Vehicle 1'), findsOneWidget);
      expect(find.byTooltip('Zoom in'), findsNothing);
    } finally {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }
    tester.view.physicalSize = const Size(390, 844);
    await expandPip(tester);
    expect(find.text('Details'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  _testMap('floating fleet fits and restores the original area after resizing',
      (tester, harness) async {
    mockPip(tester);
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 3);
    await _flush(tester);
    final previous = _camera(tester);
    await tester.tap(floatButton);
    await _flush(tester);
    tester.view.physicalSize = const Size(180, 135);
    await _flush(tester);
    expect(floatingStatus, findsOneWidget);
    expect(_camera(tester).zoom, lessThan(previous.zoom));
    expect(_camera(tester).center.latitude,
        closeTo(previous.center.latitude, 0.000001));
    tester.view.physicalSize = const Size(390, 844);
    await expandPip(tester);
    _expectCamera(tester, previous);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'floating single vehicle receives fixes only while the map remains visible',
      (tester, harness) async {
    mockPip(tester);
    await tester.pumpWidget(harness.app(LiveMapScreen(
      config: harness.config,
      vehicleTarget: const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'),
    )));
    await _flush(tester);
    final socket = harness.socket.telemetry.single..connect();
    final controller = _controller(tester);
    await tester.tap(floatButton);
    await _flush(tester);
    controller.didChangeAppLifecycleState(AppLifecycleState.inactive);
    socket.event('telemetry:update', harness.packet('2', latitude: 28.618));
    await _flush(tester);
    expect(socket.disconnected, isFalse);
    expect(controller.state.telemetry.vehicles.single.latitude, 28.618);
    expect(floatingStatus, findsOneWidget);
    controller.didChangeAppLifecycleState(AppLifecycleState.hidden);
    expect(socket.disconnected, isTrue);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Android denying floating mode restores controls and normal background cleanup',
      (tester, harness) async {
    mockPip(tester, allowed: false);
    final socket = await openFleetDrawer(tester, harness);
    await tester.tap(floatButton);
    await _flush(tester);
    expect(floatButton, findsOneWidget);
    expect(floatingStatus, findsNothing);
    expect(
        find.textContaining('picture-in-picture permission'), findsOneWidget);
    _controller(tester).didChangeAppLifecycleState(AppLifecycleState.inactive);
    expect(socket.disconnected, isTrue);
    expect(tester.takeException(), isNull);
  });

  const unavailable =
      'This vehicle is unavailable or no longer assigned to your account.';
  for (final hidden in [false, true]) {
    _testMap(
        'selected drawer waits for fresh access after ${hidden ? "a covered map" : "a socket drop"}',
        (tester, harness) async {
      final socket = await openFleetDrawer(tester, harness);
      final controller = _controller(tester);
      await tester.tap(find.text('Replay'));
      await _flush(tester);
      final drawer = find.byKey(const ValueKey('vehicle-split-drawer'));
      final size = tester.getSize(drawer);
      if (hidden) {
        controller.setScreenVisible(false);
      } else {
        socket.drop();
      }
      await tester.pump();
      expect(controller.state.telemetry.vehicles, isEmpty);
      expect(find.text(unavailable), findsNothing);
      expect(find.text('Vehicle 1'), findsNothing);
      expect(find.text('Replay'), findsOneWidget);
      if (hidden) controller.setScreenVisible(true);
      await tester.pump();
      final resumed = harness.socket.maps.last..connect();
      resumed.event('map:open', fleetEnvelope(scene: 0, interest: 0));
      await _flush(tester);
      expect(find.text(unavailable), findsNothing);
      expect(tester.getSize(drawer), size);
      expect(controller.state.telemetry.vehicles.single.id, '1');
      expect(tester.widget<TabBar>(find.byType(TabBar)).controller!.index, 2);
      expect(tester.takeException(), isNull);
    });
  }

  for (final status in [404, 503]) {
    _testMap('selected lookup returning $status after reconnect',
        (tester, harness) async {
      final socket = await openFleetDrawer(tester, harness);
      late void Function() fail;
      harness.dio.interceptors.insert(0,
          InterceptorsWrapper(onRequest: (request, handler) {
        if (request.uri.path.endsWith('/map/v2/vehicles/1')) {
          fail = () => handler.reject(DioException(
              requestOptions: request,
              type: DioExceptionType.badResponse,
              response: Response(requestOptions: request, statusCode: status)));
        } else {
          handler.next(request);
        }
      }));
      socket.drop();
      socket.connect();
      socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
      _sendFleetScene(socket, harness.clock, count: 1, clusterOnly: true);
      await _flush(tester);
      expect(_controller(tester).state.isTelemetryConnected, isTrue);
      expect(find.text(unavailable), findsNothing);
      expect(find.text('Loading vehicle…'), findsOneWidget);
      fail();
      await _flush(tester);
      expect(find.text('Loading vehicle…'), findsNothing);
      expect(_controller(tester).state.telemetry.vehicles, isEmpty);
      expect(find.byKey(const ValueKey('imei:imei-1')), findsNothing);
      if (status == 404) {
        expect(find.text(unavailable), findsOneWidget);
        expect(find.text('Retry'), findsNothing);
      } else {
        expect(find.text(unavailable), findsNothing);
        expect(
            find.text('Unable to load this vehicle. Retry.'), findsOneWidget);
        harness.dio.interceptors.removeAt(0);
        await tester.tap(find.text('Retry'));
        await _flush(tester);
        expect(harness.socket.maps, hasLength(1));
        expect(
            find.byKey(const ValueKey('map-vehicle-overview')), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }

  _testMap('switching fleet markers keeps the chosen split and zoom',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 2);
    await _flush(tester);
    final map = find.byType(FlutterMap);
    final full = tester.getRect(map);
    final controller = tester.widget<FlutterMap>(map).mapController!;
    Marker marker(int n) =>
        _markers(tester).firstWhere((m) => m.key == ValueKey('imei:imei-$n'));
    // The wire fixture positions these two cars about one metre apart.
    controller.move(marker(1).point, 24);
    await _flush(tester);
    await tester.tap(find.byKey(marker(1).key!));
    await _flush(tester);
    await tester.drag(find.byKey(const ValueKey('vehicle-split-handle')),
        const Offset(0, -75));
    await _flush(tester);
    final height = full.height / 4 + 75;
    _expectVehicleSplit(tester, full, height);
    await tester.tap(find.text('Replay'));
    await _flush(tester);
    await tester.tap(find.byKey(marker(2).key!));
    await _flush(tester);
    _expectVehicleSplit(tester, full, height);
    expect(_camera(tester).zoom, 24);
    _expectCameraOnMarker(tester, marker(2));
    expect(
        find.descendant(
            of: find.byKey(const ValueKey('vehicle-split-drawer')),
            matching: find.text('Vehicle 2')),
        findsOneWidget);
    expect(find.byKey(const ValueKey('map-vehicle-overview')), findsOneWidget);
    expect(harness.socket.maps, hasLength(1));
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'a panned fleet split waits for its own next fix and keeps the user zoom',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 1);
    await _flush(tester);
    final full = tester.getRect(find.byType(FlutterMap));
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    expect(_camera(tester).zoom, closeTo(17, .000001));
    await tester.tap(find.byTooltip('Zoom out'));
    await _flush(tester);
    final chosen = _camera(tester);
    expect(chosen.zoom, closeTo(16, .000001));
    await tester.dragFrom(const Offset(100, 280), const Offset(70, 45));
    await _flush(tester);
    final paused = _camera(tester);
    expect(paused.center, isNot(chosen.center));
    _expectTrackingControls(single: false);
    _expectVehicleSplit(tester, full, full.height / 4);

    // A new scene can repeat the same position and add other vehicles.
    _sendFleetScene(socket, harness.clock, count: 2, revision: 2);
    await _flush(tester);
    _expectCamera(tester, paused);
    final nextTime = harness.clock.add(const Duration(seconds: 10));
    Future<void> move(int sequence, int id, double latitude) async {
      final interest = socket.emits
          .lastWhere((e) => e.$1 == 'map:set-interest')
          .$2['interestRevision'] as int;
      socket.event('map:state', {
        ...fleetEnvelope(interest: interest, scene: 2),
        'sequence': sequence,
        'states': [
          fleetWireVehicle(id, revision: 2, now: nextTime)
            ..['latitude'] = latitude
        ],
        'removeIds': [],
      });
      await _flush(tester);
      final vehicles = _controller(tester).state.telemetry.vehicles;
      expect(vehicles.singleWhere((v) => v.id == '$id').latitude, latitude);
    }

    await move(1, 2, 28.61502);
    _expectCamera(tester, paused);
    await move(2, 1, 28.61501);
    final selected = _markers(tester)
        .firstWhere((m) => m.key == const ValueKey('imei:imei-1'));
    _expectCameraOnMarker(tester, selected);
    expect(_camera(tester).zoom, closeTo(chosen.zoom, .000001));
    _expectTrackingControls(single: false);
    expect(find.text('Details'), findsOneWidget);
    await tester.tapAt(const Offset(95, 190));
    await tester.pump(const Duration(milliseconds: 350));
    await _flush(tester);
    expect(find.text('Details'), findsNothing);
    expect(tester.getRect(find.byType(FlutterMap)), full);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'delayed fleet details respect a manual pan and cannot reopen a closed drawer',
      (tester, harness) async {
    final pending = <(RequestOptions, RequestInterceptorHandler)>[];
    harness.dio.interceptors.insert(0,
        InterceptorsWrapper(onRequest: (request, handler) {
      if (request.uri.path.endsWith('/map/v2/vehicles/1')) {
        pending.add((request, handler));
      } else {
        handler.next(request);
      }
    }));
    void respond(String name) {
      final (request, handler) = pending.removeAt(0);
      handler.resolve(Response(requestOptions: request, statusCode: 200, data: {
        'action': true,
        'data': {
          'row': {
            ...fleetDirectoryRow(1, now: harness.clock),
            'name': name,
            'vehicleNumber': name,
          }
        }
      }));
    }

    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 1);
    await _flush(tester);
    final marker = find.byKey(_markers(tester).single.key!);
    final drawer = find.byKey(const ValueKey('vehicle-split-drawer'));
    Finder title(String name) =>
        find.descendant(of: drawer, matching: find.text(name));
    final full = tester.getRect(find.byType(FlutterMap));
    expect(_camera(tester).zoom, lessThan(17));
    await tester.tap(marker);
    await _flush(tester);
    expect(pending, hasLength(1));
    expect(pending.single.$1.cancelToken!.isCancelled, isFalse);
    expect(title('TEST 1'), findsOneWidget);
    expect(find.text('Details').hitTestable(), findsOneWidget);
    _expectLocationActions(tester);
    _expectVehicleSplit(tester, full, full.height / 4);
    final focused = _camera(tester);
    expect(focused.zoom, closeTo(17, .000001));
    _expectTrackingControls(single: false);
    await tester.dragFrom(const Offset(100, 280), const Offset(70, 45));
    await _flush(tester);
    final paused = _camera(tester);
    expect(paused.center, isNot(focused.center));
    _expectTrackingControls(single: false);
    respond('Enriched vehicle');
    await _flush(tester);
    expect(title('Enriched vehicle'), findsOneWidget);
    _expectTrackingControls(single: false);
    _expectCamera(tester, paused);

    await tester.tap(find.byTooltip('Close drawer'));
    await _flush(tester);
    await tester.tap(marker);
    await _flush(tester);
    expect(title('TEST 1'), findsOneWidget);
    final token = pending.single.$1.cancelToken!;
    expect(token.isCancelled, isFalse);
    await tester.tap(find.byTooltip('Close drawer'));
    await _flush(tester);
    expect(token.isCancelled, isTrue);
    expect(drawer, findsNothing);
    final closed = _camera(tester);
    respond('Stale vehicle');
    await _flush(tester);
    expect(drawer, findsNothing);
    expect(tester.getRect(find.byType(FlutterMap)), full);
    expect(_controller(tester).state.telemetry.vehicles.single.name, 'TEST 1');
    _expectCamera(tester, closed);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'fleet list closes on outside tap without opening the marker underneath',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(config: harness.config)));
    await _flush(tester);
    final socket = harness.socket.maps.single..connect();
    socket.event('map:open', fleetEnvelope(scene: 0, interest: 0));
    _sendFleetScene(socket, harness.clock, count: 3, clusterOnly: true);
    await _flush(tester);
    const markerPosition = Offset(190, 160);
    final camera = _camera(tester);
    await tester.tap(find.byIcon(Icons.keyboard_arrow_up_rounded));
    await _drawerAnimation(tester);
    final field = find.byKey(const ValueKey('fleet-directory-search'));
    expect(field, findsOneWidget);
    await tester.tapAt(markerPosition);
    await _drawerAnimation(tester);
    await _flush(tester);
    expect(field, findsNothing);
    expect(find.text('Details'), findsNothing);
    expect(find.byIcon(Icons.keyboard_arrow_up_rounded), findsOneWidget);
    _expectCamera(tester, camera);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Single map opens current vehicle details directly and updates coordinates',
      (tester, harness) async {
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    harness.socket.telemetry.single.connect();
    await _flush(tester);
    _expectDrawerOpener(tester, single: true);
    await tester.tap(find.byTooltip('Vehicle details'));
    await _drawerAnimation(tester);
    await _flush(tester);
    expect(find.byKey(const ValueKey('fleet-directory-search')), findsNothing);
    expect(find.text('Details'), findsOneWidget);
    final speed = find.text('Speed');
    final distance = find.text('Today’s distance');
    final location = find.byKey(const ValueKey('map-google-location'));
    final share = find.byKey(const ValueKey('map-share-location'));
    final overview = find.byKey(const ValueKey('map-vehicle-overview'));
    _expectLocationActions(tester);
    expect(
        find.descendant(
            of: find.byTooltip('Close drawer'),
            matching: find.byIcon(Icons.close_rounded)),
        findsOneWidget);
    final footer = {
      for (final item in [speed, distance, location, share])
        item: tester.getRect(item),
    };
    for (final item in footer.keys) {
      expect(item.hitTestable(), findsOneWidget);
      expect(find.descendant(of: overview, matching: item), findsNothing);
    }
    final actions = footer[share]!;
    expect(actions.bottom, closeTo(tester.view.physicalSize.height, 5));
    for (final label in [speed, distance]) {
      expect(footer[label]!.center.dy,
          inInclusiveRange(actions.top, actions.bottom));
    }
    await tester.dragUntilVisible(find.text('Last known vehicle position'),
        overview, const Offset(0, -36));
    await tester.pump();
    expect(
        find.text('Last known vehicle position').hitTestable(), findsOneWidget);
    expect(find.byKey(const ValueKey('map-dashcam')), findsNothing);
    await tester.drag(overview, const Offset(0, -100));
    await _flush(tester);
    expect(
        tester.widget<ListView>(overview).controller!.offset, greaterThan(10));
    for (final item in footer.entries) {
      expect(tester.getRect(item.key), item.value);
      expect(item.key.hitTestable(), findsOneWidget);
    }
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    Uri? target;
    const sharing = MethodChannel('dev.fluttercommunity.plus/share');
    String? shared;
    messenger.setMockMethodCallHandler(sharing, (call) async {
      if (call.method == 'share') {
        shared = (call.arguments as Map)['text'] as String;
      }
      return 'test';
    });
    addTearDown(() => messenger.setMockMethodCallHandler(sharing, null));
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'launch') {
        target = Uri.parse((call.arguments as Map)['url'] as String);
      }
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final socket = harness.socket.telemetry.single;
    socket.event(
        'telemetry:update', harness.packet('2', speed: 62, latitude: 28.6205));
    await _flush(tester);
    expect(find.text('62 km/h').hitTestable(), findsOneWidget);
    await tester.tap(location);
    await tester.pump();
    expect(target?.scheme, 'https');
    expect(target?.host, 'www.google.com');
    expect(target?.path, '/maps/search/');
    expect(
        target?.queryParameters, {'api': '1', 'query': '28.620500,77.209000'});
    await tester.tap(share);
    await tester.pump();
    expect(shared, target.toString());
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Live camera floats over an interactive map, resizes and restores on Back',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    var micRequests = 0;
    const permission = MethodChannel('openvts/dashcam');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        permission, (call) async => ++micRequests > 1);
    addTearDown(() => messenger.setMockMethodCallHandler(permission, null));
    harness.service.cameras = true;
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
    final map =
        tester.widget<FlutterMap>(find.byType(FlutterMap)).mapController;
    final camera = find.byKey(const ValueKey('map-dashcam'));
    expect(camera.hitTestable(), findsOneWidget);
    await tester.tap(camera);
    await _flush(tester);
    await tester.tap(find.text('Front camera'));
    await _flush(tester);
    final window = find.byKey(const ValueKey('camera-window'));
    expect(window, findsOneWidget);
    expect(web.loads, 1);
    expect(web.scripts.any((s) => s.contains('answer(')), isTrue);
    web.emit('frames', {'count': 7, 'width': 640, 'height': 360});
    await tester.pump();
    expect(micRequests, 0);
    await tester.tap(find.byKey(const ValueKey('camera-mute')));
    await tester.pump();
    expect(web.scripts.last, 'setVolume(0.8)');
    expect(web.requestMicrophone(), isFalse);
    await tester.tap(find.byKey(const ValueKey('camera-mic')));
    await _flush(tester);
    expect(micRequests, 1);
    expect(web.scripts.any((s) => s.contains('startTalk')), isFalse);
    expect(web.requestMicrophone(), isFalse);
    await tester.tap(find.byKey(const ValueKey('camera-mic')));
    await _flush(tester);
    expect(web.requestMicrophone(withCamera: true), isFalse);
    expect(web.requestMicrophone(), isTrue);
    final token = int.parse(
        RegExp(r'startTalk\((\d+)\)').firstMatch(web.scripts.last)!.group(1)!);
    web.emit('talkOffer', {'token': token, 'sdp': 'v=0\r\n'});
    await _flush(tester);
    expect(web.scripts.last, contains('talkAnswer('));
    web.emit('talkActive', {'token': token});
    await tester.pump();
    expect(find.byKey(const ValueKey('camera-mic')), findsOneWidget);
    expect(find.byKey(const ValueKey('camera-seek')), findsNothing);
    expect(find.text('Video replay'), findsNothing);
    expect(find.byKey(const ValueKey('map-vehicle-overview')).hitTestable(),
        findsOneWidget);
    final before = tester.getRect(window);
    await tester.dragFrom(
        before.topLeft + const Offset(40, 20), const Offset(30, 140));
    await tester.pump();
    expect(tester.getRect(window).top, greaterThan(before.top + 80));
    await tester.drag(
        find.byKey(const ValueKey('camera-resize')), const Offset(55, 36));
    await tester.pump();
    final resized = tester.getRect(window);
    expect(resized.width, greaterThan(before.width));
    await tester.tap(find.byKey(const ValueKey('camera-fullscreen')));
    await tester.pump();
    expect(tester.getRect(window).width, 390);
    await tester.binding.handlePopRoute();
    await _flush(tester);
    expect(tester.getRect(window), resized);
    expect(web.loads, 1);
    tester.view.physicalSize = const Size(720, 360);
    await _flush(tester);
    expect(tester.getRect(window).bottom, lessThanOrEqualTo(360));
    expect(find.byKey(const ValueKey('camera-close')).hitTestable(),
        findsOneWidget);
    tester.view.physicalSize = const Size(390, 844);
    await _flush(tester);
    expect(web.loads, 1);
    expect(tester.widget<FlutterMap>(find.byType(FlutterMap)).mapController,
        same(map));
    await tester.binding.handlePopRoute();
    await _flush(tester);
    expect(window, findsNothing);
    expect(web.scripts, containsAllInOrder(['stopTalk()', 'release()']));
    expect(web.requestMicrophone(), isFalse);
    expect(
        harness.requests
            .where((r) => r.method == 'DELETE')
            .map((r) => r.uri.path),
        containsAll(
            ['/api/video/live/cam-1/talk/talk-1', '/api/video/live/cam-1']));
    expect(find.byKey(const ValueKey('map-vehicle-overview')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  Finder channelView(int number) => find.byWidgetPredicate(
      (w) => w is CameraWindow && w.choice.initial.number == number);
  Finder channelPart(int number, String part) => find.descendant(
      of: channelView(number), matching: find.byKey(ValueKey('camera-$part')));

  Future<void> openChannel(WidgetTester tester, String name,
      {bool replay = false}) async {
    await tester.tap(
        find.byKey(ValueKey(replay ? 'map-dashcam-replay' : 'map-dashcam')));
    await _flush(tester);
    await tester.tap(find.widgetWithText(ListTile, name));
    await _flush(tester);
  }

  Future<void> showVehicleCameras(WidgetTester tester, _Harness harness) async {
    harness.service.cameras = true;
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _flush(tester);
  }

  for (final vehicleId in [2, 7]) {
    _testMap(
        'Retry camera details keeps the marker and checks vehicle id $vehicleId',
        (tester, harness) async {
      harness.useRealVehicleService = true;
      var calls = 0;
      harness.dio.interceptors.insert(0, InterceptorsWrapper(onRequest: (r, h) {
        if (!r.path.endsWith('/details')) return h.next(r);
        if (++calls == 1) {
          return h.reject(DioException(
              requestOptions: r, type: DioExceptionType.receiveTimeout));
        }
        h.resolve(Response(requestOptions: r, statusCode: 200, data: {
          'action': true,
          'data': {
            'id': vehicleId,
            'imei': 'imei-2',
            'vehicleMeta': {
              'videoDashcam': {
                'useVehicleImei': false,
                'terminalImei': '013800138000',
                'channels': [
                  {'channel': 1, 'name': 'Front camera'}
                ]
              }
            }
          }
        }));
      }));
      await showVehicleCameras(tester, harness);
      final marker = _markers(tester).single;
      final retry = find.byKey(const ValueKey('map-retry-details'));
      await tester.tap(retry);
      await _flush(tester);
      expect(calls, 2);
      expect(_markers(tester).single.key, marker.key);
      expect(retry, findsNothing);
      expect(find.byKey(const ValueKey('map-dashcam')),
          vehicleId == 2 ? findsOneWidget : findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  _testMap(
      'Camera PiP opens the chosen row, renews while visible and preserves its viewer on expand',
      (tester, harness) async {
    mockPip(tester, video: true);
    final web = CameraWebViewFixture();
    await showVehicleCameras(tester, harness);
    await tester.tap(find.byKey(const ValueKey('map-dashcam')));
    await _flush(tester);
    final row = find.widgetWithText(ListTile, 'Rear camera');
    final action = find.byKey(const ValueKey('camera-pip-2'));
    expect(find.descendant(of: row, matching: action), findsOneWidget);
    expect(
        tester.getCenter(action).dx,
        lessThan(tester
            .getCenter(find.descendant(
                of: row, matching: find.byIcon(Icons.add_rounded)))
            .dx));
    expect(web.loads, 0);
    await tester.tap(action);
    await _flush(tester);
    await _flush(tester);
    expect(web.loads, 1);
    expect(
        harness.requests
            .singleWhere((r) => r.uri.path.endsWith('/video/live'))
            .data['channel'],
        2);
    final viewer = tester.state(channelView(2));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    try {
      tester.view.physicalSize = const Size(176, 99);
      web.emit('frames', {'count': 1});
      await _flush(tester);
      expect(tester.getSize(channelPart(2, 'window')), const Size(176, 99));
      expect(
          tester.widget<CameraWindow>(channelView(2)).pictureInPicture, isTrue);
      expect(find.byType(FlutterMap), findsNothing);
      expect(find.byType(ListTile), findsNothing);
      expect(channelPart(2, 'mic'), findsNothing);
      expect(channelPart(2, 'resize'), findsNothing);
      expect(channelPart(2, 'close'), findsNothing);
      for (var i = 0; i < 3; i++) {
        await tester.pump(const Duration(seconds: 10));
        web.emit('frames', {'count': i + 2});
        await tester.pump();
      }
      expect(harness.requests.where((r) => r.uri.path.endsWith('/renew')),
          hasLength(1));
      expect(harness.requests.where((r) => r.method == 'DELETE'), isEmpty);
    } finally {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }
    tester.view.physicalSize = const Size(390, 844);
    await expandPip(tester);
    expect(tester.state(channelView(2)), same(viewer));
    expect(channelPart(2, 'pip').hitTestable(), findsOneWidget);
    expect(find.byType(FlutterMap), findsOneWidget);
    expect(channelView(1), findsNothing);
    expect(web.loads, 1);
    await tester.tap(channelPart(2, 'close'));
    await _flush(tester);
    expect(harness.requests.last.method, 'DELETE');
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Camera PiP stops intercom, suspends siblings and restores their positions on expand',
      (tester, harness) async {
    mockPip(tester, video: true);
    final web = CameraWebViewFixture();
    await showVehicleCameras(tester, harness);
    await openChannel(tester, 'Front camera');
    web.emit('frames', {'count': 1});
    await tester.pump();
    await openChannel(tester, 'Rear camera');
    web.emit('frames', {'count': 1});
    await tester.pump();
    await tester.dragFrom(
        tester.getTopLeft(channelPart(2, 'window')) + const Offset(14, 22),
        const Offset(50, 27));
    await _flush(tester);
    final before = tester.getRect(channelPart(2, 'window'));
    final front = tester.getRect(channelPart(1, 'window'));
    const permission = MethodChannel('openvts/dashcam');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(permission, (call) async => true);
    addTearDown(() => messenger.setMockMethodCallHandler(permission, null));
    await tester.tap(channelPart(2, 'mic'));
    await _flush(tester);
    expect(web.scriptsByView[1].last, contains('startTalk('));
    await tester.tap(channelPart(2, 'pip'));
    await _flush(tester);
    expect(web.scriptsByView[1], contains('stopTalk()'));
    expect(web.scriptsByView[0], contains('release()'));
    expect(web.scriptsByView[1], isNot(contains('release()')));
    expect(channelView(1), findsNothing);
    expect(channelView(2), findsOneWidget);
    expect(web.loads, 2);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    try {
      await expandPip(tester);
      expect(web.loads, 2);
    } finally {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }
    await _flush(tester);
    expect(web.loads, 3);
    expect(tester.getRect(channelPart(2, 'window')), before);
    expect(tester.getRect(channelPart(1, 'window')), front);
    expect(web.scripts.where((s) => s.contains('startTalk(')), hasLength(1));
    expect(
        harness.requests
            .where((r) => r.uri.path.endsWith('/video/live'))
            .map((r) => r.data['channel']),
        [1, 2, 1]);
    await tester.tap(channelPart(2, 'close'));
    await _flush(tester);
    await tester.tap(channelPart(1, 'close'));
    await _flush(tester);
    expect(tester.takeException(), isNull);
  });

  _testMap('Single camera PiP denial restores the map without replacing video',
      (tester, harness) async {
    mockPip(tester, video: true, allowed: false);
    final web = CameraWebViewFixture();
    harness.service.channels = [const VehicleCamera(1, 'Front camera')];
    await showVehicleCameras(tester, harness);
    await tester.tap(find.byKey(const ValueKey('map-dashcam')));
    await _flush(tester);
    web.emit('frames', {'count': 1});
    await tester.pump();
    final original = tester.getRect(channelPart(1, 'window'));
    await tester.tap(channelPart(1, 'pip'));
    await _flush(tester);
    await _flush(tester);
    expect(find.byType(FlutterMap), findsOneWidget);
    expect(channelPart(1, 'close'), findsOneWidget);
    expect(tester.getRect(channelPart(1, 'window')), original);
    expect(find.textContaining('Cannot open floating video'), findsOneWidget);
    expect(web.loads, 1);
    expect(web.scripts, isNot(contains('release()')));
    await tester.tap(channelPart(1, 'close'));
    await _flush(tester);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Replay PiP starts the selected archive and releases it on dismissal',
      (tester, harness) async {
    mockPip(tester, video: true);
    final web = CameraWebViewFixture();
    harness.service.cameras = true;
    harness.service.replayRows = _pathPoints(
        DateUtils.dateOnly(DateTime.now()).subtract(const Duration(hours: 4)));
    await openReplayTab(tester, harness);
    await tester.tap(find.text('Yesterday').hitTestable());
    await _flush(tester);
    await _flush(tester);
    await tester.tap(find.byKey(const ValueKey('map-dashcam-replay')));
    await _flush(tester);
    await tester.tap(find.byKey(const ValueKey('camera-pip-1')));
    await _flush(tester);
    await _flush(tester);
    tester.view.physicalSize = const Size(160, 90);
    web.emit('frames', {'count': 3});
    await _flush(tester);
    expect(find.byType(FlutterMap), findsNothing);
    expect(channelPart(1, 'seek'), findsNothing);
    expect(web.scripts, isNot(contains('pauseVideo()')));
    expect(harness.requests.where((r) => r.uri.path.endsWith('/video/replay')),
        hasLength(1));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    try {
      await _flush(tester);
      expect(web.scripts, contains('release()'));
      expect(harness.requests.where((r) => r.method == 'DELETE'), hasLength(1));
    } finally {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }
    tester.view.physicalSize = const Size(390, 844);
    await expandPip(tester);
    expect(web.loads, 1);
    expect(channelPart(1, 'seek'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Independent live channels retain viewers and controls across focus and Back',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    await showVehicleCameras(tester, harness);
    await openChannel(tester, 'Front camera');
    final first = tester.state(channelView(1));
    web.emitFrom(0, 'frames', {'count': 1});
    await tester.pump();
    await tester.tap(channelPart(1, 'mute'));
    await tester.pump();
    const permission = MethodChannel('openvts/dashcam');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(permission, (call) async => true);
    addTearDown(() => messenger.setMockMethodCallHandler(permission, null));
    await tester.tap(channelPart(1, 'mic'));
    await _flush(tester);
    expect(web.scriptsByView.first.last, contains('startTalk('));
    await tester.tap(channelPart(1, 'channels'));
    await _flush(tester);
    await tester.tap(find.text('Rear camera'));
    await _flush(tester);
    web.emitFrom(1, 'frames', {'count': 1});
    await tester.pump();
    expect(web.loads, 2);
    expect(web.scriptsByView.first, contains('stopTalk()'));
    expect(tester.state(channelView(1)), same(first));
    expect(
        harness.requests
            .where((r) => r.uri.path.endsWith('/video/live'))
            .map((r) => r.data['channel']),
        [1, 2]);
    expect(harness.requests.where((r) => r.method == 'DELETE'), isEmpty);
    expect(tester.widget<Slider>(channelPart(1, 'volume')).value, .8);
    expect(tester.widget<Slider>(channelPart(2, 'volume')).value, 0);
    final front = channelPart(1, 'window');
    final rear = channelPart(2, 'window');
    final before = tester.getRect(front);
    final rearBefore = tester.getRect(rear);
    expect(before.overlaps(rearBefore), isFalse);
    tester.view.physicalSize = const Size(720, 360);
    await _flush(tester);
    expect(tester.getRect(front).right, lessThan(tester.getRect(rear).left));
    tester.view.physicalSize = const Size(390, 844);
    await _flush(tester);
    await tester.dragFrom(
        before.topLeft + const Offset(20, 24), const Offset(55, 80));
    await tester.pump();
    expect(tester.getRect(front).top, greaterThan(before.top + 40));
    await tester.drag(channelPart(1, 'resize'), const Offset(35, 30));
    await tester.pump();
    final moved = tester.getRect(front);
    expect(moved.width, greaterThan(before.width));
    expect(tester.getRect(rear), rearBefore);
    expect(channelPart(1, 'resize').hitTestable(), findsOneWidget);
    await tester.tap(channelPart(1, 'fullscreen'));
    await _flush(tester);
    expect(channelPart(2, 'close').hitTestable(), findsNothing);
    await tester.binding.handlePopRoute();
    await _flush(tester);
    expect(tester.getRect(front), moved);
    expect(tester.getRect(rear), rearBefore);
    await openChannel(tester, 'Rear camera');
    expect(web.loads, 2);
    expect(tester.state(channelView(1)), same(first));
    expect(find.byType(CameraWindow), findsNWidgets(2));
    await tester.binding.handlePopRoute();
    await _flush(tester);
    expect(channelView(2), findsNothing);
    expect(tester.getRect(front), moved);
    expect(web.scriptsByView[0], isNot(contains('release()')));
    expect(web.scriptsByView[1], contains('release()'));
    expect(
        harness.requests
            .where((r) => r.method == 'DELETE')
            .map((r) => r.uri.path),
        ['/api/video/live/cam-2']);
    await tester.tap(channelPart(1, 'close'));
    await _flush(tester);
    expect(find.byType(CameraWindow), findsNothing);
    expect(harness.requests.last.uri.path, endsWith('/live/cam-1'));
    expect(find.byKey(const ValueKey('map-vehicle-overview')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Four live windows tile without overlap and release only the selected channel',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    harness.service.channels = [
      ...harness.service.channels,
      const VehicleCamera(4, 'Left camera'),
      const VehicleCamera(7, 'Right camera'),
    ];
    await showVehicleCameras(tester, harness);
    for (final channel in harness.service.channels) {
      await openChannel(tester, channel.name);
      web.emit('frames', {'count': 10});
      await tester.pump();
    }
    expect(web.loads, 4);
    final rects = <Rect>[];
    for (final channel in harness.service.channels) {
      final rect = tester.getRect(channelPart(channel.number, 'window'));
      expect(rects.any(rect.overlaps), isFalse);
      expect(tester.getSize(channelPart(channel.number, 'volume')).width,
          greaterThan(140));
      expect(
          channelPart(channel.number, 'resize').hitTestable(), findsOneWidget);
      expect(
          channelPart(channel.number, 'close').hitTestable(), findsOneWidget);
      rects.add(rect);
    }
    await tester.tap(channelPart(2, 'close'));
    await _flush(tester);
    expect(find.byType(CameraWindow), findsNWidgets(3));
    expect(harness.requests.last.uri.path, endsWith('/live/cam-2'));
    expect(tester.getRect(channelPart(7, 'window')), rects.last);
    await openChannel(tester, 'Rear camera');
    expect(tester.getRect(channelPart(2, 'window')), rects[1]);
    expect(web.loads, 5);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await _flush(tester);
    expect(harness.requests.where((r) => r.method == 'DELETE'), hasLength(5));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await _flush(tester);
    expect(web.loads, 5);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Replay shares GPS commands across channels and survives closing the first viewer',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    harness.service.cameras = true;
    final clock =
        DateUtils.dateOnly(DateTime.now()).subtract(const Duration(hours: 4));
    harness.service.replayRows = _pathPoints(clock);
    await openReplayTab(tester, harness);
    await tester.tap(find.text('Yesterday').hitTestable());
    await _flush(tester);
    await _flush(tester);
    await openChannel(tester, 'Front camera', replay: true);
    web.emitFrom(0, 'frames', {'count': 1});
    await _flush(tester);
    await openChannel(tester, 'Rear camera', replay: true);
    web.emitFrom(1, 'frames', {'count': 1});
    await _flush(tester);
    final opens =
        harness.requests.where((r) => r.uri.path.endsWith('/video/replay'));
    expect(opens.map((r) => r.data['channel']), [1, 2]);
    expect(opens.last.data['cursorISO'], opens.first.data['cursorISO']);
    expect(web.scripts.where((s) => s == 'pauseVideo()'), hasLength(2));
    await tester.tap(find.byTooltip('Play'));
    await tester.pump(const Duration(seconds: 3));
    await _flush(tester);
    final resumes = harness.requests.where(
        (r) => r.uri.path.endsWith('/control') && r.data['action'] == 'resume');
    expect(resumes, hasLength(2));
    expect(resumes.first.data['cursorISO'], resumes.last.data['cursorISO']);
    web.emitFrom(0, 'frames', {'count': 2});
    web.emitFrom(1, 'frames', {'count': 2});
    await _flush(tester);
    // Only one WebView reported another frame. The other view is still
    // rendering, so both windows should have advanced to the same instant.
    web.emitFrom(0, 'frames', {'count': 3});
    await tester.pump();
    expect(tester.widget<Slider>(channelPart(1, 'seek')).value,
        tester.widget<Slider>(channelPart(2, 'seek')).value);
    await tester.tap(find.descendant(
        of: channelView(2), matching: find.byIcon(Icons.pause_rounded)));
    await _flush(tester);
    expect(web.scripts.where((s) => s == 'pauseVideo()'), hasLength(4));
    await tester.tap(find.descendant(
        of: channelView(2), matching: find.byTooltip('Playback speed')));
    await _flush(tester);
    await tester.tap(find.text('4×'));
    await tester.pump(const Duration(seconds: 3));
    await _flush(tester);
    final rates = harness.requests.where((r) => r.uri.path.endsWith('/seek'));
    expect(rates.map((r) => r.data['speed']), [4, 4]);
    web.emitFrom(0, 'frames', {'count': 3});
    web.emitFrom(1, 'frames', {'count': 3});
    await _flush(tester);
    await tester.tap(find.byTooltip('Skip end'));
    await _flush(tester);
    await tester.pump(const Duration(seconds: 3));
    await _flush(tester);
    final seeks =
        harness.requests.where((r) => r.uri.path.endsWith('/seek')).skip(2);
    expect(
        seeks.map((r) => r.uri.path),
        unorderedEquals(
            ['/api/video/replay/cam-1/seek', '/api/video/replay/cam-2/seek']));
    expect(seeks.last.data['cursorISO'], seeks.first.data['cursorISO']);
    expect(seeks.map((r) => r.data['speed']), [4, 4]);
    web.emitFrom(0, 'frames', {'count': 4});
    web.emitFrom(1, 'frames', {'count': 4});
    await _flush(tester);
    await tester.tap(channelPart(1, 'close'));
    await _flush(tester);
    expect(channelView(1), findsNothing);
    expect(channelView(2), findsOneWidget);
    await tester.tap(find.byTooltip('Skip start'));
    await tester.pump(const Duration(seconds: 3));
    await _flush(tester);
    expect(seeks.last.uri.path, endsWith('/replay/cam-2/seek'));
    expect(seeks.last.data['cursorISO'], opens.first.data['cursorISO']);
    await tester.tap(find.byTooltip('Clear replay'));
    await _flush(tester);
    expect(find.byType(CameraWindow), findsNothing);
    expect(web.loads, 2);
    expect(
        harness.requests
            .where((r) => r.method == 'DELETE')
            .map((r) => r.uri.path),
        ['/api/video/replay/cam-1', '/api/video/replay/cam-2']);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Replay hides video until a successful fetch, including empty and failed requests',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    tester.view.physicalSize = const Size(320, 680);
    harness.textScale = 1.8;
    harness.service.cameras = true;
    await openReplayTab(tester, harness);
    final video = find.byKey(const ValueKey('map-dashcam-replay'));
    final today = find.text('Today').hitTestable();
    expect(video, findsNothing);
    final pending = Completer<SuperadminVehicleReplay>();
    harness.service.pendingReplay = pending;
    await tester.tap(today);
    await _flush(tester);
    expect(harness.service.replayRequests, hasLength(1));
    expect(video, findsNothing);
    pending.completeError(StateError('Replay failed'));
    await _flush(tester);
    expect(find.textContaining('Unable to load history'), findsOneWidget);
    expect(video, findsNothing);
    harness.service.pendingReplay = null;
    harness.service.replayRows = [];
    await tester.tap(today);
    await _flush(tester);
    expect(find.textContaining('No data available'), findsOneWidget);
    expect(video, findsNothing);
    harness.service.replayRows = null;
    await tester.tap(today);
    await _flush(tester);
    await _flush(tester);
    expect(video.hitTestable(), findsOneWidget);
    expect(web.loads, 0);
    await tester.tap(find.byTooltip('Clear replay'));
    await _flush(tester);
    expect(video, findsNothing);
    expect(tester.takeException(), isNull);
  });

  _testMap('Map replay passes the selected day, GPS point and channel to video',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    harness.service.cameras = true;
    final today = DateUtils.dateOnly(DateTime.now());
    final clock = today.subtract(const Duration(hours: 4));
    harness.service.replayRows = _pathPoints(clock);
    await openReplayTab(tester, harness);
    await tester.tap(find.text('Yesterday').hitTestable());
    await _flush(tester);
    await _flush(tester);
    await tester.tap(find.byTooltip('Skip end'));
    await _flush(tester);
    await tester.tap(find.byKey(const ValueKey('map-dashcam-replay')));
    await _flush(tester);
    await tester.tap(find.text('Rear camera'));
    await _flush(tester);
    final window = tester.widget<CameraWindow>(find.byType(CameraWindow));
    expect(window.choice.initial.number, 2);
    expect(
        window.initialReplay!.from, harness.service.replayRequests.single.from);
    expect(window.initialReplay!.to, harness.service.replayRequests.single.to);
    expect(window.initialReplay!.cursor,
        clock.subtract(const Duration(minutes: 10)));
    expect(window.autoplay, isFalse);
    final open = harness.requests
        .singleWhere((r) => r.uri.path.endsWith('/video/replay'));
    expect(open.data['cursorISO'], window.initialReplay!.cursorISO);
    expect(open.data['channel'], 2);
    web.emit('frames', {'count': 1, 'width': 640, 'height': 360});
    await _flush(tester);
    expect(web.scripts, contains('pauseVideo()'));
    await tester.tap(find.byTooltip('Skip start'));
    await _flush(tester);
    await tester.pump(const Duration(seconds: 3));
    await _flush(tester);
    expect(
        harness.requests.last.uri.path, endsWith('/video/replay/cam-1/seek'));
    expect(harness.requests.last.data['cursorISO'],
        clock.subtract(const Duration(minutes: 20)).toUtc().toIso8601String());
    expect(web.scripts.last, startsWith('playWindow(1,true,'));
    // The decoder can report a late repaint of the previous paused image.
    web.emit('frames', {'count': 2, 'revision': 0});
    await _flush(tester);
    expect(find.text('Loading recording…'), findsOneWidget);
    expect(harness.requests.last.uri.path, endsWith('/seek'));
    web.emit('frames', {'count': 7});
    await _flush(tester);
    expect(find.text('Loading recording…'), findsNothing);
    expect(harness.requests.last.uri.path, endsWith('/control'));
    expect(harness.requests.last.data['action'], 'pause');
    expect(web.loads, 1);
    expect(find.byKey(const ValueKey('camera-seek')), findsOneWidget);
    expect(find.byKey(const ValueKey('camera-mic')), findsNothing);
    await tester.tap(find.byTooltip('Clear replay'));
    await _flush(tester);
    expect(find.byType(CameraWindow), findsNothing);
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Replay retry preserves the selected GPS point, quality and pause after media timeouts',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    harness.service.cameras = true;
    harness.service.replayRows = _pathPoints(
        DateUtils.dateOnly(DateTime.now()).subtract(const Duration(hours: 4)));
    const timeout = (503, 'Replay device acknowledged no media');
    harness.replayErrors.addAll([timeout, timeout]);
    await openReplayTab(tester, harness);
    await tester.tap(find.text('Yesterday').hitTestable());
    await _flush(tester);
    await _flush(tester);
    await openChannel(tester, 'Front camera', replay: true);
    final opens =
        harness.requests.where((r) => r.uri.path.endsWith('/video/replay'));
    expect(opens.map((r) => r.data['quality']), ['optimized', 'hd']);
    expect(find.textContaining('No video from the dashcam'), findsOneWidget);
    expect(find.textContaining('No recording for this time'), findsNothing);
    await tester.tap(channelPart(1, 'mute'));
    await tester.tap(find.text('Retry'));
    await _flush(tester);
    expect(opens.last.data['quality'], 'optimized');
    expect(opens.last.data['cursorISO'], opens.first.data['cursorISO']);
    expect(web.scripts.last, startsWith('setVolume(0.8,true);'));
    web.emit('frames', {'count': 4});
    await _flush(tester);
    expect(harness.requests.last.data['action'], 'pause');
    await tester.tap(channelPart(1, 'close'));
    await _flush(tester);
    expect(harness.requests.last.method, 'DELETE');
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Offline replay keeps Retry visible when scrubbing the camera slider',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    harness.service.cameras = true;
    harness.service.replayRows = _pathPoints(
        DateUtils.dateOnly(DateTime.now()).subtract(const Duration(hours: 4)));
    harness.replayErrors.add((409, 'Terminal is offline'));
    await openReplayTab(tester, harness);
    await tester.tap(find.text('Yesterday').hitTestable());
    await _flush(tester);
    await _flush(tester);
    await openChannel(tester, 'Front camera', replay: true);
    final offline = find.textContaining('Dashcam offline');
    expect(offline, findsOneWidget);
    final slider = channelPart(1, 'seek');
    final previous = tester.widget<Slider>(slider).value;
    await tester.tap(slider);
    await _flush(tester);
    await tester.pump(const Duration(seconds: 1));
    final selected = tester.widget<Slider>(slider).value;
    expect(selected, isNot(previous));
    expect(find.text('Loading recording…'), findsNothing);
    expect(offline, findsOneWidget);
    expect(web.loads, 1);
    await tester.tap(find.text('Retry').hitTestable());
    await _flush(tester);
    final window = tester.widget<CameraWindow>(find.byType(CameraWindow));
    final open =
        harness.requests.lastWhere((r) => r.uri.path.endsWith('/video/replay'));
    expect(open.data['cursorISO'],
        window.initialReplay!.at(selected.round()).cursorISO);
    expect(web.loads, 2);
    // A tap on map Play during the pending preview should resume audio too.
    await tester.tap(channelPart(1, 'mute'));
    await tester.tap(find.byTooltip('Play'));
    await _flush(tester);
    expect(web.scripts.last, 'setVolume(0.8,false)');
    web.emit('frames', {'count': 3});
    await _flush(tester);
    expect(offline, findsNothing);
    expect(find.byIcon(Icons.pause_rounded), findsWidgets);
    expect(web.scripts, isNot(contains('pauseVideo()')));
    await tester.tap(channelPart(1, 'close'));
    await _flush(tester);
    expect(tester.takeException(), isNull);
  });

  _testMap('Live startup with no frames closes each viewer and stops retrying',
      (tester, harness) async {
    final web = CameraWebViewFixture();
    await showVehicleCameras(tester, harness);
    await openChannel(tester, 'Front camera');
    await tester.pump(const Duration(seconds: 12));
    await _flush(tester);
    expect(find.text('Reconnecting…'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await _flush(tester);
    expect(web.loads, 2);
    await tester.pump(const Duration(seconds: 12));
    await _flush(tester);
    expect(find.textContaining('No video from the dashcam'), findsOneWidget);
    expect(harness.requests.where((r) => r.method == 'DELETE'), hasLength(2));
    await tester.pump(const Duration(seconds: 20));
    expect(web.loads, 2);
    await tester.tap(find.text('Retry'));
    await _flush(tester);
    web.emit('frames', {'count': 3});
    await _flush(tester);
    expect(find.textContaining('No video from the dashcam'), findsNothing);
    await tester.tap(channelPart(1, 'close'));
    await _flush(tester);
    expect(harness.requests.where((r) => r.method == 'DELETE'), hasLength(3));
    expect(tester.takeException(), isNull);
  });

  _testMap(
      'Live video stays with Navigate and Share as the vehicle details scroll',
      (tester, harness) async {
    harness.service.cameras = true;
    await tester.pumpWidget(harness.app(LiveMapScreen(
        config: harness.config,
        vehicleTarget:
            const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
    await _flush(tester);
    await tester.tap(find.byKey(_markers(tester).single.key!));
    await _drawerAnimation(tester);
    await _flush(tester);
    final camera = find.byKey(const ValueKey('map-dashcam'));
    final overview = find.byKey(const ValueKey('map-vehicle-overview'));
    final navigate = find.byKey(const ValueKey('map-google-location'));
    final share = find.byKey(const ValueKey('map-share-location'));
    _expectLocationActions(tester);
    expect(find.descendant(of: overview, matching: camera), findsNothing);
    final rect = tester.getRect(camera);
    expect(rect.size, const Size.square(48));
    expect(rect.center.dy, tester.getCenter(navigate).dy);
    expect(rect.center.dy, tester.getCenter(share).dy);
    expect(rect.right, tester.getRect(navigate).left);
    await tester.drag(overview, const Offset(0, -100));
    await _flush(tester);
    expect(tester.getRect(camera), rect);
    expect(camera.hitTestable(), findsOneWidget);
    await tester.tap(camera);
    await _drawerAnimation(tester);
    expect(find.text('Front camera'), findsOneWidget);
    expect(find.text('Rear camera'), findsOneWidget);
    expect(harness.requests.any((r) => r.uri.path.contains('/video/live')),
        isFalse);
    await tester.binding.handlePopRoute();
    await _drawerAnimation(tester);
    await tester.tap(find.text('Replay'));
    await _drawerAnimation(tester);
    await _flush(tester);
    final replay = find.byKey(const ValueKey('map-dashcam-replay'));
    expect(replay, findsNothing);
    expect(find.text('Today'), findsOneWidget);
    await tester.tap(find.text('Today').hitTestable());
    await _flush(tester);
    await _flush(tester);
    expect(replay.hitTestable(), findsOneWidget);
    await tester.tap(replay);
    await _drawerAnimation(tester);
    expect(find.text('Front camera'), findsOneWidget);
    expect(find.text('Rear camera'), findsOneWidget);
    expect(
        harness.requests.any((r) => r.uri.path.contains('/video/')), isFalse);
    expect(tester.takeException(), isNull);
  });

  for (final size in [
    const Size(320, 568),
    const Size(720, 360),
    const Size(768, 1024)
  ]) {
    _testMap('vehicle sheet and open keyboard on $size',
        (tester, harness) async {
      tester.view.physicalSize = size;
      addTearDown(tester.view.resetViewInsets);
      harness.textScale = size.height > 400 ? 2 : 1;
      await tester.pumpWidget(harness.app(LiveMapScreen(
          config: harness.config,
          vehicleTarget:
              const LiveMapVehicleTarget(vehicleId: '2', imei: 'imei-2'))));
      await _flush(tester);
      harness.socket.telemetry.single.connect();
      await _flush(tester);
      await tester.tap(find.byTooltip('Vehicle details'));
      await _drawerAnimation(tester);
      tester.view.viewInsets = FakeViewPadding(bottom: size.height * .55);
      await _flush(tester);
      expect(tester.takeException(), isNull);
      expect(
          find.byKey(const ValueKey('fleet-directory-search')), findsNothing);
      tester.view.resetViewInsets();
      await _drawerAnimation(tester);
      await _flush(tester);
      expect(find.text('Details'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

Material _expectDrawerOpener(WidgetTester tester, {required bool single}) {
  final opener = find.byWidgetPredicate(
      (widget) => widget.runtimeType.toString() == '_BottomDrawerButton');
  final circle = find.descendant(
      of: opener,
      matching: find.byWidgetPredicate(
          (widget) => widget is Material && widget.shape is CircleBorder));
  final background = tester.widget<Material>(circle);
  expect(background.color, Colors.black);
  expect(background.elevation, 1.5);
  expect(tester.getSize(circle), const Size.square(44));
  final icon = find.descendant(
      of: opener,
      matching: find.byIcon(single
          ? Icons.directions_car_outlined
          : Icons.keyboard_arrow_up_rounded));
  expect(
      tester.widget<Icon>(icon).color ??
          IconTheme.of(tester.element(icon)).color,
      Colors.white);
  final target = find.byTooltip(single ? 'Vehicle details' : 'Vehicles');
  expect(target.hitTestable(), findsOneWidget);
  expect(tester.getSize(target), const Size.square(48));
  expect(tester.getCenter(icon), tester.getCenter(circle));
  return background;
}

void _expectLocationActions(WidgetTester tester) {
  for (final (key, label) in const [
    ('map-google-location', 'Navigate'),
    ('map-share-location', 'Share'),
  ]) {
    final button = find.byKey(ValueKey(key));
    expect(button.hitTestable(), findsOneWidget);
    expect(tester.getSize(button), const Size.square(48));
    expect(tester.widget<IconButton>(button).tooltip, label);
    expect(find.descendant(of: button, matching: find.byType(Icon)),
        findsOneWidget);
    expect(find.text(label), findsNothing);
  }
}

void _expectVehicleSplit(WidgetTester tester, Rect full, double drawerHeight) {
  final map = tester.getRect(find.byType(FlutterMap));
  final viewport =
      tester.getRect(find.byKey(const ValueKey('vehicle-split-map')));
  final drawer =
      tester.getRect(find.byKey(const ValueKey('vehicle-split-drawer')));
  expect(map, viewport);
  expect(map.topLeft, full.topLeft);
  expect(map.bottomRight.dx, full.right);
  expect(drawer.bottomRight, full.bottomRight);
  expect(drawer.left, full.left);
  expect(drawer.height, closeTo(drawerHeight, .5));
  expect(map.bottom, closeTo(drawer.top, .01));
  expect(map.overlaps(drawer), isFalse);
  expect(_camera(tester).nonRotatedSize.y, closeTo(map.height, .5));
}

void _expectTrackingControls({required bool single}) {
  final recenter = find.byKey(const ValueKey('vehicle-recenter'));
  expect(recenter, single ? findsOneWidget : findsNothing);
  if (single) expect(recenter.hitTestable(), findsOneWidget);
  expect(find.byKey(const ValueKey('vehicle-follow')), findsNothing);
  expect(find.byKey(const ValueKey('single-vehicle-follow-control')),
      findsNothing);
  expect(find.byTooltip('Pause following vehicle'), findsNothing);
  expect(find.byTooltip('Follow vehicle'), findsNothing);
}

Future<void> _expectTrackingAfterNextFix(
    WidgetTester tester, _Harness harness, MapCamera restored) async {
  _expectCamera(tester, restored);
  final socket = harness.socket.telemetry.single..connect();
  socket.event('telemetry:update', harness.packet('2', latitude: 28.6143));
  await _flush(tester);
  expect(_controller(tester).state.telemetry.vehicles.single.latitude, 28.6143);
  _expectCameraOnMarker(tester, _markers(tester).single);
  expect(_camera(tester).zoom, closeTo(restored.zoom, .000001));
  expect(_camera(tester).rotation, closeTo(restored.rotation, .000001));
}

void _expectCameraOnMarker(WidgetTester tester, Marker marker) {
  final camera = _camera(tester);
  final delta = camera.project(marker.point) - camera.project(camera.center);
  expect(delta.x, closeTo(0, 1));
  expect(delta.y, closeTo(0, 1));
}

void _expectListFocus(WidgetTester tester, LatLng point) {
  final field = find.byKey(const ValueKey('fleet-directory-search'));
  final surface = find
      .ancestor(of: field, matching: find.byType(SizeChangedLayoutNotifier))
      .first;
  final top = tester.getTopLeft(surface).dy;
  final camera = _camera(tester);
  final delta = camera.project(point) - camera.project(camera.center);
  final y = camera.nonRotatedSize.y / 2 + delta.y;
  expect(delta.x, closeTo(0, 1));
  expect(y, greaterThan(48));
  expect(y, lessThan(top - 18));
  expect(y, closeTo((top + 65) / 2, 35));
}

void _testMap(
    String description, Future<void> Function(WidgetTester, _Harness) body,
    {LiveMapRoleConfig? config,
    bool showGeofence = false,
    TestVariant<Object?> variant = const DefaultTestVariant()}) {
  testWidgets(description, (tester) async {
    await HttpOverrides.runZoned(() async {
      dotenv.testLoad(fileInput: 'USE_MOCK_DATA=false');
      final roleConfig = config ?? LiveMapRoleConfig.admin();
      SharedPreferences.setMockInitialValues({
        roleConfig.visualSettingsStorageKey: jsonEncode({
          'cluster': false,
          'vehicleLabel': true,
          'ripple': false,
          'geofence': showGeofence,
          'poi': false,
          'route': false,
        }),
      });
      final cache = LocalCache(await SharedPreferences.getInstance());
      final harness = _Harness(roleConfig, cache);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      try {
        await body(tester, harness);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        harness.dio.close(force: true);
      }
    }, createHttpClient: (_) => _TileHttpClient());
  }, variant: variant);
}

Future<void> _flush(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump();
}

Future<void> _drawerAnimation(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

MapCamera _camera(WidgetTester tester) =>
    tester.widget<FlutterMap>(find.byType(FlutterMap)).mapController!.camera;

Future<void> _manuallyPositionMap(WidgetTester tester) async {
  tester
      .widget<FlutterMap>(find.byType(FlutterMap))
      .mapController!
      .move(const LatLng(28.6141, 77.209), 17);
  await tester.pump();
  await tester.drag(find.byType(FlutterMap), const Offset(90, 60));
  await tester.pump(const Duration(milliseconds: 300));
}

void _expectCamera(WidgetTester tester, MapCamera camera) {
  final current = _camera(tester);
  expect(current.zoom, closeTo(camera.zoom, 0.000001));
  expect(current.center.latitude, closeTo(camera.center.latitude, 0.000001));
  expect(current.center.longitude, closeTo(camera.center.longitude, 0.000001));
  expect(current.rotation, closeTo(camera.rotation, 0.000001));
}

Map<String, dynamic> _row(String id, DateTime clock,
        {bool location = true, double latitude = 28.6141}) =>
    {
      'vehicleId': id,
      'vehicleName': 'Vehicle $id',
      'imei': 'imei-$id',
      'status': 'running',
      'telemetry': location
          ? {
              'imei': 'imei-$id',
              'serverTime': clock.toIso8601String(),
              'deviceTime': clock.toIso8601String(),
              'latitude': latitude,
              'longitude': 77.209,
              'speedKph': 35,
              'ignition': true,
            }
          : null,
    };

LiveMapController _controller(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(FlutterMap)))
        .read(liveMapControllerProvider.notifier);

List<Marker> _markers(WidgetTester tester) => [
      for (final key in const [
        'fleet-static-markers',
        'fleet-animated-markers'
      ])
        for (final layer
            in tester.widgetList<MarkerLayer>(find.byKey(ValueKey(key))))
          ...layer.markers,
    ];

Finder _text(String name) =>
    find.byWidgetPredicate((widget) => widget is Text && widget.data == name);

SuperadminVehicleHistoryRequest _historyRequest(
        WidgetTester tester, _Harness harness) =>
    SuperadminVehicleHistoryRequest(
      vehicle: _controller(tester).state.telemetry.vehicles.single,
      from: harness.clock.subtract(const Duration(hours: 1)),
      to: harness.clock,
      stopMinutes: 5,
    );

List<Map<String, dynamic>> _pathPoints(DateTime clock) => [
      for (var index = 0; index < 3; index++)
        {
          'latitude': 37.77 + index * 0.005,
          'longitude': -122.4 + index * 0.005,
          'serverTime': clock
              .subtract(Duration(minutes: 20 - index * 5))
              .toIso8601String(),
          'deviceTime': clock
              .subtract(Duration(minutes: 20 - index * 5))
              .toIso8601String(),
          'speedKph': 20,
          'ignition': true,
        },
    ];

String _lastGpsLabel(WidgetTester tester) => tester
    .widgetList<Text>(find.descendant(
      of: find.byKey(const ValueKey('single-vehicle-tracking-status')),
      matching: find.byType(Text),
    ))
    .map((text) => text.data ?? '')
    .singleWhere((value) => value.startsWith('Last GPS:'));

class _Harness {
  int _viewers = 0;
  final replayErrors = <(int, String)>[];
  _Harness(this.config, this.cache) {
    service = _Vehicles(config, clock);
    events = _Events(config);
    dio = Dio(BaseOptions(baseUrl: 'https://example.test/api'));
    dio.interceptors.add(InterceptorsWrapper(onRequest: (request, handler) {
      requests.add(request);
      final search = request.queryParameters['search'] ?? '';
      final cursor = request.queryParameters['cursor'];
      final start = cursor == null ? 0 : 100;
      dynamic data = {'rows': <dynamic>[]};
      if (request.uri.path.contains('/video/')) {
        if (request.uri.path.endsWith('/video/replay') &&
            replayErrors.isNotEmpty) {
          final (status, message) = replayErrors.removeAt(0);
          handler.reject(DioException.badResponse(
              statusCode: status,
              requestOptions: request,
              response: Response(
                  requestOptions: request,
                  statusCode: status,
                  data: {'message': message})));
          return;
        }
        final cursor = request.data?['cursorISO'];
        if (request.data?['channel'] != null) _viewers++;
        data = {
          'viewerId': 'cam-$_viewers',
          'answerSdp': 'v=0\r\n',
          'talkId': 'talk-1',
          if (cursor != null) ...{
            'windowFromISO': cursor,
            'windowToISO': DateTime.parse(cursor)
                .add(const Duration(seconds: 30))
                .toIso8601String(),
          }
        };
      } else if (request.uri.path.endsWith('/admin/vehicles')) {
        final rows = List.generate(
                3,
                (i) => {
                      'id': i + 1,
                      'name': 'Vehicle ${i + 1}',
                      'imei': 'imei-${i + 1}',
                      'isActive': true
                    })
            .where((row) => '${row['name']}'
                .toLowerCase()
                .contains('$search'.toLowerCase()))
            .toList();
        data = {
          'vehicles': rows,
          'pagination': {
            'page': request.queryParameters['page'],
            'limit': request.queryParameters['limit'],
            'total': rows.length
          }
        };
      } else if (request.uri.path.endsWith('/map/v2/vehicles/2')) {
        final row = fleetDirectoryRow(2, now: clock);
        (row['state'] as Map)['satellites'] = 0;
        data = {'row': row};
      } else if (request.uri.path.endsWith('/vehicles')) {
        data = {
          'rows': search == 'vehicle-19999'
              ? [fleetDirectoryRow(19999, now: clock)]
              : List.generate(
                  100, (i) => fleetDirectoryRow(start + i + 1, now: clock)),
          'hasMore': search == '',
          'total': search == '' ? 5000 : 1,
          'pageStart': start,
          'nextCursor': search == '' ? 'next-${start + 100}' : null,
          'previousCursor': start == 0 ? null : 'previous',
          'queryRevision': 'query-$search',
          'scopeRevision': 'scope'
        };
      } else if (RegExp(r'/map/v2/vehicles/\d+$').hasMatch(request.uri.path)) {
        data = {
          'row': fleetDirectoryRow(int.parse(request.uri.path.split('/').last),
              now: clock)
        };
      }
      handler.resolve(Response(
          requestOptions: request,
          statusCode: 200,
          data: {'action': true, 'data': data}));
    }));
  }
  late final Dio dio;
  Completer<List<SuperadminMapGeofence>>? delayedGeofences;
  final requests = <RequestOptions>[];
  final LiveMapRoleConfig config;
  final LocalCache cache;
  final clock = DateTime.now().toUtc();
  late final _Vehicles service;
  late final _Events events;
  final socket = _Sockets();
  bool useRealVehicleService = false;
  UserRole? sessionRole;
  double textScale = 1;
  List<Override> get overrides => [
        if (delayedGeofences != null)
          liveMapGeofencesProvider
              .overrideWith((ref) => delayedGeofences!.future),
        authControllerProvider
            .overrideWith((ref) => _Auth(config, sessionRole)),
        localCacheProvider.overrideWithValue(cache),
        if (!useRealVehicleService)
          liveMapVehicleServiceProvider.overrideWithValue(service),
        liveMapEventsServiceProvider.overrideWithValue(events),
        socketServiceProvider.overrideWithValue(socket),
        apiClientProvider.overrideWithValue(ApiClient(dio)),
      ];
  Widget app(Widget child) => ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: child,
        ),
      );

  Map<String, dynamic> packet(String id,
          {double speed = 35, double latitude = 28.614}) =>
      {
        'imei': 'imei-$id',
        'serverTime': clock.add(const Duration(seconds: 1)).toIso8601String(),
        'deviceTime': clock.add(const Duration(seconds: 1)).toIso8601String(),
        'latitude': latitude,
        'longitude': 77.209,
        'speedKph': speed,
        'ignition': true,
      };
}

class _Auth extends StateNotifier<AuthState> implements AuthController {
  void publish(CurrentUser user) => state = AuthState.authenticated(user);
  int refreshes = 0;
  @override
  Future<void> refreshAccess() async {
    refreshes++;
  }
  _Auth(LiveMapRoleConfig config, [UserRole? sessionRole])
      : super(AuthState.authenticated(CurrentUser(
          id: 'operator',
          name: 'Operator',
          email: '',
          role: sessionRole ??
              switch (config.role) {
                LiveMapRole.superadmin => UserRole.superadmin,
                LiveMapRole.admin => UserRole.admin,
                _ => UserRole.user,
              },
          access: sessionRole == UserRole.team
              ? MobileAccess.team({
                  'navigation': ['maps'],
                  'grants': {'vehicles.telemetry.view': 'ASSIGNED'}
                })
              : const MobileAccess(
                  loaded: true, features: {'maps': true, 'vehicles': true}),
        )));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Vehicles extends LiveMapVehicleService {
  _Vehicles(LiveMapRoleConfig config, this.clock)
      : super(apiClient: ApiClient(Dio()), config: config);
  final DateTime clock;
  final eventImeis = <String>[];
  List<dynamic>? rows;
  List<Map<String, dynamic>>? replayRows;
  Completer<SuperadminVehicleReplay>? pendingReplay;
  final replayRequests = <({
    String imei,
    DateTime from,
    DateTime to,
    int limit,
    CancelToken token
  })>[];
  List<Map<String, dynamic>> logRows = const [];

  @override
  Future<LiveMapVehicleLogPage> getVehicleLogsByImei(String imei,
          {int limit = 100, String? beforeId}) async =>
      SuperadminVehicleLogPage.fromJson({'items': logRows});
  int telemetryLoads = 0;
  Map<String, dynamic>? historyPayload;
  final historyRequests = <SuperadminVehicleHistoryRequest>[];
  Completer<LiveMapVehicleHistory>? pendingHistory;

  @override
  Future<List<LiveMapCustomCommand>> getCustomCommands(
          {int? deviceTypeId, bool activeOnly = true}) async =>
      const [
        SuperadminCustomCommand(
            id: '1',
            deviceTypeId: 1,
            commandTypeId: 18,
            command: 'TIMER,{Timer}#',
            isActive: true,
            commandTypeName:
                'Position Periodic Start with a very long template name',
            deviceTypeName: 'GT06',
            protocol: 'gt06'),
      ];
  @override
  Future<List<LiveMapSystemVariable>> getSystemVariables() async => [];
  @override
  Future<LiveMapCommandHistoryPage> getCommandHistoryByImei(
          {required String imei, int limit = 50, String? cursorId}) async =>
      const SuperadminCommandHistoryPage(items: []);
  @override
  Future<LiveMapCommandHistoryPage> getCommandHistoryByVehicleId(
          {required String vehicleId,
          int limit = 50,
          String? cursorId}) async =>
      const SuperadminCommandHistoryPage(items: []);

  @override
  Future<LiveMapVehicleHistory> getVehicleHistory(
      SuperadminVehicleHistoryRequest request,
      {int maxPoints = 5000,
      CancelToken? cancelToken,
      LiveMapVehicleTarget? target}) async {
    historyRequests.add(request);
    if (pendingHistory != null) return pendingHistory!.future;
    return SuperadminVehicleService(ApiClient(Dio()))
        .parseVehicleHistoryPayload(
            historyPayload ?? {'points': _pathPoints(clock)}, request);
  }

  @override
  Future<SuperadminVehicleReplay> getVehicleReplayByImei({
    required String imei,
    required DateTime from,
    required DateTime to,
    int maxPoints = 5000,
    CancelToken? cancelToken,
  }) async {
    replayRequests.add((
      imei: imei,
      from: from,
      to: to,
      limit: maxPoints,
      token: cancelToken!
    ));
    if (pendingReplay != null) return pendingReplay!.future;
    return SuperadminVehicleReplay.fromJson({
      'imei': imei,
      'from': from.toIso8601String(),
      'to': to.toIso8601String(),
      'points': replayRows ?? _pathPoints(clock),
    });
  }

  @override
  Future<LiveMapTelemetry> getMapTelemetry(
      {String? refreshKey,
      CancelToken? cancelToken,
      LiveMapVehicleTarget? target}) async {
    telemetryLoads++;
    return parseMapTelemetryPayload(rows ??
        List.generate(3, (index) {
          final id = '${index + 1}';
          return {
            'vehicleId': id,
            'vehicleName': 'Vehicle $id',
            'deviceTypeId': 1,
            'imei': 'imei-$id',
            'status': 'running',
            'telemetry': {
              'imei': 'imei-$id',
              'serverTime': clock.toIso8601String(),
              'deviceTime': clock.toIso8601String(),
              'latitude': 28.614 + index * 0.0001,
              'longitude': 77.209,
              'speedKph': 35,
              'ignition': true,
            },
          };
        }));
  }

  bool cameras = false;
  List<VehicleCamera> channels = const [
    VehicleCamera(1, 'Front camera'),
    VehicleCamera(2, 'Rear camera'),
  ];
  @override
  Future<LiveMapVehicleDetails> getVehicleDetailsByImei(String imei) async =>
      cameras
          ? SuperadminVehicleDetails(
              imei: imei,
              name: 'Vehicle 2',
              plateNumber: '',
              status: '',
              speed: null,
              distanceKm: null,
              updatedAt: null,
              latitude: null,
              longitude: null,
              sections: const [],
              cameras: channels)
          : const SuperadminVehicleDetails.empty();

  @override
  Future<LiveMapVehicleEventPage> getVehicleEventsByImei(String imei,
      {int limit = 50, String? beforeId}) async {
    eventImeis.add(imei);
    return const SuperadminVehicleEventPage(items: []);
  }
}

class _Events extends LiveMapEventsService {
  _Events(LiveMapRoleConfig config)
      : super(apiClient: ApiClient(Dio()), config: config);
  @override
  Future<NotificationPage> getMapEvents(
          {int limit = 50,
          String? beforeId,
          String? from,
          String? to,
          String? source,
          String? severity,
          CancelToken? cancelToken,
          LiveMapVehicleTarget? target}) async =>
      const NotificationPage(
          items: <AppNotification>[], hasMore: false, unreadCount: 0);
}

class _AdminVehicleService extends AdminVehicleService {
  _AdminVehicleService() : super(ApiClient(Dio()));
  int loads = 0;
  @override
  Future<List<AdminVehicleListItem>> getVehicles({String? refreshKey}) async {
    loads++;
    return List.generate(
        3,
        (index) => AdminVehicleListItem.fromJson({
              'id': '${index + 1}',
              'name': 'Vehicle ${index + 1}',
              'imei': 'imei-${index + 1}',
              'isActive': true,
            }));
  }
}

void _sendFleetScene(_Connection connection, DateTime clock,
    {required int count,
    bool clusterOnly = false,
    int revision = 1,
    List<double>? bounds}) {
  final interest = connection.emits
      .lastWhere((e) => e.$1 == 'map:set-interest')
      .$2['interestRevision'] as int;
  final envelope = fleetEnvelope(interest: interest, scene: revision);
  connection.event('map:summary', {
    ...fleetSummary(total: count, interest: interest, scene: revision),
    if (bounds != null) 'bounds': bounds,
  });
  final items = clusterOnly
      ? <Map<String, dynamic>>[
          {
            'id': 'c:1',
            'kind': 'cluster',
            'clusterId': 1,
            'count': count,
            'latitude': 28.617,
            'longitude': 77.209,
            'bounds': [77.208, 28.614, 77.210, 28.619],
          }
        ]
      : List.generate(count, (i) => fleetWireVehicle(i + 1, now: clock));
  final chunks = (items.length / 256).ceil();
  connection.event('map:scene-start',
      {...envelope, 'expectedChunks': chunks, 'expectedCount': items.length});
  for (var i = 0; i < chunks; i++) {
    connection.event('map:scene-chunk', {
      ...envelope,
      'chunkIndex': i,
      'items': items.skip(i * 256).take(256).toList(),
    });
  }
  connection
      .event('map:scene-end', {...envelope, 'expectedCount': items.length});
}

class _Sockets extends SocketService {
  _Sockets()
      : super(TokenStorage(const FlutterSecureStorage()),
            apiBaseUrl: 'https://example.test/api');
  final telemetry = <_Connection>[];
  final maps = <_Connection>[];
  @override
  Future<SocketConnection> connect(String namespace,
      {bool authenticated = true}) async {
    final connection = _Connection();
    if (namespace == '/telemetry') telemetry.add(connection);
    if (namespace == '/map-v2') maps.add(connection);
    return connection;
  }
}

class _Connection implements SocketConnection {
  final handlers = <String, List<SocketEventHandler>>{};
  final connects = <void Function()>[];
  final disconnects = <SocketEventHandler>[];
  final emits = <(String, dynamic)>[];
  bool disconnected = false;
  @override
  bool isConnected = false;
  @override
  void emit(String name, [dynamic data]) => emits.add((name, data));
  @override
  void on(String name, SocketEventHandler callback) =>
      handlers.putIfAbsent(name, () => []).add(callback);
  @override
  void off(String name, [SocketEventHandler? callback]) {
    if (callback == null) {
      handlers.remove(name);
    } else {
      handlers[name]?.remove(callback);
    }
  }

  @override
  void onConnect(void Function() callback) => connects.add(callback);
  @override
  void onDisconnect(SocketEventHandler callback) => disconnects.add(callback);
  @override
  void onError(SocketEventHandler callback) {}
  @override
  void disconnect() {
    disconnected = true;
    isConnected = false;
  }

  void connect() {
    isConnected = true;
    for (final callback in connects) {
      callback();
    }
  }

  void drop() {
    isConnected = false;
    for (final callback in disconnects) {
      callback('disconnect');
    }
  }

  void event(String name, dynamic data) {
    for (final callback in handlers[name] ?? <SocketEventHandler>[]) {
      callback(data);
    }
  }
}

final _tileBytes = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=');

class _TileHttpClient implements HttpClient {
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async =>
      _TileHttpRequest();
  @override
  Future<HttpClientRequest> getUrl(Uri url) async => _TileHttpRequest();
  @override
  void close({bool force = false}) {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _TileHttpRequest implements HttpClientRequest {
  @override
  final headers = _TileHeaders();
  @override
  Future<void> addStream(Stream<List<int>> stream) async {}
  @override
  Future<HttpClientResponse> close() async => _TileHttpResponse();
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _TileHeaders implements HttpHeaders {
  @override
  void add(String name, Object value, {bool preserveHeaderCase = false}) {}
  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) {}
  @override
  void forEach(void Function(String name, List<String> values) action) {}
  @override
  List<String>? operator [](String name) => null;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _TileHttpResponse extends Stream<List<int>>
    implements HttpClientResponse {
  @override
  final headers = _TileHeaders();
  @override
  int get statusCode => HttpStatus.ok;
  @override
  int get contentLength => _tileBytes.length;
  @override
  bool get isRedirect => false;
  @override
  bool get persistentConnection => true;
  @override
  String get reasonPhrase => 'OK';
  @override
  List<RedirectInfo> get redirects => const [];
  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;
  @override
  StreamSubscription<List<int>> listen(void Function(List<int>)? onData,
          {Function? onError, void Function()? onDone, bool? cancelOnError}) =>
      Stream.value(_tileBytes).listen(onData,
          onError: onError, onDone: onDone, cancelOnError: cancelOnError);
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
