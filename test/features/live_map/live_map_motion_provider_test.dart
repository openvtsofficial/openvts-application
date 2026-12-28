import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/features/live_map/controllers/live_map_motion_provider.dart';
import 'package:open_vts/features/live_map/controllers/live_map_providers.dart';
import 'package:open_vts/features/live_map/models/live_map_role_config.dart';
import 'package:open_vts/features/live_map/services/live_map_vehicle_service.dart';
import 'package:open_vts/features/superadmin/services/superadmin_vehicle_service.dart';
import 'package:open_vts/shared/models/vehicle_summary.dart';
import 'package:open_vts/shared/utils/live_vehicle_presentation.dart';

void main() {
  setUp(() => dotenv.testLoad(fileInput: 'USE_MOCK_DATA=false'));
  final now = DateTime.utc(2026, 4, 5, 6);
  final since = now.subtract(const Duration(minutes: 15));
  final vehicle = VehicleSummary(
    id: '42',
    imei: 'device',
    bindingVersion: 2,
    name: 'Vehicle',
    plateNumber: '42',
    status: 'running',
    speed: 31,
    latitude: 24,
    longitude: 76,
    serverTime: now,
  );
  Map<String, dynamic> details(String state, DateTime at, DateTime observed) =>
      {
        'vehicle': {'id': 42, 'imei': 'device', 'isActive': true},
        'deviceStatus': {
          'motionState': state,
          'motionStateSince': at.toIso8601String(),
        },
        'telemetry': {
          'imei': 'device',
          'serverTime': observed.toIso8601String(),
          'speedKph': 999,
          'latitude': 10,
          'longitude': 11,
        },
      };

  test('authorized detail contributes motion only, including a stale stop', () {
    final parser = SuperadminVehicleService(ApiClient(Dio()));
    final running =
        parser.parseVehicleDetailsPayload(details('running', since, now));
    final merged =
        mergeMotionSnapshot(vehicle, running.motionSnapshot, now: now);
    expect(liveMotionDuration(merged, now: now), const Duration(minutes: 15));
    expect(merged.latitude, vehicle.latitude);
    expect(merged.speed, vehicle.speed);
    final stopped =
        parser.parseVehicleDetailsPayload(details('stop', since, now));
    final later = now.add(const Duration(minutes: 4));
    expect(
        liveMotionDuration(
            mergeMotionSnapshot(vehicle, stopped.motionSnapshot, now: later),
            now: later),
        const Duration(minutes: 15));
    expect(mergeMotionSnapshot(vehicle, running.motionSnapshot, now: later),
        same(vehicle));
  });

  test(
      'wrong identity, invalid time, superseded and blocked details never merge',
      () {
    final snapshot =
        vehicle.copyWith(motionState: 'running', motionStateSince: since);
    for (final invalid in [
      snapshot.copyWith(id: '99'),
      snapshot.copyWith(imei: 'other'),
      snapshot.copyWith(bindingVersion: 3),
      snapshot.copyWith(motionStateSince: now.add(const Duration(hours: 1))),
      snapshot.copyWith(serviceBlocked: true),
      snapshot.copyWith(motionState: 'stop'),
      snapshot.copyWith(serverTime: since.subtract(const Duration(seconds: 2))),
    ]) {
      expect(mergeMotionSnapshot(vehicle, invalid, now: now), same(vehicle));
    }
    expect(
        mergeMotionSnapshot(vehicle, snapshot, now: now, transitionAfter: now),
        same(vehicle));
    final authoritative = snapshot.copyWith(motionStateSince: now);
    expect(mergeMotionSnapshot(authoritative, snapshot, now: now),
        same(authoritative));
    final parser = SuperadminVehicleService(ApiClient(Dio()));
    final wrongDevice = details('running', since, now);
    wrongDevice['telemetry']['imei'] = 'other';
    expect(
        parser.parseVehicleDetailsPayload(wrongDevice).motionSnapshot, isNull);
    final old = details('running', since, now);
    old['vehicle']['deviceBoundAt'] = now.toIso8601String();
    expect(parser.parseVehicleDetailsPayload(old).motionSnapshot, isNull);
  });

  testWidgets(
      'shares the open details request and refreshes once per transition',
      (tester) async {
    final config = LiveMapRoleConfig.user();
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api'));
    final requests = <String>[];
    var response = details('running', since, now);
    dio.interceptors.add(InterceptorsWrapper(onRequest: (request, handler) {
      requests.add(request.path);
      handler.resolve(Response(
          requestOptions: request,
          statusCode: 200,
          data: {'action': true, 'data': response}));
    }));
    final service =
        LiveMapVehicleService(apiClient: ApiClient(dio), config: config);
    addTearDown(service.dispose);
    final selected = ValueNotifier(vehicle);
    addTearDown(selected.dispose);
    VehicleSummary? result;
    await tester.pumpWidget(ProviderScope(
      overrides: [
        currentLiveMapConfigProvider.overrideWithValue(config),
        liveMapVehicleServiceProvider.overrideWithValue(service),
      ],
      child: ValueListenableBuilder<VehicleSummary>(
        valueListenable: selected,
        builder: (_, value, __) => Consumer(builder: (_, ref, __) {
          ref.watch(liveMapVehicleDetailsProvider(value.imei));
          result =
              vehicleWithMotionEvidence(ref, value, now: value.serverTime!);
          return const SizedBox();
        }),
      ),
    ));
    Future<void> flush() async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 1));
      }
    }

    await flush();
    expect(result?.motionStateSince?.toUtc(), since);
    for (var i = 1; i <= 4; i++) {
      selected.value =
          vehicle.copyWith(serverTime: now.add(Duration(seconds: i)));
      await flush();
    }
    expect(requests.single, endsWith(config.vehicleDetailsByImei('device')));
    final stopped = now.add(const Duration(seconds: 5));
    response = details('stop', stopped, stopped);
    selected.value = vehicle.copyWith(speed: 0, serverTime: stopped);
    await flush();
    expect(result?.motionStateSince, isNull);
    await tester.pump(const Duration(milliseconds: 550));
    await flush();
    expect(requests.length, 2);
    expect(result?.motionStateSince?.toUtc(), stopped);
    final running = now.add(const Duration(seconds: 45));
    response = details('running', running, running);
    selected.value = vehicle.copyWith(serverTime: running);
    await flush();
    await tester.pump(const Duration(milliseconds: 550));
    await flush();
    expect(requests.length, 3);
    expect(result?.motionStateSince?.toUtc(), running);
    selected.value = vehicle.copyWith(speed: 0, serverTime: running);
    await flush();
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    await tester.pump(const Duration(minutes: 1));
    expect(requests.length, 3);
  });
}
