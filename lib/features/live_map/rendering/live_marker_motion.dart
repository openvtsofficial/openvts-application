import 'dart:math' as math;

import 'package:flutter/animation.dart';
import 'package:latlong2/latlong.dart';

import '../../../shared/models/vehicle_summary.dart';
import '../../../shared/utils/live_vehicle_presentation.dart';

/// Display-only interpolation matching the fleet renderer in the web client.
/// Raw observations stay separate from a parked target and sampled position.
class LiveMarkerMotion {
  LiveMarkerMotion._(this.vehicle, this.from, this.target, this.start,
      this.durationMs, this.fromCourse, this.course);

  factory LiveMarkerMotion.initial(VehicleSummary vehicle, {double? fallback}) {
    final point = LatLng(vehicle.latitude, vehicle.longitude);
    final course = vehicle.headingDegrees ?? fallback ?? 0;
    return LiveMarkerMotion._(vehicle, point, point, null, 0, course, course);
  }

  final VehicleSummary vehicle;
  final LatLng from, target;
  final DateTime? start;
  final int durationMs;
  final double fromCourse, course;
  static const _turn = Cubic(.25, .1, .25, 1);
  static const _distance =
      Distance(roundResult: false, calculator: Haversine());

  int _elapsed(DateTime now) =>
      start == null ? 0 : now.difference(start!).inMilliseconds;

  bool isAnimatingAt(DateTime now) =>
      start != null &&
      _elapsed(now) < math.max(durationMs, fromCourse == course ? 0 : 900);

  double progressAt(DateTime now) =>
      durationMs == 0 ? 1 : (_elapsed(now) / durationMs).clamp(0.0, 1.0);

  double _courseAt(DateTime now) => fromCourse == course
      ? course
      : fromCourse +
          (course - fromCourse) *
              _turn.transform((_elapsed(now) / 900).clamp(0.0, 1.0));

  double bearingAt(DateTime now) => _courseAt(now) * math.pi / 180;

  LatLng positionAt(DateTime now) {
    final progress = progressAt(now);
    if (progress >= 1) return target;
    final delta = (target.longitude - from.longitude + 540) % 360 - 180;
    return LatLng(from.latitude + (target.latitude - from.latitude) * progress,
        (from.longitude + delta * progress + 540) % 360 - 180);
  }

  LiveMarkerMotion update(VehicleSummary next, DateTime now,
      {required bool animate}) {
    if (identical(vehicle, next)) return this;
    if (vehicle.id != next.id ||
        vehicle.imei != next.imei ||
        vehicle.bindingVersion != next.bindingVersion ||
        !vehicle.hasValidLocation ||
        !next.hasValidLocation) {
      return LiveMarkerMotion.initial(next);
    }
    final before = LatLng(vehicle.latitude, vehicle.longitude);
    final after = LatLng(next.latitude, next.longitude);
    LiveMarkerMotion retain() => LiveMarkerMotion._(
        next, from, target, start, durationMs, fromCourse, course);
    if (before == after) return retain();
    final deviceMs = vehicle.positionDeviceTime == null
        ? null
        : next.positionDeviceTime
            ?.difference(vehicle.positionDeviceTime!)
            .inMilliseconds;
    if (next.positionBreakBefore ||
        (deviceMs != null &&
            (deviceMs <= 0 ||
                deviceMs > 600000 ||
                _distance(before, after) > deviceMs * 180 / 3600))) {
      return LiveMarkerMotion.initial(next, fallback: course);
    }
    if (vehicle.speed >= 0 &&
        next.speed >= 0 &&
        math.max(vehicle.speed, next.speed) < 4 &&
        (vehicle.speed == 0 || next.speed == 0) &&
        _distance(target, after) <= 25) {
      return retain();
    }
    final previousTime =
        vehicle.locationServerTime ?? vehicle.serverTime ?? vehicle.updatedAt;
    final currentTime =
        next.locationServerTime ?? next.serverTime ?? next.updatedAt;
    final gap = deviceMs ??
        (previousTime == null
            ? null
            : currentTime?.difference(previousTime).inMilliseconds);
    final sampled = positionAt(now);
    final meters = _distance(sampled, after);
    final duration = !animate || meters < 1 || meters > 5000 || !meters.isFinite
        ? 0
        : gap == null || gap <= 0
            ? 3800
            : gap > 30000
                ? 12000
                : (gap * 1.08).round().clamp(750, 18000);
    final initial = _courseAt(now);
    var heading = initial;
    if (next.speed > 3 &&
        classifyLiveVehicle(next, now: now) == LiveVehicleStatus.running) {
      final raw = meters >= 8
          ? _distance.bearing(sampled, after)
          : next.speed >= 5
              ? next.headingDegrees
              : null;
      if (raw != null && raw.isFinite) {
        var turn = (raw.round() - initial + 540) % 360 - 180;
        if (gap != null && gap < 1000) turn = turn.clamp(-60.0, 60.0);
        heading += turn;
      }
    }
    return LiveMarkerMotion._(next, sampled, after, animate ? now : null,
        duration, animate ? initial : heading, heading);
  }
}
