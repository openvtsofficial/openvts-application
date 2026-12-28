import '../../../shared/models/vehicle_summary.dart';
import '../../../shared/utils/live_vehicle_presentation.dart';

enum FleetStatus {
  all('all'),
  running('running'),
  idle('idle'),
  stopped('stop'),
  inactive('inactive'),
  noData('no_data'),
  licenseBlocked('license_blocked'),
  restricted(null);

  const FleetStatus(this.query);
  final String? query;
}

typedef FleetPosition = ({double lat, double lng});

String? fleetAddressText(Object? value) {
  if (value is! String) return null;
  final text = value.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (const {'', '-', '--', 'null', 'n/a', 'address unavailable'}
      .contains(text.toLowerCase())) {
    return null;
  }
  return text;
}

typedef FleetIdentity = ({
  String id,
  String imei,
  int binding,
  int service,
  String scope,
});

/// Directory rows are independent of the map camera and its marker budget.
class FleetEntry {
  FleetEntry._({
    required this.id,
    required this.title,
    required this.name,
    required this.type,
    required this.status,
    required this.lastUpdate,
    required this.speed,
    required this.ignition,
    required this.position,
    required this.liveUntil,
    required this.metricsKey,
    required this.hasTracker,
    this.address,
    this.groups = const [],
    this.odometerKm,
    this.satellites,
    this.demoDistance,
    this.expiry,
  });

  final String id, title, name, type;
  final FleetStatus status;
  final DateTime? lastUpdate, liveUntil, expiry;
  final double? speed, demoDistance;
  final bool? ignition;
  final FleetPosition? position;
  final String? address;
  FleetPosition? get addressLookup =>
      address == null && metricsKey != null && canTrack ? position : null;
  final FleetIdentity? metricsKey;
  final bool hasTracker;
  final List<String> groups;
  final double? odometerKm;
  final int? satellites;

  bool get restricted =>
      status == FleetStatus.licenseBlocked || status == FleetStatus.restricted;
  bool get canTrack => hasTracker && !restricted;

  factory FleetEntry.fromDirectory(
      Map<String, dynamic> row, String scope, DateTime now) {
    final id = '${row['vehicleId'] ?? row['id']}';
    final imei = '${row['imei'] ?? ''}'.trim();
    final service = row['service'] as Map;
    final raw = row['state'] as Map?;
    final until = _time(raw?['serviceLiveUntil']);
    final license =
        row['isLicenseBlocked'] == true || row['licenseBlocked'] == true;
    final blocked = license ||
        row['canViewLive'] != true ||
        service['liveAllowed'] == false ||
        (until != null && !until.isAfter(now));
    // Do not retain masked telemetry or state for an earlier tracker binding.
    final canReadLocation = !blocked &&
        imei.isNotEmpty &&
        (raw == null || raw['bindingVersion'] == row['bindingVersion']);
    final state = canReadLocation ? raw : null;
    final received = _time(state?['serverTime']);
    final speed = _number(state?['speedKph']);
    final ignition =
        state?['ignition'] is bool ? state!['ignition'] as bool : null;
    final status = _status(
      license: license,
      blocked: blocked,
      received: received,
      now: now,
      speed: speed,
      ignition: ignition,
      status: state?['status'],
    );
    final location = canReadLocation ? (state ?? row) : null;
    final lat = _number(location?['latitude']);
    final lng = _number(location?['longitude']);
    final satelliteCount = _number(state?['satellites']);
    final odometer = _number(state?['odometer']);
    final groups = row['groups'];
    final names = [row['vehicleName'], row['name'], row['vin']]
        .map((e) => '${e ?? ''}'.trim());
    final title = [
      row['vehicleNumber'],
      row['plateNumber'],
      ...names,
      imei,
      '#$id'
    ].map((e) => '${e ?? ''}'.trim()).firstWhere((e) => e.isNotEmpty);
    return FleetEntry._(
      id: id,
      title: title,
      name:
          names.firstWhere((s) => s.isNotEmpty && s != title, orElse: () => ''),
      type: '${row['vehicleTypeSlug'] ?? ''}',
      groups: groups is List && !blocked
          ? groups
              .whereType<Map>()
              .map((g) => g['name'])
              .whereType<String>()
              .map((name) => name.trim())
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList(growable: false)
          : const [],
      odometerKm: odometer != null && odometer >= 0 ? odometer : null,
      satellites: satelliteCount != null &&
              satelliteCount >= 0 &&
              satelliteCount % 1 == 0
          ? satelliteCount.toInt()
          : null,
      status: status,
      speed: speed,
      ignition: ignition,
      lastUpdate: received,
      liveUntil: blocked ? null : until,
      expiry:
          _time(service['secondaryExpiry']) ?? _time(service['primaryExpiry']),
      position: _position(lat, lng),
      address: canReadLocation ? _address(state) ?? _address(row) : null,
      hasTracker: imei.isNotEmpty,
      metricsKey: blocked || imei.isEmpty
          ? null
          : (
              id: id,
              imei: imei,
              binding: row['bindingVersion'] as int,
              service: row['serviceRevision'] as int,
              scope: scope
            ),
    );
  }

