import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/transient_failure.dart';
import '../../../core/config/app_config.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/providers/network_status.dart';
import '../../../shared/models/user_role.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../live_map/models/live_map_role_config.dart';
import '../../live_map/models/map_history_timeline.dart';
import '../../live_map/services/live_map_vehicle_service.dart';
import '../models/fleet_entry.dart';
import '../models/fleet_history_event.dart';
import '../services/fleet_address_service.dart';
import '../services/fleet_list_service.dart';

final fleetListProvider =
    StateNotifierProvider.autoDispose<FleetListController, FleetListState>(
        (ref) => _createController(ref, pageSize: 100));

// The dashboard must not take over List search, scroll or pagination state.
final fleetPreviewProvider = StateNotifierProvider.autoDispose
    .family<FleetListController, FleetListState, int>(
  (ref, refreshTick) => _createController(ref, pageSize: 3),
);

FleetListController _createController(Ref ref, {required int pageSize}) {
  ref.watch(workspaceDataScopeProvider);
  final auth = ref.read(authControllerProvider);
  final user = auth.user;
  final path = user?.role.fleetListPath;
  final service = FleetListService(ref.watch(apiClientProvider),
      pageSize: pageSize, demo: auth.isDemo || AppConfig.useMockData);
  final summary = pageSize == 100 && !auth.isDemo && !AppConfig.useMockData
      ? FleetListService(ref.watch(apiClientProvider), demo: false)
      : null;
  final controller = FleetListController(service, summary: summary);
  if (user != null &&
      path != null &&
      user.access.canAccessPath(user.role, path)) {
    ref.listen(offlineProvider, (before, next) {
      if (before?.valueOrNull == true && next.valueOrNull == false) {
        controller._onReconnect();
      }
    });
    unawaited(controller.refresh());
  }
  return controller;
}

final _addressServiceProvider = Provider.autoDispose((ref) {
  ref.watch(workspaceDataScopeProvider);
  return FleetAddressService(ref.watch(apiClientProvider));
});

final _addressBatchProvider = Provider.autoDispose((ref) {
  final page = ref.watch(fleetListProvider.select((state) => state.results));
  final service = ref.watch(_addressServiceProvider);
  final request = ApiReadCancellation();
  final batch = _RowBatch<FleetPosition, String>(
    load: (points) => service.resolve(points, request),
    allowed: page?.entries
            .map((row) => row.addressLookup)
            .whereType<FleetPosition>()
            .toSet() ??
        {},
  );
  ref.onDispose(request.cancel);
  ref.onDispose(batch.dispose);
  return batch;
});

final fleetAddressProvider =
    FutureProvider.autoDispose.family<String?, FleetPosition>((ref, point) {
  final batch = ref.watch(_addressBatchProvider);
  if (!batch.allowed.contains(point)) return null;
  final cached = ref.watch(_addressServiceProvider).cached(point);
  if (cached != null) return cached;
  ref.onDispose(() => batch.remove(point));
  return batch.request(point);
});

final _distanceBatchProvider = Provider.autoDispose((ref) {
  // A new page or workspace always starts with an empty metric cache.
  final page = ref.watch(fleetListProvider.select((state) => state.results));
  final service = FleetListService(ref.watch(apiClientProvider), demo: false);
  ref.onDispose(service.dispose);
  final batch = _RowBatch<FleetIdentity, double>(
    load: service.distances,
    allowed: page?.entries
            .map((vehicle) => vehicle.metricsKey)
            .whereType<FleetIdentity>()
            .toSet() ??
        {},
  );
  ref.onDispose(batch.dispose);
  return batch;
});

final fleetDistanceProvider =
    FutureProvider.autoDispose.family<double?, FleetIdentity>((ref, identity) {
  final batch = ref.watch(_distanceBatchProvider);
  ref.onDispose(() => batch.remove(identity));
  return batch.request(identity);
});

/// Coalesce the mounted rows after a brief scroll pause. Only one request can
/// be in flight, and each key is read at most once for the current page.
class _RowBatch<K extends Object, V extends Object> {
  _RowBatch({required this.load, required this.allowed});
  final Future<Map<K, V>> Function(List<K>) load;
  final Set<K> allowed;
  final _pending = <K>{};
  final _requests = <K, Completer<V?>>{};
  Timer? _timer;
  bool _busy = false;

  Future<V?> request(K identity) {
    if (!allowed.contains(identity)) return Future.value();
    final previous = _requests[identity];
    if (previous != null) return previous.future;
    final value = _requests[identity] = Completer<V?>();
    _pending.add(identity);
    _schedule();
    return value.future;
  }

