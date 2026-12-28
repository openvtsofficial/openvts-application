import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/live_map/models/replay_stops.dart';
import 'package:open_vts/features/superadmin/models/superadmin_vehicle_model.dart';

SuperadminReplayPoint fix(int seconds,
        {double lat = 28,
        double lng = 77,
        double? speed = 0,
        bool idle = false,
        bool split = false,
        double? distance}) =>
    SuperadminReplayPoint.tryParse({
      'eventTime': DateTime.utc(2026, 12, 19)
          .add(Duration(seconds: seconds))
          .toIso8601String(),
      'deviceTime': '2026-12-19T00:01:00Z',
      'latitude': lat,
      'longitude': lng,
      'ignition': idle,
      'speedKph': speed,
      'distance': distance,
      'breakBefore': split,
    })!;

void main() {
  test('Event time, inclusive threshold, idle and speed boundary match Replay',
      () {
    final pair = [fix(0, speed: 3, idle: true), fix(180, speed: 3, idle: true)];
    final stop = replayStopLocations(pair).single.first;
    expect(stop.isIdle, isTrue);
    expect(stop.duration, const Duration(minutes: 3));
    expect(replayStopLocations(pair, minimumSeconds: 181), isEmpty);
    expect(replayStopLocations([fix(0), fix(179)]), isEmpty);
    expect(
        replayStopLocations([fix(0, speed: 4), fix(180, speed: 4)]), isEmpty);
    expect(replayStopLocations([fix(180), fix(0)]), isEmpty);
    expect(replayStopLocations([fix(0, speed: null), fix(180, speed: null)]),
        hasLength(1));
  });

  test('Sleep and nearby departure contribute time without relocating the stop',
      () {
    final origin = fix(0, idle: true);
    final wake = fix(720, lat: 28.0008, speed: 18, split: true);
    final stop = replayStopLocations([origin, wake]).single.first;
    expect(stop.latitude, 28);
    expect(stop.endTime, wake.effectiveTime);
    expect(stop.endIndex, 0);
    expect(stop.isIdle, isFalse);
    expect(
        replayStopLocations(
            [origin, fix(720, lat: 28.002, speed: 18, split: true)]),
        isEmpty);
    expect(replayStopLocations([origin, fix(720, lat: 28.0008, split: true)]),
        isEmpty);
    expect(replayStopLocations([origin, fix(180, split: true)]), isEmpty);
    expect(replayStopLocations([origin, fix(720, lat: 0, lng: 0)]), isEmpty);
    expect(replayStopLocations([fix(0, speed: 11), fix(720, speed: 13)]),
        hasLength(1));
  });

  test('Counted crawl, zero-distance departure and repeated stops', () {
    expect(
        replayStopLocations([
          for (var i = 0; i <= 6; i++) fix(i * 45, speed: 2, distance: .02)
        ]),
        isEmpty);
    final groups = replayStopLocations([
      fix(0),
      fix(90),
      fix(180, speed: 25, distance: 0),
      fix(240, lat: 28.05),
      fix(420, lat: 28.05),
      fix(460, speed: 9),
      fix(490, lat: 28.000001),
      fix(670, lat: 28.000001),
    ]);
    expect(groups.map((g) => g.label), ['1 +1', '2']);
    expect(groups.first.visits.map((s) => s.number), [1, 3]);
    expect(groups.first.first.duration.inSeconds, 180);
  });

  test('A full mobile route keeps chronological visits for a single depot', () {
    final route = [
      for (var i = 0; i < 2500; i++) ...[
        fix(i * 800),
        fix(i * 800 + 720, split: true, speed: 15)
      ]
    ];
    final depot = replayStopLocations(route).single;
    expect(depot.visits, hasLength(2500));
    expect(depot.visits.last.number, 2500);
  });
}
