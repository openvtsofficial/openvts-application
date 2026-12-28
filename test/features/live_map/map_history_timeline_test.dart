import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/features/live_map/models/map_history_export.dart';
import 'package:open_vts/features/live_map/models/map_history_timeline.dart';
import 'package:open_vts/features/live_map/services/live_map_vehicle_service.dart';
import 'package:open_vts/features/superadmin/models/superadmin_vehicle_history_model.dart';
import 'package:open_vts/features/superadmin/services/superadmin_vehicle_service.dart';

void main() {
  test('three complete minutes are required even if duration is rounded', () {
    final start = DateTime(2026, 1, 1);
    expect(
        qualifiesHistoryStop(
            180, start, start.add(const Duration(milliseconds: 179999))),
        isFalse);
    expect(
        qualifiesHistoryStop(180, start, start.add(const Duration(minutes: 3))),
        isTrue);
    expect(qualifiesHistoryStop(120, null, null, minutes: 1), isFalse);
    expect(qualifiesHistoryStop(180, null, null, minutes: 5), isFalse);
  });
  test('Map day ranges handle today, leap day and year changes', () {
    final now = DateTime(2026, 1, 1, 12, 45);
    expect(historyDay(now, now), (from: DateTime(2026), to: now));
    expect(historyDay(DateTime(2025, 12, 31), now).to,
        DateTime(2025, 12, 31, 23, 59, 59, 999));
    expect(historyDay(DateTime(2024, 2, 29), now).to,
        DateTime(2024, 2, 29, 23, 59, 59, 999));
  });

  final req = SuperadminVehicleHistoryRequest(
      vehicle: VehicleSummaryShim.forImei('123456789012345'),
      from: DateTime(2026),
      to: DateTime(2026, 1, 2),
      stopMinutes: 5);
  final start = DateTime.utc(2026, 1, 1, 9);
  final history =
      SuperadminVehicleService(ApiClient(Dio())).parseVehicleHistoryPayload({
    'points': [
      for (int i = 0; i < 5; i++)
        {
          'eventTime': start.add(Duration(minutes: i)).toIso8601String(),
          'serverTime': start.add(Duration(minutes: i + 2)).toIso8601String(),
          'latitude': 24.0 + i * .1,
          'longitude': 78.9,
          'breakBefore': i == 3,
          'protocol': 'GPS',
        }
    ],
    'segments': [
      for (int i = 0; i < 4; i++)
        {
          'id': '$i',
          'startIndex': i,
          'endIndex': i + 1,
          'breakBefore': i == 3,
          'type': i == 2 ? 'stop' : 'drive',
          'durationSec': i == 0 ? 120 : 60,
          'distanceKm': 1.5,
          'avgSpeedKph': i == 0 ? 20 : 50,
          'maxSpeedKph': 60,
        }
    ],
    'analytics': {
      'totalDistanceKm': 4.5,
      'qualification': {'status': 'PROVISIONAL'},
      'durationSource': 'sampled_estimate'
    },
  }, req);
  final timeline = MapHistoryTimeline(history);
  test('web effective clock, weighted drives and GPS breaks survive parsing',
      () {
    expect(timeline.rows.first.start!.isAtSameMomentAs(start), isTrue);
    expect(timeline.rows.map((r) => r.id),
        ['start', 'running-0-2', 'running-3-4', 'end']);
    expect(timeline.rows[1].average, 30);
    expect(timeline.rows[1].km, 3);
    expect(timeline.rows[1].seconds, 180);
    expect(historyLegs(history).map((leg) => leg.length), [3, 2]);
    expect(history.analytics.provisional, isTrue);
    expect(history.analytics.sampledDuration, isTrue);
  });

  test('local day downloads retain metric status, threshold and separate legs',
      () {
    String file(String format) =>
        utf8.decode(mapHistoryExport(timeline, req, format));
    final payload = jsonDecode(file('json'));
    expect(payload['rawData']['points'][0]['protocol'], 'GPS');
    expect(payload['accumulatedData']['segments'], hasLength(3));
    expect(payload['accumulatedData']['analytics']['qualification']['status'],
        'PROVISIONAL');
    expect(file('csv'), contains('Raw Data'));
    expect(file('csv'), contains('PROVISIONAL'));
    expect('<LineString>'.allMatches(file('kml')), hasLength(2));
  });
}
