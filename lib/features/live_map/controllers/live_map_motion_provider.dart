import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/vehicle_summary.dart';
import '../../../shared/utils/live_vehicle_presentation.dart';
import 'live_map_providers.dart';

/// The open drawer already owns this IMEI's authorized details request.
/// Some deployments include DeviceStatus there but omit it from map-v2.
VehicleSummary vehicleWithMotionEvidence(
  WidgetRef ref,
  VehicleSummary vehicle, {
  required DateTime now,
}) {
  final imei = vehicle.imei.trim();
  if (imei.isEmpty ||
      vehicle.id.isEmpty ||
      classifyLiveVehicle(vehicle, now: now) == LiveVehicleStatus.inactive ||
      liveMotionDuration(vehicle, now: now) != null) {
    return vehicle;
  }
  final details = ref.watch(liveMapVehicleDetailsProvider(imei));
  final tracker = ref.watch(_motionTracker((
    id: vehicle.id,
    imei: imei,
    binding: vehicle.bindingVersion,
  )));
  return tracker.resolve(vehicle, details.asData?.value.motionSnapshot,
      now: now, loading: details.isLoading);
}

typedef _Selection = ({String id, String imei, int? binding});

final _motionTracker = Provider.autoDispose.family<_MotionTracker, _Selection>(
  (ref, key) {
    ref.watch(liveMapVehicleServiceProvider);
    final tracker = _MotionTracker(
      () => ref.invalidate(liveMapVehicleDetailsProvider(key.imei)),
    );
    ref.onDispose(tracker.dispose);
    return tracker;
  },
  dependencies: [
    currentLiveMapConfigProvider,
    liveMapVehicleServiceProvider,
    liveMapVehicleDetailsProvider,
  ],
);

class _MotionTracker {
  _MotionTracker(this.refresh);

  final void Function() refresh;
  LiveVehicleStatus? _state;
  DateTime? _previousFix;
  DateTime? _transitionAfter;
  Timer? _retry;
  bool _retryUsed = false;

  void dispose() => _retry?.cancel();

  VehicleSummary resolve(
    VehicleSummary vehicle,
    VehicleSummary? snapshot, {
    required DateTime now,
    required bool loading,
  }) {
    final state = classifyLiveVehicle(vehicle, now: now);
    final fresh = !isLiveVehicleStale(vehicle, now: now);
    final changed = fresh && _state != null && state != _state;
    if (changed) {
      _transitionAfter = _previousFix;
      _retry?.cancel();
      _retryUsed = false;
    }
    // GPS silence changes the map colour but cannot prove a stop.
    if (fresh) {
      _state = state;
      _previousFix = vehicle.serverTime;
    }
    final resolved = mergeMotionSnapshot(
      vehicle,
      snapshot,
      now: now,
      transitionAfter: _transitionAfter,
    );
    if (!identical(resolved, vehicle) || !fresh) {
      _retry?.cancel();
    } else if (changed && !loading) {
      // Coalesce bursts without issuing a request for every position.
      _retry = Timer(const Duration(milliseconds: 500), refresh);
    } else if (!loading &&
        !_retryUsed &&
        _retry?.isActive != true &&
        (_transitionAfter != null || snapshot != null)) {
      // The listener may still be debouncing a stop when the first read lands.
      _retryUsed = true;
      _retry = Timer(liveVehicleStopDebounce, refresh);
    }
    return resolved;
  }
}

/// Use only the motion fields of a matching details snapshot. GPS, speed,
/// permissions, identity and the current status stay owned by the live map.
VehicleSummary mergeMotionSnapshot(
  VehicleSummary vehicle,
  VehicleSummary? snapshot, {
  required DateTime now,
  DateTime? transitionAfter,
}) {
  if (snapshot == null ||
      snapshot.licenseBlocked ||
      snapshot.serviceBlocked ||
      vehicle.id.isEmpty ||
      vehicle.imei.trim().isEmpty ||
      snapshot.id != vehicle.id ||
      snapshot.imei.trim() != vehicle.imei.trim() ||
      (snapshot.bindingVersion != null &&
          snapshot.bindingVersion != vehicle.bindingVersion) ||
      liveMotionDuration(vehicle, now: now) != null) {
    return vehicle;
  }
  final state = classifyLiveVehicle(vehicle, now: now);
  if (state == LiveVehicleStatus.inactive ||
      (state == LiveVehicleStatus.stop &&
          vehicle.pendingMotionState == 'running')) {
    return vehicle;
  }
  final since = snapshot.motionState == state.name
      ? snapshot.motionStateSince
      : state == LiveVehicleStatus.running &&
              snapshot.pendingMotionState == 'running'
          ? snapshot.pendingMotionStateSince
          : null;
  final observed = snapshot.serverTime;
  if (since == null ||
      (transitionAfter != null && since.isBefore(transitionAfter)) ||
      (observed != null &&
          since.isAfter(observed.add(const Duration(seconds: 1))))) {
    return vehicle;
  }
  final candidate = vehicle.copyWith(
    motionState: snapshot.motionState,
    motionStateSince: snapshot.motionStateSince,
    motionStateSinceIsMinimum: snapshot.motionStateSinceIsMinimum,
    motionStateObservedThrough: snapshot.motionStateObservedThrough,
    pendingMotionState: snapshot.pendingMotionState,
    pendingMotionStateSince: snapshot.pendingMotionStateSince,
  );
  if (classifyLiveVehicle(candidate, now: now) != state ||
      liveMotionDuration(candidate, now: now) == null) {
    return vehicle;
  }
  return candidate;
}
