import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/api/api_client.dart';
import '../../../core/config/app_config.dart';
import '../../../core/providers/core_providers.dart';
import '../../../shared/models/vehicle_summary.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../fleet_list/models/fleet_entry.dart';
import '../../fleet_list/services/fleet_address_service.dart';
import '../models/map_history_timeline.dart';
import 'live_map_scene_store.dart';

typedef _Vehicle = ({String id, String imei});
typedef _Fix = ({_Vehicle vehicle, FleetPosition point});

/// Watch only from the selected vehicle's Details panel. Map rendering and live
/// position updates never wait for the optional OpenVTS geocoder.
AutoDisposeProvider<AsyncValue<String?>> liveMapAddressProvider(
    VehicleSummary vehicle) {
  final lat = vehicle.latitude, lng = vehicle.longitude;
  if (vehicle.licenseBlocked ||
      vehicle.serviceBlocked ||
      !vehicle.hasValidLocation ||
      !LiveMapSceneStore.validPosition(lat, lng) ||
      (lat == 0 && lng == 0) ||
      (vehicle.id.trim().isEmpty && vehicle.imei.trim().isEmpty)) {
    return _address(null);
  }
  return _address((
    vehicle: (id: vehicle.id.trim(), imei: vehicle.imei.trim()),
    point: (lat: _cell(lat), lng: _cell(lng)),
  ));
}

/// Reuse the session-scoped geocoder for the one open Replay stop card.
AutoDisposeProvider<AsyncValue<String?>> replayStopAddressProvider(
    String imei, double lat, double lng) {
  if (imei.isEmpty ||
      !LiveMapSceneStore.validPosition(lat, lng) ||
      (lat == 0 && lng == 0)) {
    return _address(null);
  }
  return _address((
    vehicle: (id: 'replay', imei: imei),
    point: (lat: _cell(lat), lng: _cell(lng)),
  ));
}

// The server truncates to either two or three places. Using its finest cell
// avoids re-fetching for GPS jitter, and preserves both server precisions.
// Shift decimal text so e.g. 77.21 doesn't round into an adjacent cell.
double _cell(double value) {
  final parts = value.toString().split('e');
  final exponent = parts.length == 2 ? int.parse(parts.last) : 0;
  return double.parse('${parts.first}e${exponent + 3}').truncate() / 1000;
}

/// A single small, cancellable batch covers typical days without a request per
/// timeline entry. Further stops can still resolve individually when selected.
final historyAddressesProvider = FutureProvider.autoDispose
    .family<Map<LatLng, String>, MapHistoryTimeline>((ref, timeline) async {
  ref.watch(workspaceDataScopeProvider);
  if (AppConfig.useMockData ||
      !ref.watch(authControllerProvider.select((auth) => auth.isRealSession))) {
    return const {};
  }
  final service = FleetAddressService(ref.watch(apiClientProvider));
  final request = ApiReadCancellation();
  ref.onDispose(request.cancel);
  final points = <LatLng, FleetPosition>{};
  for (final row in timeline.rows) {
    final p = row.position;
    if (row.address.isNotEmpty ||
        p == null ||
        (p.latitude == 0 && p.longitude == 0) ||
        !LiveMapSceneStore.validPosition(p.latitude, p.longitude)) {
      continue;
    }
    points[p] = (lat: _cell(p.latitude), lng: _cell(p.longitude));
    if (points.length >= 16) break;
  }
  if (points.isEmpty) return const {};
  await Future<void>.delayed(const Duration(milliseconds: 350));
  if (request.token.isCancelled) return const {};
  final resolved =
      await service.resolve(points.values.toSet().toList(), request);
  return {
    for (final e in points.entries)
      if (resolved[e.value] != null) e.key: resolved[e.value]!
  };
});

final _address =
    Provider.autoDispose.family<AsyncValue<String?>, _Fix?>((ref, fix) {
  if (fix == null ||
      AppConfig.useMockData ||
      !ref.watch(authControllerProvider.select((auth) => auth.isRealSession))) {
    return const AsyncData(null);
  }
  final lookup = ref.watch(_lookup(fix.vehicle));
  // A different principal, permission set or API client gets a fresh future,
  // including during loading. Never show the previous workspace's address.
  return ref.watch(_result((lookup: lookup, point: fix.point)));
});

final _lookup =
    Provider.autoDispose.family<_AddressLookup, _Vehicle>((ref, vehicle) {
  ref.watch(workspaceDataScopeProvider);
  final lookup =
      _AddressLookup(FleetAddressService(ref.watch(apiClientProvider)));
  ref.onDispose(lookup.dispose);
  return lookup;
});

final _result = FutureProvider.autoDispose
    .family<String?, ({_AddressLookup lookup, FleetPosition point})>(
        (ref, key) => key.lookup.request(key.point));

/// One in-flight request or queued point per selection. Newer cells replace
/// the queued fix without postponing the deadline during continuous movement.
class _AddressLookup {
  _AddressLookup(this.service);
  final FleetAddressService service;
  Timer? _timer;
  ApiReadCancellation? _active;
  Completer<String?>? _pending;
  late FleetPosition _point;

  Future<String?> request(FleetPosition point) {
    _active?.cancel();
    _pending?.complete(null);
    _pending = null;
    final cached = service.cached(point);
    if (cached != null) return Future.value(cached);
    _point = point;
    final pending = _pending = Completer<String?>();
    _timer ??= Timer(const Duration(milliseconds: 350), _flush);
    return pending.future;
  }

  Future<void> _flush() async {
    _timer = null;
    final pending = _pending;
    if (pending == null) return;
    _pending = null;
    final point = _point;
    final request = _active = ApiReadCancellation();
    _timer = Timer(const Duration(seconds: 15), _flush);
    try {
      final addresses = await service.resolve([point], request);
      pending.complete(request.token.isCancelled ? null : addresses[point]);
    } catch (_) {
      // The map can still show coordinates if geocoding is unavailable.
      pending.complete(null);
    } finally {
      if (identical(_active, request)) _active = null;
    }
  }

  void dispose() {
    _timer?.cancel();
    _pending?.complete(null);
    _active?.cancel();
  }
}