  void remove(K identity) {
    if (_pending.remove(identity)) _requests.remove(identity)?.complete();
  }

  void _schedule() {
    if (_busy || _pending.isEmpty) return;
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 160), _flush);
  }

  Future<void> _flush() async {
    if (_pending.isEmpty) return;
    _busy = true;
    final ids = _pending.toList(growable: false);
    _pending.clear();
    Map<K, V> values = {};
    try {
      values = await load(ids);
    } catch (_) {
      // Optional row data must never prevent tracking or hide other rows.
    } finally {
      for (final identity in ids) {
        _requests[identity]?.complete(values[identity]);
      }
      _busy = false;
      _schedule();
    }
  }

  void dispose() {
    _timer?.cancel();
    for (final request in _requests.values) {
      if (!request.isCompleted) request.complete();
    }
    _pending.clear();
    _requests.clear();
  }
}

typedef FleetHistoryDay = ({FleetIdentity vehicle, DateTime date});

/// Created only by the visible history sheet. Changing the day cancels the
/// previous read. The directory remains the authority for tracker identity.
final fleetHistoryProvider = FutureProvider.autoDispose
    .family<LiveMapVehicleHistory?, FleetHistoryDay>((ref, query) {
  ref.watch(workspaceDataScopeProvider);
  final user = ref.read(authControllerProvider).user;
  final path = user?.role.fleetListPath;
  final available = ref.watch(fleetListProvider.select((state) =>
      state.results?.entries
          .any((entry) => entry.metricsKey == query.vehicle) ??
      false));
  if (!available ||
      user == null ||
      path == null ||
      !user.access.canAccessPath(user.role, path)) {
    return null;
  }
  final role = switch (user.role) {
    UserRole.superadmin => LiveMapRole.superadmin,
    UserRole.admin || UserRole.team => LiveMapRole.admin,
    UserRole.user || UserRole.subuser => LiveMapRole.user,
    _ => null,
  };
  if (role == null) return null;
  final service = LiveMapVehicleService(
    apiClient: ref.watch(apiClientProvider),
    config: LiveMapRoleConfig.forRole(role).forSession(user),
  );
  ref.onDispose(service.dispose);
  final date = query.date;
  final start = DateTime(date.year, date.month, date.day);
  final now = DateTime.now();
  if (!start.isBefore(now)) return null;
  // Calendar boundaries also work on devices with 23 or 25 hour days.
  final end = DateTime(date.year, date.month, date.day + 1)
      .subtract(const Duration(milliseconds: 1));
  return service.getVehicleHistoryByImei(
      imei: query.vehicle.imei,
      from: start,
      to: end.isBefore(now) ? end : now,
      stopMin: historyStopMinutes,
      // Sampling before motion classification can drop a stationary fix
      // and split a trip into isolated zero-second drives.
      preferExact: true,
      maxPoints: 600);
});

final fleetEventsProvider = Provider.autoDispose
    .family<List<FleetHistoryEvent>, LiveMapVehicleHistory>(
        (ref, history) => FleetHistoryEvent.from(history));

/// One cancellable batch for missing endpoints. Never block a day's timeline
/// on reverse geocoding or launch a request for every sampled GPS point.
final fleetHistoryAddressesProvider = FutureProvider.autoDispose
    .family<Map<FleetPosition, String>, LiveMapVehicleHistory>(
        (ref, history) async {
  final service = ref.watch(_addressServiceProvider);
  final events = ref.watch(fleetEventsProvider(history));
  final points = <FleetPosition>{};
  for (final event in events) {
    for (final place in [event.origin, event.destination]) {
      if (place?.address == null && place?.point != null) {
        points.add(place!.point!);
      }
      if (points.length == 16) break;
    }
    if (points.length == 16) break;
  }
  final result = <FleetPosition, String>{};
  points.removeWhere((p) {
    final cached = service.cached(p);
    if (cached == null) return false;
    result[p] = cached;
    return true;
  });
  if (points.isEmpty) return result;
  final request = ApiReadCancellation();
  ref.onDispose(request.cancel);
  await Future<void>.delayed(const Duration(milliseconds: 300));
  if (request.token.isCancelled) return const {};
  result.addAll(await service.resolve(points.toList(), request));
  return result;
});

class FleetListState {
  const FleetListState(
      {this.search = '',
      this.status = FleetStatus.all,
      this.results,
      this.counts = const {},
      this.scope,
      this.loading = false,
      this.failed = false});
  final String search;
  final FleetStatus status;
  final FleetResults? results;
  final Map<FleetStatus, int> counts;
  final String? scope;
  final bool loading, failed;
  bool get filtered => search.isNotEmpty || status != FleetStatus.all;
}

