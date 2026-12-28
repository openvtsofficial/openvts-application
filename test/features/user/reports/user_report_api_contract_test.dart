import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/features/user/controllers/user_report_controller.dart';
import 'package:open_vts/features/user/models/user_report_model.dart';
import 'package:open_vts/features/user/services/user_report_service.dart';

class _Adapter implements HttpClientAdapter {
  final sent = <RequestOptions>[];
  final job = <String, dynamic>{
    'id': 'job_1',
    'createdAt': '2026-08-02T02:30:00Z',
    'reportKey': 'r01',
    'status': 'COMPLETED',
    'rowCount': 5
  };
  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    sent.add(options);
    final path = options.uri.path;
    if (path.endsWith('/download') || path.endsWith('/export')) {
      return ResponseBody.fromString('file', 200, headers: {
        'content-type': ['application/octet-stream']
      });
    }
    final data = switch (path) {
      '/user/reports/jobs/r01' => job,
      '/user/reports/jobs' => {
          'jobs': [
            job,
            {...job, 'reportKey': 'r02', 'id': 'denied'},
            {...job, 'reportKey': 'distance', 'id': 'retired'}
          ],
          'nextCursor': '201',
          'active': null
        },
      '/user/reports/jobs/job_1' =>
        options.method == 'DELETE' ? {'deleted': true} : job,
      '/user/reports/jobs/job_1/rows' => {
          'rows': [
            {'vehicleId': 4, 'date': '2026-08-01'}
          ],
          'meta': {'nextCursor': '5', 'hasMore': true}
        },
      '/user/reports/jobs/job_1/cancel' => {...job, 'status': 'CANCELLING'},
      '/user/reports/jobs/job_1/journey' => {'paths': []},
      '/user/reports/options' => {'vehicles': [], 'groups': []},
      '/user/reports/options/landmarks' ||
      '/user/reports/options/users' ||
      '/user/reports/options/sensors' =>
        {'items': []},
      _ => throw StateError('Unexpected endpoint $path'),
    };
    return ResponseBody.fromString(
        jsonEncode({
          'success': true,
          'data': {'action': true, 'data': data}
        }),
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType]
        });
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _Adapter adapter;
  late UserReportController controller;
  const scope = {'mode': 'single', 'vehicleId': '4'};
  final input = ReportInput(
      report: UserReportKey.r01,
      scope: scope,
      start: DateTime(2026, 8),
      end: DateTime(2026, 8, 2));
  setUp(() {
    adapter = _Adapter();
    final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'))
      ..httpClientAdapter = adapter;
    controller = UserReportController(
        UserReportService(ApiClient(dio)),
        [
          UserReportKey.r01,
          UserReportKey.r03,
          UserReportKey.r06,
          UserReportKey.r11
        ],
        zone: () async => 'Asia/Kolkata');
  });
  tearDown(() => controller.dispose());
  test('create, resume, page, journey and remove use saved job endpoints',
      () async {
    final job = await controller.create(input);
    expect(adapter.sent.single.method, 'POST');
    expect(adapter.sent.single.data, {
      'vehicleScope': scope,
      'timeZone': 'Asia/Kolkata',
      'filters': {},
      'dateRange': {
        'mode': 'dateOnly',
        'startDate': '2026-08-01',
        'endDate': '2026-08-02'
      }
    });
    expect(job.done, isTrue);
    final (list, next) = await controller.saved(before: '400');
    expect(adapter.sent.last.queryParameters, {'before': '400'});
    expect(list.single.id, job.id);
    expect(next, '201');
    expect((await controller.refresh(job)).id, job.id);
    final page = await controller.rows(job, after: '3');
    expect(adapter.sent.last.queryParameters, {'after': '3'});
    expect(page.next, '5');
    await controller.journey(job, journeyQuery(job.key, page.rows.single)!);
    expect(adapter.sent.last.queryParameters,
        {'vehicleId': 4, 'date': '2026-08-01'});
    await controller.remove(job);
    expect(adapter.sent.last.method, 'DELETE');
    expect(
        (await controller.refresh(
                ReportJob.parse({...adapter.job, 'status': 'RUNNING'}),
                cancel: true))
            .status,
        'CANCELLING');
    expect(adapter.sent.last.method, 'POST');
  });
  test('file responses bypass JSON envelopes and keep format and method',
      () async {
    final job = await controller.create(input);
    for (final file in ReportFile.values) {
      final bytes =
          await controller.export(job, file).expand((part) => part).toList();
      expect(utf8.decode(bytes), 'file');
      final req = adapter.sent.last;
      if (file == ReportFile.csv || file == ReportFile.jsonl) {
        expect(req.method, 'GET');
        expect(req.queryParameters, {'format': file.name});
      } else {
        expect(req.method, 'POST');
        expect(req.data['format'], file.name);
      }
    }
  });
  test('permission guard and sensor, landmark and activity options', () async {
    expect(() => controller.options(UserReportKey.r02), throwsStateError);
    expect(adapter.sent, isEmpty);
    await controller.options(UserReportKey.r01);
    await controller.lookup(UserReportKey.r03, 'yard');
    expect(adapter.sent.last.queryParameters['q'], 'yard');
    await controller.lookup(UserReportKey.r11, 'fleet', after: '25');
    expect(adapter.sent.last.queryParameters['after'], '25');
    await controller.lookup(UserReportKey.r06, 'fuel', scope: scope);
    expect(adapter.sent.last.data, {'vehicleScope': scope, 'q': 'fuel'});
    expect(adapter.sent.last.method, 'POST');
    controller.dispose();
    expect(controller.create(input), throwsStateError);
  });
}
