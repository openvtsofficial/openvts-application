import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/live_map/rendering/live_marker_motion.dart';
import 'package:open_vts/shared/models/vehicle_summary.dart';
import 'package:open_vts/shared/utils/live_vehicle_presentation.dart';

void main() {
  final now = DateTime.utc(2026, 5, 12, 10);
  final base = VehicleSummary(
    id: '1',
    imei: 'a',
    name: 'Fleet',
    plateNumber: '123',
    status: 'running',
    speed: 30,
    latitude: 25,
    longitude: 70,
    headingDegrees: 350,
    serverTime: now,
    positionDeviceTime: now,
  );

  test('parked noise is anchored and two slow moving fixes release the marker',
      () {
    final parked = LiveMarkerMotion.initial(base.copyWith(speed: 0));
    final drift = parked.update(
        base.copyWith(
            speed: 2,
            longitude: 70.0001,
            positionDeviceTime: now.add(const Duration(seconds: 5))),
        now,
        animate: true);
    expect(drift.target, parked.target);
    expect(drift.isAnimatingAt(now), isFalse);
    final moving = drift.update(
        base.copyWith(
            speed: 2,
            longitude: 70.00015,
            positionDeviceTime: now.add(const Duration(seconds: 10))),
        now,
        animate: true);
    expect(moving.target.longitude, 70.00015);
    expect(moving.durationMs, 5400);
  });

  test('sparse telemetry does not restart a glide, overshoot or spin backward',
      () {
    final first = LiveMarkerMotion.initial(base);
    final target = base.copyWith(
        headingDegrees: 10.0,
        longitude: 70.00005,
        positionDeviceTime: now.add(const Duration(seconds: 4)));
    final motion = first.update(target, now, animate: true);
    final half = now.add(Duration(milliseconds: motion.durationMs ~/ 2));
    final midway = motion.positionAt(half);
    expect(midway.longitude, closeTo(70.000025, 1e-8));
    expect(motion.bearingAt(half) * 180 / math.pi, closeTo(370, .01));
    final duplicate =
        motion.update(target.copyWith(speed: 40), half, animate: true);
    expect(duplicate.start, now);
    expect(duplicate.positionAt(half), midway);
    expect(duplicate.positionAt(now.add(const Duration(minutes: 5))),
        motion.target);
    final burst = duplicate.update(
        target.copyWith(
            latitude: 25.00025,
            positionDeviceTime: now.add(const Duration(seconds: 6))),
        half,
        animate: true);
    expect(burst.from, midway);
  });

  test(
      'discontinuities, impossible device time and new bindings never interpolate',
      () {
    final first = LiveMarkerMotion.initial(base);
    final far = base.copyWith(longitude: 70.1);
    for (final target in [
      far.copyWith(positionBreakBefore: true),
      far.copyWith(bindingVersion: 2),
      far.copyWith(positionDeviceTime: now.add(const Duration(seconds: 1)))
    ]) {
      final next = first.update(target, now, animate: true);
      expect(next.isAnimatingAt(now), isFalse);
      expect(next.positionAt(now).longitude, target.longitude);
    }
  });

  test('state duration follows evidence, stops at last observation when stale',
      () {
    final running = base.copyWith(
        motionState: 'running',
        motionStateSince: now.subtract(const Duration(minutes: 8)));
    expect(liveMotionDuration(running, now: now), const Duration(minutes: 8));
    final later = now.add(const Duration(minutes: 10));
    expect(liveMotionDuration(running, now: later), isNull);
    expect(
        liveMotionDuration(running.copyWith(speed: 0, motionState: 'stop'),
            now: later),
        const Duration(minutes: 8));
    expect(liveMotionDuration(base, now: now), isNull);
    expect(
        liveMotionDuration(running.copyWith(motionStateSince: later), now: now),
        isNull);
    expect(liveMotionDuration(running.copyWith(serviceBlocked: true), now: now),
        isNull);
  });

  test('recovered stop is bounded by verified time and last received fix', () {
    final recovered = base.copyWith(
      speed: 0,
      motionState: 'stop',
      motionStateSince: now.subtract(const Duration(minutes: 90)),
      motionStateSinceIsMinimum: true,
      motionStateObservedThrough: now.subtract(const Duration(minutes: 5)),
    );
    expect(
        liveMotionDuration(recovered, now: now), const Duration(minutes: 85));
    expect(
        liveMotionDuration(
            recovered.copyWith(
              serverTime: now.subtract(const Duration(minutes: 6)),
            ),
            now: now),
        const Duration(minutes: 84));
    expect(
        liveMotionDuration(
            recovered.copyWith(
              motionStateObservedThrough:
                  now.subtract(const Duration(minutes: 91)),
            ),
            now: now),
        isNull);
  });
}