  factory FleetEntry.demo(VehicleSummary v, DateTime now) {
    final blocked = v.licenseBlocked || v.serviceBlocked;
    final received = v.serverTime ?? v.updatedAt;
    return FleetEntry._(
      id: v.id,
      title: v.plateNumber.isEmpty ? v.name : v.plateNumber,
      name: v.plateNumber.isEmpty || v.name == v.plateNumber ? '' : v.name,
      type: v.vehicleTypeSlug ?? '',
      status: _status(
          license: v.licenseBlocked,
          blocked: blocked,
          received: received,
          now: now,
          speed: v.speed,
          ignition: v.ignition,
          status: v.status),
      lastUpdate: blocked ? null : received,
      speed: blocked ? null : v.speed,
      ignition: blocked ? null : v.ignition,
      position: !blocked && v.hasValidLocation
          ? _position(v.latitude, v.longitude)
          : null,
      liveUntil: null,
      hasTracker: v.imei.isNotEmpty || v.hasValidLocation,
      odometerKm: blocked ? null : v.odometerKm,
      satellites: blocked ? null : v.satellites,
      metricsKey: null,
      demoDistance: blocked ? null : v.distanceKm,
    );
  }

  static FleetStatus _status(
      {required bool license,
      required bool blocked,
      required DateTime? received,
      required DateTime now,
      required double? speed,
      required bool? ignition,
      required Object? status}) {
    if (license) return FleetStatus.licenseBlocked;
    if (blocked) return FleetStatus.restricted;
    if (received == null) return FleetStatus.noData;
    final age = now.difference(received);
    if (age >= liveVehicleInactiveThreshold) return FleetStatus.inactive;
    if (age >= liveVehicleStaleThreshold && status == 'running') {
      return FleetStatus.stopped;
    }
    if (ignition == true &&
        (speed ?? 0) <= liveVehicleRunningSpeedThreshold &&
        age < liveVehicleStaleThreshold) {
      return FleetStatus.idle;
    }
    return switch (status) {
      'running' => FleetStatus.running,
      'stop' || 'stopped' => FleetStatus.stopped,
      _ => FleetStatus.inactive,
    };
  }

  static DateTime? _time(dynamic value) =>
      value is String ? DateTime.tryParse(value) : null;
  static String? _address(Map? source) {
    if (source == null) return null;
    for (final field in const [
      'address',
      'formattedAddress',
      'currentAddress',
      'locationAddress',
      'displayAddress',
      'fullAddress'
    ]) {
      final value = fleetAddressText(source[field]);
      if (value != null) return value;
    }
    return null;
  }

  static double? _number(dynamic value) =>
      value is num && value.isFinite ? value.toDouble() : null;
  static FleetPosition? _position(double? lat, double? lng) => lat != null &&
          lng != null &&
          lat.abs() <= 90 &&
          lng.abs() <= 180 &&
          (lat != 0 || lng != 0)
      ? (lat: lat, lng: lng)
      : null;
}

class FleetResults {
  const FleetResults(
      this.entries, this.total, this.start, this.previous, this.next,
      {this.scope, this.counts = const {}});
  final String? scope;
  final Map<FleetStatus, int> counts;
  final List<FleetEntry> entries;
  final int total, start;
  final String? previous, next;
}
