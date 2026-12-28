import '../models/vehicle_summary.dart';

/// The same three map states and thresholds as the current web application.
enum LiveVehicleStatus { running, stop, inactive }

const liveVehicleStaleThreshold = Duration(minutes: 2);
const liveVehicleInactiveThreshold = Duration(hours: 48);
const liveVehicleStopDebounce = Duration(seconds: 30);
const liveVehicleRunningSpeedThreshold = 3.0;

/// Receive time, never GPS event time or a connection heartbeat.
DateTime? liveVehicleReceiveTime(VehicleSummary vehicle) => vehicle.serverTime;

LiveVehicleStatus classifyLiveVehicle(VehicleSummary vehicle, {DateTime? now}) {
  if (vehicle.licenseBlocked || vehicle.serviceBlocked) {
    return LiveVehicleStatus.inactive;
  }
  final timestamp = liveVehicleReceiveTime(vehicle);
  if (timestamp == null) return LiveVehicleStatus.inactive;
  final instant = now ?? DateTime.now();
  final age = instant.difference(timestamp);
  if (age >= liveVehicleInactiveThreshold) return LiveVehicleStatus.inactive;
  if (age >= liveVehicleStaleThreshold) return LiveVehicleStatus.stop;
  if (vehicle.speed.isFinite &&
      vehicle.speed > liveVehicleRunningSpeedThreshold) {
    return LiveVehicleStatus.running;
  }
  final pendingSince = vehicle.pendingMotionStateSince;
  if (vehicle.speed.isFinite &&
      vehicle.speed <= liveVehicleRunningSpeedThreshold &&
      vehicle.motionState == 'running' &&
      vehicle.pendingMotionState == 'stop' &&
      pendingSince != null &&
      instant.difference(pendingSince) < liveVehicleStopDebounce) {
    return LiveVehicleStatus.running;
  }
  return LiveVehicleStatus.stop;
}

/// Only count time supported by motion evidence for the current status.
/// A parked vehicle that stopped sending GPS cannot accrue unobserved time.
Duration? liveMotionDuration(VehicleSummary vehicle, {required DateTime now}) {
  final state = classifyLiveVehicle(vehicle, now: now);
  final received = vehicle.serverTime;
  if (state == LiveVehicleStatus.inactive || received == null) return null;
  final confirmed = state.name == vehicle.motionState &&
      !(state == LiveVehicleStatus.stop &&
          vehicle.pendingMotionState == 'running');
  final since = confirmed
      ? vehicle.motionStateSince
      : state == LiveVehicleStatus.running &&
              vehicle.pendingMotionState == 'running'
          ? vehicle.pendingMotionStateSince
          : null;
  if (since == null ||
      since.isAfter(now) ||
      since.isAfter(received.add(const Duration(seconds: 1)))) {
    return null;
  }
  final stale = isLiveVehicleStale(vehicle, now: now);
  if (stale && (!confirmed || state != LiveVehicleStatus.stop)) return null;
  // Recovered stops can prove only the span that was actually observed.
  // A new GPS packet alone does not extend this verified interval.
  var through = now;
  if (stale || (confirmed && vehicle.motionStateSinceIsMinimum)) {
    if (received.isBefore(through)) through = received;
    final verified = vehicle.motionStateObservedThrough;
    if (verified != null && verified.isBefore(through)) through = verified;
  }
  final span = through.difference(since);
  return span.isNegative ? null : span;
}

bool isLiveVehicleStale(VehicleSummary vehicle, {DateTime? now}) {
  if (vehicle.licenseBlocked || vehicle.serviceBlocked) return true;
  final timestamp = liveVehicleReceiveTime(vehicle);
  return timestamp == null ||
      (now ?? DateTime.now()).difference(timestamp) >=
          liveVehicleStaleThreshold;
}

/// Suppress stale movement while retaining the last reported ignition/ACC.
/// Silence cannot prove the engine is off. This is presentation-only data.
VehicleSummary effectiveLiveVehicle(VehicleSummary vehicle, {DateTime? now}) {
  final status = vehicle.licenseBlocked
      ? 'license_blocked'
      : classifyLiveVehicle(vehicle, now: now).name;
  final speed = isLiveVehicleStale(vehicle, now: now) || !vehicle.speed.isFinite
      ? 0.0
      : vehicle.speed;
  if (status == vehicle.status && speed == vehicle.speed) return vehicle;
  return vehicle.copyWith(status: status, speed: speed);
}
