import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/api_options.dart';
import '../models/user_report_model.dart';

class UserReportService {
  UserReportService(this._client);
  final ApiClient _client;
  final _scope = ApiReadCancellation();

  void dispose() => _scope.cancel();

  Future<T> _read<T>(String endpoint, T Function(dynamic) parse,
          {Json? query, ApiReadCancellation? stop}) async =>
      (await _client.get<T>(endpoint,
              queryParameters: query,
              parser: parse,
              options: normalReadOptions(),
              cancelToken: (stop ?? _scope).token))
          .data;

  Future<Json> options({String? groupId}) =>
      _read(ApiEndpoints.user.reportOptions, object, query: {
        if (groupId != null) 'groupId': groupId,
      });

  Future<Json> lookup(UserReportKey key, String search,
      {Json? scope, String? after, ApiReadCancellation? stop}) async {
    final query = {'q': search, if (after != null) 'after': after};
    if (key == UserReportKey.r06 && scope != null) {
      return (await _client.post<Json>(ApiEndpoints.user.reportSensors,
              data: {'vehicleScope': scope, 'q': search},
              parser: object,
              options: normalReadOptions(),
              cancelToken: (stop ?? _scope).token))
          .data;
    }
    final endpoint = switch (key) {
      UserReportKey.r03 => ApiEndpoints.user.reportLandmarks,
      UserReportKey.r11 => ApiEndpoints.user.reportUsers,
      _ => throw ArgumentError('Invalid report lookup'),
    };
    return _read(endpoint, object, query: query, stop: stop);
  }

  Future<ReportJob> create(ReportInput input, String zone) async {
    final response = await _client.post<ReportJob>(
        ApiEndpoints.user.reportJob(input.report.name),
        data: input.payload(zone),
        options: reportGenerateOptions(),
        parser: ReportJob.parse,
        cancelToken: _scope.token);
    if (response.data.key != input.report) {
      throw const FormatException('Unexpected report');
    }
    return response.data;
  }

  Future<Json> saved({String? before}) =>
      _read(ApiEndpoints.user.reportJobs, object,
          query: {if (before != null) 'before': before});

  Future<ReportJob> status(String id) =>
      _read(ApiEndpoints.user.reportJob(id), ReportJob.parse);

  Future<ReportPage> rows(String id,
          {String? after, ApiReadCancellation? stop}) =>
      _read(ApiEndpoints.user.reportRows(id),
          (value) => ReportPage.parse(value, after: after),
          query: {if (after != null) 'after': after}, stop: stop);

  Future<Json> journey(String id, Json query,
          {ApiReadCancellation? stop}) async =>
      (await _client.get<Json>(ApiEndpoints.user.reportJourney(id),
              queryParameters: query,
              parser: object,
              options: heavyReadOptions(),
              cancelToken: (stop ?? _scope).token))
          .data;

  Future<ReportJob> cancel(String id) async =>
      (await _client.post<ReportJob>(ApiEndpoints.user.reportCancel(id),
              data: <String, dynamic>{},
              parser: ReportJob.parse,
              options: normalWriteOptions(),
              cancelToken: _scope.token))
          .data;

  Future<void> remove(String id) async {
    final response = await _client.delete<bool>(ApiEndpoints.user.reportJob(id),
        parser: (data) => object(data)['deleted'] == true,
        options: normalWriteOptions());
    if (!response.data) {
      throw const FormatException('Could not remove saved report');
    }
  }

  Future<Stream<List<int>>> export(ReportJob job, ReportFile format) {
    if (!job.done) throw StateError('Report has not completed');
    final download = format == ReportFile.csv || format == ReportFile.jsonl;
    return _client.streamFile(
        download
            ? ApiEndpoints.user.reportDownload(job.id)
            : ApiEndpoints.user.reportExport(job.id),
        query: download ? {'format': format.name} : null,
        body: download
            ? null
            : {
                'format': format.name,
                'brand': {'company': 'Open VTS'}
              },
        stop: _scope);
  }
}
