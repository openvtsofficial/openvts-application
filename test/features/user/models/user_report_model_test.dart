import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/user/models/user_report_model.dart';

void main() {
  const single = {'mode': 'single', 'vehicleId': '12'};
  final date = DateTime(2026, 9, 1);
  ReportInput form(UserReportKey k,
          {Json? scope = single, Json filters = const {}, DateTime? end}) =>
      ReportInput(
          report: k,
          scope: scope,
          start: date,
          end: end ?? date,
          filters: filters);
  test('catalog and form permit all 13 current report requests', () {
    expect(UserReportKey.values.map((k) => k.name).toSet(), reportKeys);
    expect(reportKeys.length, 13);
    expect(UserReportKey.parse('distance'), isNull);
    for (final key in UserReportKey.values) {
      final input = form(key,
          scope: key == UserReportKey.r11 ? null : single,
          filters: switch (key) {
            UserReportKey.r03 => {
                'landmarkKeys': ['POI:11'],
                'poiRadius': 100
              },
            UserReportKey.r04 || UserReportKey.r10 => {'speedLimit': 80},
            UserReportKey.r06 => {
                'selections': [
                  {
                    'id': 1,
                    'updatedAt': '2026-09-01T02:00:00Z',
                    'low': 0,
                    'high': 90
                  }
                ]
              },
            UserReportKey.r09 => {
                for (final q in ReportInput.qualityLimits.entries)
                  q.key: q.value.$1
              },
            UserReportKey.r11 => {
                'userScope': {'mode': 'self'}
              },
            _ => {},
          });
      expect(input.valid, true, reason: key.name);
      final body = input.payload('Asia/Kolkata');
      expect(body.containsKey('vehicleScope'), key != UserReportKey.r11);
      expect(body['dateRange']['startDate'], '2026-09-01');
    }
  });
  test('logs cannot span vehicles or dates, invalid filters fail before POST',
      () {
    expect(form(UserReportKey.r08, scope: {'mode': 'all'}).valid, false);
    expect(form(UserReportKey.r08, end: DateTime(2026, 9, 2)).valid, false);
    expect(form(UserReportKey.r03).valid, false);
    expect(form(UserReportKey.r04, filters: {'speedLimit': -2}).valid, false);
    expect(
        form(UserReportKey.r10, filters: {'speedLimit': 250.5}).valid, false);
    expect(
        form(UserReportKey.r06, filters: {
          'selections': [
            {'id': 3, 'updatedAt': '2026-09-01', 'low': 40, 'high': 30}
          ]
        }).valid,
        false);
    expect(
        form(UserReportKey.r11, filters: {
          'userScope': {'mode': 'all'}
        }).valid,
        false);
    expect(
        form(UserReportKey.r01,
            filters: {'dailyStart': '07:00', 'dailyEnd': '07:00'}).valid,
        false);
  });
  test('trip specific journey requires its ID and rolling cursors advance', () {
    final row = {'vehicleId': 77, 'date': '2026-09-01', 'tripId': 't1'};
    expect(journeyQuery(UserReportKey.r02, row), row);
    expect(journeyQuery(UserReportKey.r03, row), isNull);
    expect(journeyQuery(UserReportKey.r10, row), isNull);
    expect(
        () => ReportPage.parse({
              'rows': [],
              'meta': {'hasMore': true, 'nextCursor': '4'}
            }, after: '4'),
        throwsFormatException);
    expect(
        () => ReportJob.parse({
              'id': '../other',
              'reportKey': 'r01',
              'status': 'COMPLETED',
              'createdAt': '2026-09-01'
            }),
        throwsFormatException);
  });
}
