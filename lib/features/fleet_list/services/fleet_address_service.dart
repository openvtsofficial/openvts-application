import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/api_options.dart';
import '../models/fleet_entry.dart';

/// Only OpenVTS receives the coordinates. Its configured geocoder owns the
/// address, language, and precision. Keep the cache local to this workspace.
class FleetAddressService {
  FleetAddressService(this._api);

  final ApiClient _api;
  final _cache = <FleetPosition, ({String text, DateTime expires})>{};

  String? cached(FleetPosition point) {
    final hit = _cache[point];
    if (hit == null) return null;
    if (hit.expires.isAfter(DateTime.now())) return hit.text;
    _cache.remove(point);
    return null;
  }

  Future<Map<FleetPosition, String>> resolve(
      List<FleetPosition> points, ApiReadCancellation request) async {
    if (points.isEmpty || _api.isDemoMode) return const {};
    final Map<FleetPosition, String> results;
    if (points.length == 1) {
      final point = points.single;
      final response = await _api.get<String?>(
        ApiEndpoints.reverseGeocode,
        queryParameters: _point(point),
        options: normalReadOptions(),
        cancelToken: request.token,
        parser: (data) => fleetAddressText(_payload(data)?['address']),
      );
      results = {if (response.data case final address?) point: address};
    } else {
      final response = await _api.post<Map<FleetPosition, String>>(
        ApiEndpoints.reverseGeocodeBulk,
        data: {'points': points.map(_point).toList(growable: false)},
        options: normalReadOptions(),
        cancelToken: request.token,
        parser: (data) => _match(points, _payload(data)?['items']),
      );
      results = response.data;
    }
    if (request.token.isCancelled) return const {};
    final expires = DateTime.now().add(const Duration(minutes: 10));
    for (final entry in results.entries) {
      _cache[entry.key] = (text: entry.value, expires: expires);
      if (_cache.length > 512) _cache.remove(_cache.keys.first);
    }
    return results;
  }

  static Map<String, double> _point(FleetPosition point) =>
      {'lat': point.lat, 'lng': point.lng};

  static Map? _payload(dynamic data) {
    if (data is! Map) return null;
    return data['data'] is Map ? data['data'] as Map : data;
  }

  // The server truncates decimal strings towards zero. Multiplying the
  // original double first can move coordinates such as 77.21 into another cell.
  static double _truncate(double value, int digits) {
    final parts = value.toString().split('e');
    final exponent = parts.length == 2 ? int.parse(parts.last) : 0;
    final shifted = double.parse('${parts.first}e${exponent + digits}');
    return shifted.truncate() / (digits == 2 ? 100 : 1000);
  }

  /// Bulk replies are unordered and contain one entry per distinct cell,
  /// including empty results. Match the complete set at either server precision.
  static Map<FleetPosition, String> _match(
      List<FleetPosition> points, dynamic items) {
    if (items is! List || items.length > points.length) return const {};
    final cells = <FleetPosition, String?>{};
    for (final item in items.whereType<Map>()) {
      final lat = item['lat'];
      final lng = item['lng'];
      if (lat is! num || lng is! num || !lat.isFinite || !lng.isFinite) {
        continue;
      }
      cells[(lat: lat.toDouble(), lng: lng.toDouble())] =
          fleetAddressText(item['address']);
    }
    for (final digits in [3, 2]) {
      final keys = {
        for (final point in points)
          point: (
            lat: _truncate(point.lat, digits),
            lng: _truncate(point.lng, digits)
          )
      };
      if (keys.values.toSet().length == cells.length &&
          keys.values.every(cells.containsKey)) {
        return {
          for (final entry in keys.entries)
            if (cells[entry.value] case final address?) entry.key: address
        };
      }
    }
    // A partial or unrecognized reply must never attach a nearby address.
    return {
      for (final point in points)
        if (cells[point] case final address?) point: address
    };
  }
}
