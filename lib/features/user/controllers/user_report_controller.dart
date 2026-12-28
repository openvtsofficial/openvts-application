import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/api/api_client.dart';
import '../../../core/platform/platform_time_zone.dart';
import '../../../core/providers/core_providers.dart';
import '../../auth/controllers/auth_controller.dart';
import '../models/user_report_model.dart';
import '../services/user_report_service.dart';

final allowedReportsProvider = Provider<List<UserReportKey>>((ref) {
  ref.watch(workspaceDataScopeProvider);
  final user = ref.read(authControllerProvider).user;
  return [
    for (final key in UserReportKey.values)
      if (user != null && user.access.canReport(user.role, key.name)) key
  ];
});

final userReportControllerProvider =
    Provider.autoDispose<UserReportController>((ref) {
  ref.watch(workspaceDataScopeProvider);
  final service = UserReportService(ref.watch(apiClientProvider));
  final controller =
      UserReportController(service, ref.watch(allowedReportsProvider));
  ref.onDispose(controller.dispose);
  return controller;
});

typedef JourneyRequest = ({
  ReportJob job,
  Json query,
  UserReportController owner
});
final reportJourneyProvider = FutureProvider.autoDispose
    .family<Json, JourneyRequest>((ref, request) async {
  final controller = ref.watch(userReportControllerProvider);
  if (controller != request.owner) throw StateError('Workspace changed');
  final cancel = ApiReadCancellation();
  ref.onDispose(cancel.cancel);
  return controller.journey(request.job, request.query, stop: cancel);
});

class UserReportController {
  UserReportController(this._service, this.allowed,
      {this.zone = PlatformTimeZone.current});
  final UserReportService _service;
  final List<UserReportKey> allowed;
  final Future<String> Function() zone;
  bool _disposed = false;

  void dispose() {
    _disposed = true;
    _service.dispose();
  }

  void _check([UserReportKey? key]) {
    if (_disposed || allowed.isEmpty || key != null && !allowed.contains(key)) {
      throw StateError('Report unavailable');
    }
  }

  Future<Json> options(UserReportKey key) {
    _check(key);
    return _service.options();
  }

  Future<Json> lookup(UserReportKey key, String search,
      {Json? scope, String? after, ApiReadCancellation? stop}) {
    _check(key);
    return _service.lookup(key, search, scope: scope, after: after, stop: stop);
  }

  Future<ReportJob> create(ReportInput input) async {
    _check(input.report);
    final name = await zone();
    _check(input.report);
    return _service.create(input, name);
  }

  Future<(List<ReportJob>, String?)> saved({String? before}) async {
    _check();
    final data = await _service.saved(before: before);
    _check();
    final result = <String, ReportJob>{};
    for (final raw in [
      if (before == null && data['active'] != null) object(data['active']),
      ...objects(data['jobs'])
    ]) {
      if (!allowed.contains(UserReportKey.parse(raw['reportKey']))) continue;
      final job = ReportJob.parse(raw);
      result[job.id] = job;
    }
    final next = data['nextCursor']?.toString();
    return (
      result.values.toList(growable: false),
      next == before || next == '' ? null : next
    );
  }

  Future<ReportJob> refresh(ReportJob job, {bool cancel = false}) async {
    _check(job.key);
    final result =
        await (cancel ? _service.cancel(job.id) : _service.status(job.id));
    _check(job.key);
    if (result.id != job.id || result.key != job.key) {
      throw const FormatException('Unexpected report');
    }
    return result;
  }

  Future<void> remove(ReportJob job) {
    _check(job.key);
    if (job.active) throw StateError('Report in progress');
    return _service.remove(job.id);
  }

  Future<ReportPage> rows(ReportJob job,
      {String? after, ApiReadCancellation? stop}) {
    _check(job.key);
    if (!job.done) throw StateError('Report incomplete');
    return _service.rows(job.id, after: after, stop: stop);
  }

  Future<Json> journey(ReportJob job, Json query, {ApiReadCancellation? stop}) {
    _check(job.key);
    if (!job.done || !job.key.supportsJourney) throw StateError('No journey');
    return _service.journey(job.id, query, stop: stop);
  }

  Stream<List<int>> export(ReportJob job, ReportFile format) async* {
    _check(job.key);
    final bytes = await _service.export(job, format);
    await for (final chunk in bytes) {
      _check(job.key);
      yield chunk;
    }
    _check(job.key);
  }
}
