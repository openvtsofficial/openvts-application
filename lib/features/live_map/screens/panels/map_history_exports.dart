part of '../live_map_screen.dart';

/// Full-resolution server exports are separate from the displayed GPS sample.
/// Only poll while this dialog is open and a job is still running.
class _HistoryExportJobs extends ConsumerStatefulWidget {
  const _HistoryExportJobs(this.request);
  final SuperadminVehicleHistoryRequest request;

  @override
  ConsumerState<_HistoryExportJobs> createState() => _HistoryExportJobsState();
}

class _HistoryExportJobsState extends ConsumerState<_HistoryExportJobs> {
  final _stop = ApiReadCancellation();
  late final _api = ref.read(apiClientProvider);
  String get _endpoint => '/telemetry/v2/${widget.request.imei}/exports';
  Timer? _timer;
  List<Map> _jobs = [];
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_refresh());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _stop.cancel();
    super.dispose();
  }

  bool _active(Map job) => const ['QUEUED', 'RUNNING'].contains(job['status']);
  bool _valid(Map job) =>
      RegExp(r'^[a-f0-9-]{36}$').hasMatch('${job["id"]}') &&
      const ['csv', 'jsonl'].contains(job['format']) &&
      (job['dataset'] == null ||
          (job['dataset'] is Map && job['dataset']['kind'] == 'history'));

  Future<void> _refresh({String? create, Map? cancel, Map? download}) async {
    if (_busy || !mounted) return;
    _timer?.cancel();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (create != null || cancel != null) {
        final req = widget.request;
        await _api.post<Object?>(
            cancel == null ? _endpoint : '$_endpoint/${cancel["id"]}/cancel',
            data: cancel == null
                ? {
                    'from': req.from.toUtc().toIso8601String(),
                    'to': req.to.toUtc().toIso8601String(),
                    'format': create
                  }
                : null,
            cancelToken: _stop.token,
            parser: (v) => v);
      } else if (download != null) {
        final id = download['id'];
        final box = context.findRenderObject()! as RenderBox;
        final rect = box.localToGlobal(Offset.zero) & box.size;
        final stream =
            await _api.streamFile('$_endpoint/$id/download', stop: _stop);
        final size = download['bytes'];
        if (!mounted) return;
        await shareReportFile(
            _checked(stream, size is num ? size.toInt() : null),
            'openvts-$id.${download["format"]}',
            rect,
            () => mounted && !_stop.token.isCancelled);
      }
      if (!mounted) return;
      final response = await _api
          .get<List<Map>>(_endpoint, cancelToken: _stop.token, parser: (value) {
        for (int i = 0;
            i < 4 &&
                value is Map &&
                value['data'] is Map &&
                value['jobs'] == null;
            i++) {
          value = value['data'];
        }
        if (value is! Map || value['jobs'] is! List) {
          throw const FormatException();
        }
        return (value['jobs'] as List).whereType<Map>().where(_valid).toList();
      });
      if (!mounted) return;
      _jobs = response.data;
      if (_jobs.any(_active)) {
        _timer = Timer(const Duration(seconds: 3), _refresh);
      }
    } catch (_) {
      if (mounted) {
        _error = context.widgetL10n.fleetHistoryExportRequestFailed;
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Stream<List<int>> _checked(Stream<List<int>> stream, int? size) async* {
    var count = 0;
    await for (final bytes in stream) {
      count += bytes.length;
      if (!mounted || size != null && count > size) {
        throw const FormatException();
      }
      yield bytes;
    }
    if (size != null && count != size) throw const FormatException();
  }

  @override
  Widget build(BuildContext context) {
    final dates = ref.watch(appDateFormatterProvider);
    return AlertDialog(
        scrollable: true,
        title: Text(context.widgetL10n.fleetHistoryExports),
        content: SizedBox(
            width: 360,
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      '${widget.request.vehicleLabel} · ${dates.formatDate(widget.request.from)}'),
                  Wrap(spacing: 8, children: [
                    for (final format in ['csv', 'jsonl'])
                      OutlinedButton(
                          onPressed:
                              _busy ? null : () => _refresh(create: format),
                          child: Text(
                              '${context.mobileText("Create")} ${format.toUpperCase()}'))
                  ]),
                  if (_busy) const LinearProgressIndicator(),
                  if (_error != null) Text(_error!),
                  for (final job in _jobs)
                    ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                            '${job["format"].toString().toUpperCase()} · ${job["status"]}'),
                        subtitle: Text(
                            '${dates.formatDateTime(DateTime.tryParse("${job["createdAt"]}"))} · ${job["rows"] ?? 0} ${context.widgetL10n.fleetHistoryRows}'),
                        trailing: _active(job)
                            ? IconButton(
                                onPressed:
                                    _busy ? null : () => _refresh(cancel: job),
                                tooltip:
                                    context.widgetL10n.fleetHistoryCancelExport,
                                icon: const Icon(Icons.cancel_outlined))
                            : job['status'] == 'COMPLETE'
                                ? IconButton(
                                    onPressed: _busy
                                        ? null
                                        : () => _refresh(download: job),
                                    tooltip:
                                        context.widgetL10n.fleetHistoryDownload,
                                    icon: const Icon(Icons.download_rounded))
                                : null),
                ])),
        actions: [
          IconButton(
              tooltip: context.mobileText('Refresh'),
              icon: const Icon(Icons.refresh),
              onPressed: _busy ? null : _refresh),
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(MaterialLocalizations.of(context).closeButtonLabel))
        ]);
  }
}
