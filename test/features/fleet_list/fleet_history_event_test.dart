import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/features/fleet_list/models/fleet_entry.dart';
import 'package:open_vts/features/fleet_list/models/fleet_history_event.dart';
import 'package:open_vts/features/live_map/services/live_map_vehicle_service.dart';
import 'package:open_vts/features/superadmin/models/superadmin_vehicle_history_model.dart';
import 'package:open_vts/features/superadmin/services/superadmin_vehicle_service.dart';

void main() {
  final parser = SuperadminVehicleService(ApiClient(Dio()));
  final start = DateTime.utc(2026, 12, 30, 8);
  DateTime at(int seconds) => start.add(Duration(seconds: seconds));
  Map<String, dynamic> segment(String type, int offset, int seconds,
          {bool split = false}) =>
      {
        'type': type,
        'startTime': at(offset).toIso8601String(),
        'durationSec': seconds,
        if (split) 'breakBefore': true,
      };

  List<FleetHistoryEvent> timeline(List<Map<String, dynamic>> segments,
      {List<Map<String, dynamic>> points = const [], int minimum = 3}) {
    final request = SuperadminVehicleHistoryRequest(
        vehicle: VehicleSummaryShim.forImei('123456789012345'),
        from: start,
        to: start.add(const Duration(days: 1)),
        stopMinutes: minimum);
    final history = parser.parseVehicleHistoryPayload(
        {'segments': segments, 'points': points}, request);
    return FleetHistoryEvent.from(history);
  }

  test('out-of-order drives join across short pauses with measured metrics',
      () {
    final rows = timeline([
      {
        ...segment('drive', 179, 240),
        'endIndex': 1,
        'distanceKm': 3.0,
        'avgSpeedKph': 45,
        'maxSpeedKph': 59
      },
      segment('stop', 120, 59),
      {
        ...segment('running', 0, 120),
        'startIndex': 0,
        'distanceKm': 1.0,
        'avgSpeedKph': 30,
        'maxSpeedKph': 61
      },
    ], points: [
      {'latitude': 19, 'longitude': 74, 'address': 'Depot'},
      {'latitude': 19.1, 'longitude': 74, 'address': 'Gate'},
    ]);
    final drive = rows.single;
    expect(drive.status, FleetStatus.running);
    expect(drive.start, at(0));
    expect(drive.end, at(419));
    expect(drive.origin.address, 'Depot');
    expect(drive.destination?.address, 'Gate');
    expect(drive.duration, 360);
    expect(drive.distance, 4);
    expect(drive.speed, 40);
    expect(drive.peak, 61);
  });

  test('three-minute stops divide runs, shorter idle and stop fragments do not',
      () {
    final rows = timeline([
      segment('stop', 0, 180),
      segment('drive', 180, 60),
      segment('idle', 240, 179),
      segment('drive', 419, 30),
      segment('drive', 449, 30),
      segment('stop', 479, 180),
      segment('drive', 659, 90),
      segment('stop', 749, 180),
    ]);
    expect(rows.map((r) => r.status), [
      FleetStatus.stopped,
      FleetStatus.running,
      FleetStatus.stopped,
      FleetStatus.running,
      FleetStatus.stopped
    ]);
    expect(rows[1].duration, 90);
    expect(rows[3].duration, 120);
    expect(rows[3].distance, isNull);
    expect(rows[3].speed, isNull);
    expect(rows[3].peak, isNull);
  });

  test('a real stop sharing a single GPS index and a qualifying idle survive',
      () {
    final rows = timeline([
      segment('drive', 0, 100),
      {...segment('stop', 100, 600), 'startIndex': 0, 'endIndex': 0},
      segment('drive', 700, 200),
      segment('idle', 900, 250),
    ]);
    expect(rows.map((r) => r.status), [
      FleetStatus.idle,
      FleetStatus.running,
      FleetStatus.stopped,
      FleetStatus.running
    ]);
    expect(rows[2].end, at(700));
  });

  for (final split in ['segment', 'point', 'hidden stop', 'missing readings']) {
    test('preserves a $split break without inventing a drive or stop', () {
      final later = split == 'missing readings' ? 900 : 150;
      final rows = timeline([
        segment('drive', 0, 120),
        if (split == 'hidden stop') segment('stop', 120, 30, split: true),
        {
          ...segment('drive', later, 60, split: split == 'segment'),
          if (split == 'point') 'startIndex': 0
        },
        segment('drive', later + 60, 60),
      ], points: [
        {'latitude': 19, 'longitude': 74, 'breakBefore': true},
      ]);
      expect(rows.map((r) => r.status),
          [FleetStatus.running, FleetStatus.noData, FleetStatus.running]);
      expect(rows.first.duration, 120);
      expect(rows[1].start, at(120));
      expect(rows[1].end, at(later));
      expect(rows[1].duration, later - 120);
      expect(rows[1].distance, isNull);
    });
  }

  test(
      'a known four-minute pause under a five-minute filter is not a GPS outage',
      () {
    final drive = timeline([
      segment('drive', 0, 60),
      segment('stop', 60, 240),
      segment('drive', 300, 60),
    ], minimum: 5)
        .single;
    expect(drive.duration, 120);
  });
}