class FleetListController extends StateNotifier<FleetListState> {
  FleetListController(this._service, {FleetListService? summary})
      : _summary = summary,
        super(const FleetListState());
  final FleetListService? _summary;
  DateTime? _countsAt;

  Future<void> _loadCounts(int generation, FleetResults page) async {
    final scope = page.scope;
    final summary = _summary;
    if (scope == null || summary == null) return;
    if (page.counts.isNotEmpty) {
      _countsAt = DateTime.now();
      return;
    }
    if (state.counts.length >= FleetStatus.values.length - 1 &&
        _countsAt != null &&
        DateTime.now().difference(_countsAt!) < const Duration(seconds: 20)) {
      return;
    }
    summary.cancel();
    try {
      final totals = await summary.counts(state.search, scope);
      if (!mounted ||
          generation != _generation ||
          totals.isEmpty ||
          !identical(state.results, page)) {
        return;
      }
      _countsAt = DateTime.now();
      state = FleetListState(
          search: state.search,
          status: state.status,
          results: page,
          scope: scope,
          counts: {...totals, state.status: page.total});
    } catch (_) {
      // A summary is optional. Keep the authorized directory usable.
    }
  }

  final FleetListService _service;
  Timer? _debounce, _expiry;
  int _generation = 0;
  String? _cursor;
  bool _retryOnReconnect = false;

  void _onReconnect() {
    if (mounted && _retryOnReconnect && state.failed && !state.loading) {
      unawaited(refresh());
    }
  }

  void filter({String? search, FleetStatus? status}) {
    final nextSearch = search?.trim() ?? state.search;
    final nextStatus = status ?? state.status;
    if (state.search == nextSearch && state.status == nextStatus) return;
    _generation++;
    _cursor = null;
    _service.cancel();
    _summary?.cancel();
    _expiry?.cancel();
    _debounce?.cancel();
    state = FleetListState(
        search: nextSearch,
        status: nextStatus,
        loading: true,
        counts: nextSearch == state.search ? state.counts : const {},
        scope: nextSearch == state.search ? state.scope : null);
    if (status != null || nextSearch.isEmpty) {
      unawaited(refresh());
    } else {
      _debounce = Timer(const Duration(milliseconds: 260), refresh);
    }
  }

  Future<void> refresh() => _load(_cursor);
  Future<void> page({required bool previous}) async {
    if (state.loading) return;
    final cursor = previous ? state.results?.previous : state.results?.next;
    if (cursor != null) await _load(cursor);
  }

  Future<void> _load(String? cursor) async {
    _debounce?.cancel();
    _retryOnReconnect = false;
    final generation = ++_generation;
    final before = state;
    FleetListState result(
            {FleetResults? data, bool loading = false, bool failed = false}) =>
        FleetListState(
            search: before.search,
            status: before.status,
            results: data,
            scope: data?.scope ?? (loading ? before.scope : null),
            counts: data == null
                ? (loading ? before.counts : const {})
                : {
                    if (data.scope == before.scope) ...before.counts,
                    ...data.counts,
                    before.status: data.total,
                  },
            loading: loading,
            failed: failed);
    state = result(data: before.results, loading: true);
    try {
      final page = await _service.load(before.search, before.status, cursor);
      if (!mounted || generation != _generation) return;
      _cursor = cursor;
      _expiry?.cancel();
      // Expired service must stop showing telemetry even when a refresh fails.
      final deadlines =
          page.entries.map((entry) => entry.liveUntil).whereType<DateTime>();
      if (deadlines.isNotEmpty) {
        final first = deadlines.reduce((a, b) => a.isBefore(b) ? a : b);
        _expiry = Timer(first.difference(DateTime.now()), () {
          state = result(loading: true);
          unawaited(refresh());
        });
      }
      state = result(data: page);
      unawaited(_loadCounts(generation, page));
    } catch (error) {
      if (!mounted || generation != _generation) return;
      final code = int.tryParse(ErrorMapper.from(error).code ?? '');
      if (cursor != null && code == 409) {
        // Expired server snapshot. Never mix pages from different revisions.
        _cursor = null;
        _expiry?.cancel();
        state = result(loading: true);
        return _load(null);
      }
      if (code == 401 || code == 403 || code == 409) {
        _expiry?.cancel();
        _cursor = null;
        state = result(failed: true);
      } else {
        _retryOnReconnect = isTransientFailure(error);
        state = result(data: before.results, failed: true);
      }
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _expiry?.cancel();
    _summary?.dispose();
    _service.dispose();
    super.dispose();
  }
}
