import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../live_map/models/live_map_role_config.dart';
import '../../live_map/services/live_map_fleet_service.dart';
import '../../live_map/services/live_map_vehicle_service.dart';
import '../models/fleet_entry.dart';

/// One directory request per action. Opening List never starts a map, socket
/// subscription or a history query for each vehicle.
class FleetListService {
  FleetListService(ApiClient api, {required bool demo, int pageSize = 100})
      : _pageSize = pageSize,
        _fleet = LiveMapFleetService(api),
        _demo = demo
            ? LiveMapVehicleService(
                apiClient: api, config: LiveMapRoleConfig.demo())
            : null;

  final LiveMapFleetService _fleet;
  final int _pageSize;
  final LiveMapVehicleService? _demo;
  ApiReadCancellation? _request;

  void cancel() => _request?.cancel();
  void dispose() {
    cancel();
    _demo?.dispose();
  }

  Future<FleetResults> load(
      String search, FleetStatus status, String? cursor) async {
    cancel();
    final token = (_request = ApiReadCancellation()).token;
    final demo = _demo;
    if (demo != null) {
      final fleet = await demo.getMapTelemetry(cancelToken: token);
      final now = DateTime.now();
      final matching = fleet.vehicles
          .map((v) => FleetEntry.demo(v, now))
          .where((entry) => '${entry.title} ${entry.name}'
              .toLowerCase()
              .contains(search.toLowerCase()))
          .toList(growable: false);
      final results = matching
          .where((entry) => status == FleetStatus.all || entry.status == status)
          .toList();
      return FleetResults(results.take(_pageSize).toList(growable: false),
          results.length, 0, null, null,
          counts: {
            for (final tab in FleetStatus.values)
              tab: tab == FleetStatus.all
                  ? matching.length
                  : matching.where((e) => e.status == tab).length
          });
    }
    final page = await _fleet.directory(
        limit: _pageSize,
        cancelToken: token,
        search: search,
        status: status.query!,
        cursor: cursor);
    final now = DateTime.now();
    final entries = page.rows
        .map((row) => FleetEntry.fromDirectory(row, page.scopeRevision, now))
        .toList(growable: false);
    final complete = status == FleetStatus.all &&
        page.total == entries.length &&
        page.start == 0 &&
        page.nextCursor == null &&
        page.previousCursor == null;
    final totals = <FleetStatus, int>{};
    if (complete) {
      // Same overlapping buckets as v2 summary. Use only a complete,
      // authorized directory, never page-local counts for larger fleets.
      for (final tab in FleetStatus.values) {
        if (tab.query != null) totals[tab] = 0;
      }
      totals[FleetStatus.all] = entries.length;
      void count(FleetStatus tab) => totals[tab] = totals[tab]! + 1;
      for (var index = 0; index < entries.length; index++) {
        final entry = entries[index];
        if (entry.status == FleetStatus.licenseBlocked) {
          count(FleetStatus.licenseBlocked);
        }
        if (entry.lastUpdate == null) count(FleetStatus.noData);
        if (entry.status == FleetStatus.idle) count(FleetStatus.idle);
        final raw = page.rows[index]['state'] as Map?;
        count(switch (entry.lastUpdate == null ? null : raw?['status']) {
          'running' => FleetStatus.running,
          'stop' => FleetStatus.stopped,
          _ => FleetStatus.inactive,
        });
      }
    }
    return FleetResults(
      entries,
      page.total,
      page.start,
      page.previousCursor,
      page.nextCursor,
      scope: page.scopeRevision,
      counts: totals,
    );
  }

  Future<Map<FleetStatus, int>> counts(String search, String scope) async {
    final data = await _fleet.get(ApiEndpoints.fleetSummary,
        cancelToken: (_request = ApiReadCancellation()).token,
        query: {if (search.isNotEmpty) 'search': search});
    if (data['scopeRevision'] != scope) return const {};
    // Top-level totals follow the directory filter. The nested counts in v2
    // describe the entire account even when a search term was supplied.
    final fallback = search.isEmpty && data['counts'] is Map
        ? data['counts'] as Map
        : const {};
    final totals = <FleetStatus, int>{};
    for (final tab in FleetStatus.values) {
      final key = tab.query;
      if (key == null) continue;
      final value = data[key] ?? fallback[key];
      if (value is int && value >= 0) totals[tab] = value;
    }
    return totals;
  }

  /// Metrics are scoped to the device's calendar day. The directory's raw
  /// distance counter may instead use the owner's time zone.
  Future<Map<FleetIdentity, double>> distances(
      List<FleetIdentity> vehicles) async {
    if (vehicles.isEmpty) return const {};
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final day = start.toIso8601String().split('T').first;
    final byId = {for (final vehicle in vehicles) vehicle.id: vehicle};
    final response = await _fleet.get(
      ApiEndpoints.fleetMetrics,
      cancelToken: (_request = ApiReadCancellation()).token,
      query: {
        'ids': byId.keys.join(','),
        'dayKey': day,
        'dayStart': start.toUtc().toIso8601String(),
      },
    );
    final rows = response['rows'];
    if (rows is! List ||
        rows.length > byId.length ||
        !DateTime.now().toIso8601String().startsWith(day)) {
      return const {};
    }
    final distances = <FleetIdentity, double>{};
    for (final metric in rows.whereType<Map>()) {
      final identity = byId['${metric['vehicleId']}'];
      final telemetry = metric['telemetry'];
      if (identity == null ||
          response['scopeRevision'] != identity.scope ||
          metric['imei'] != identity.imei ||
          metric['bindingVersion'] != identity.binding ||
          metric['serviceRevision'] != identity.service ||
          metric['metricsAvailable'] != true ||
          telemetry is! Map ||
          (telemetry['browserDayKey'] != null &&
              telemetry['browserDayKey'] != day)) {
        continue;
      }
      final distance = telemetry['distanceToday'];
      if (distance is num && distance.isFinite && distance >= 0) {
        distances[identity] = distance.toDouble();
      }
    }
    return distances;
  }
}
