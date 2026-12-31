import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:latlong2/latlong.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/utils/date_time_formatter.dart';
import '../../../../core/widgets/map_attribution.dart';
import '../../../../shared/helpers/widget_localizations.dart';
import '../../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../../../shared/widgets/open_vts_tile_layer.dart';
import '../../controllers/user_report_controller.dart';
import '../../models/user_report_model.dart';

class ReportPager extends StatelessWidget {
  const ReportPager(
      {required this.page,
      required this.previous,
      required this.next,
      super.key});
  final int page;
  final VoidCallback? previous, next;
  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n;
    if (page == 1 && next == null) return const SizedBox.shrink();
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      IconButton(
          tooltip: l.jobPrevious,
          onPressed: previous,
          icon: const Icon(Icons.arrow_back_rounded)),
      Flexible(
          child: Text('$page', style: Theme.of(context).textTheme.titleSmall)),
      IconButton(
          tooltip: l.jobNext,
          onPressed: next,
          icon: const Icon(Icons.arrow_forward_rounded)),
    ]);
  }
}

class ReportRows extends StatefulWidget {
  const ReportRows(
      {required this.job,
      required this.controller,
      required this.meta,
      super.key});
  final ReportJob job;
  final UserReportController controller;
  final String meta;
  @override
  State<ReportRows> createState() => _RowsState();
}

class _RowsState extends State<ReportRows> {
  final cursors = <String?>[null];
  final scroll = ScrollController();
  final stop = ApiReadCancellation();
  ReportPage? result;
  bool busy = false, failed = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  void dispose() {
    stop.cancel();
    scroll.dispose();
    super.dispose();
  }

  Future<void> load({bool back = false, bool forward = false}) async {
    if (busy) return;
    final cursor = forward
        ? result!.next
        : back
            ? cursors[cursors.length - 2]
            : cursors.last;
    setState(() {
      busy = true;
      failed = false;
    });
    try {
      final page =
          await widget.controller.rows(widget.job, after: cursor, stop: stop);
      if (!mounted) return;
      setState(() {
        if (forward) cursors.add(cursor);
        if (back) cursors.removeLast();
        result = page;
      });
      if (scroll.hasClients) scroll.jumpTo(0);
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n, theme = Theme.of(context), job = widget.job;
    final rows = result?.rows ?? const <Json>[];
    return Column(children: [
      if (busy) const LinearProgressIndicator(),
      if (failed)
        TextButton.icon(
            onPressed: load,
            icon: const Icon(Icons.refresh),
            label: Text(l.retry)),
      Expanded(
          child: ListView.separated(
              controller: scroll,
              itemCount: rows.length + 1,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                if (i == 0) {
                  return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(job.key.title(l),
                                style: theme.textTheme.titleLarge),
                            const SizedBox(height: 6),
                            Text(widget.meta,
                                style: theme.textTheme.bodyMedium),
                            Text(l.jobLocalTime,
                                style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant)),
                            if ({job.warning, result?.warning}
                                .whereType<String>()
                                .any((v) => v.isNotEmpty))
                              ExpansionTile(
                                  tilePadding: EdgeInsets.zero,
                                  dense: true,
                                  leading: const Icon(
                                      Icons.info_outline_rounded,
                                      size: 18),
                                  title: Text(l.jobNotes,
                                      style: theme.textTheme.labelLarge),
                                  childrenPadding:
                                      const EdgeInsets.only(bottom: 10),
                                  children: [
                                    for (final msg in {
                                      job.warning,
                                      result?.warning
                                    }
                                        .whereType<String>()
                                        .where((v) => v.isNotEmpty))
                                      Text(msg,
                                          style: theme.textTheme.bodyMedium),
                                  ]),
                            if (rows.isEmpty && !busy && !failed)
                              Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 32),
                                  child: Text(l.reportsNoResults)),
                          ]));
                }
                final row = rows[i - 1], format = _Labels(context, job.key);
                final titleKey = [
                  'vehicle',
                  'vehicleName',
                  'title',
                  'subject',
                  'username',
                  'name',
                  'driver',
                  'action',
                  'plateNumber',
                  'date',
                  'kind'
                ]
                    .where((k) =>
                        row[k] != null &&
                        row[k] is! Map &&
                        row[k].toString().trim().isNotEmpty)
                    .firstOrNull;
                final title = titleKey == null
                    ? '${l.jobRecords} · ${(int.tryParse(cursors.last ?? '') ?? 0) + i}'
                    : row[titleKey].toString();
                final text = format.preview(row, titleKey);
                return ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                    title: Text(title,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: text.isEmpty
                        ? null
                        : Text(text,
                            maxLines: 3, overflow: TextOverflow.ellipsis),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () =>
                        _detail(context, widget.controller, job, title, row));
              })),
      ReportPager(
          page: cursors.length,
          previous: busy || cursors.length < 2 ? null : () => load(back: true),
          next: busy || result?.next == null ? null : () => load(forward: true))
    ]);
  }
}

class _Labels {
  _Labels(this.context, this.report);
  final BuildContext context;
  final UserReportKey report;
  String label(String key) {
    final l = context.widgetL10n;
    final label = switch (key) {
      'date' => l.date,
      'at' => l.time,
      'eventTime' => l.jobEventTime,
      'last' => l.jobLast,
      'gaps' => l.jobGaps,
      'ignition' => l.jobIgnition,
      'packetType' => l.jobPacketType,
      'speedKph' => l.jobVelocity,
      'km' => l.jobDistance,
      'imei' => 'IMEI',
      'lat' => 'Lat',
      'lon' => 'Lon',
      'vehicleId' => l.jobVehicleId,
      'id' => 'ID',
      'speedLimit' => l.jobSpeedLimit,
      'vehicle' || 'vehicleName' => l.jobVehicle,
      'running' => l.jobMoving,
      'trips' => l.jobTrips,
      'status' => l.jobStatus,
      'speed' => l.jobVelocity,
      'engine' => l.jobEngine,
      'idle' => l.jobIdle,
      'stopped' => l.jobStopped,
      'alerts' => l.jobAlerts,
      'type' => l.jobType,
      'top' => l.jobTop,
      'average' => l.jobAverage,
      'start' => l.jobStart,
      'end' => l.jobEnd,
      'address' => l.jobLocation,
      'driver' => l.jobDriver,
      _ => key
          .replaceAllMapped(RegExp(r'([a-z])([A-Z])'), (m) => '${m[1]} ${m[2]}')
          .replaceAll('_', ' '),
    };
    return label.isEmpty ? '—' : label[0].toUpperCase() + label.substring(1);
  }

  String preview(Json row, String? title) {
    final l = context.widgetL10n;
    if (row['kind'] == 'empty') {
      return report == UserReportKey.r12 ? l.jobEmptyPlan : l.noData;
    }
    final preferences = switch (report) {
      UserReportKey.r01 || UserReportKey.r13 => [
          'date',
          'km',
          'running',
          'trips',
          'alerts',
          'status'
        ],
      UserReportKey.r02 => ['date', 'km', 'running', 'top', 'average'],
      UserReportKey.r03 => [
          'date',
          'entries',
          'exits',
          'km',
          'moving',
          'stopped',
          'startEvent',
          'endEvent'
        ],
      UserReportKey.r04 => ['date', 'top', 'average', 'km', 'readings'],
      UserReportKey.r05 => ['from', 'to', 'status', 'km'],
      UserReportKey.r06 => [
          'date',
          'at',
          'name',
          'value',
          'unit',
          'min',
          'max',
          'total',
          'valid',
          'changes'
        ],
      UserReportKey.r07 => ['at', 'type', 'message', 'address'],
      UserReportKey.r08 => [
          'eventTime',
          'packetType',
          'speedKph',
          'ignition',
          'acc',
          'protocol',
          'serverTime'
        ],
      UserReportKey.r09 => [
          'date',
          'type',
          'gaps',
          'last',
          'start',
          'end',
          'issues',
          'area'
        ],
      UserReportKey.r10 => ['date', 'km', 'running', 'trips', 'score'],
      UserReportKey.r11 => [
          'at',
          'action',
          'module',
          'operation',
          'name',
          'username'
        ],
      UserReportKey.r12 => ['date', 'status', 'route', 'driver', 'km'],
    };
    final fields = preferences.where((key) =>
        key != title &&
        row[key] != null &&
        row[key] is! Map &&
        row[key] is! List);
    final items = fields.isEmpty
        ? row.keys.where((k) =>
            k != title &&
            row[k] != null &&
            row[k] is! List &&
            row[k] is! Map &&
            !k.endsWith('Id') &&
            !{'raw', 'attributes', 'id', 'kind', 'imei'}.contains(k))
        : fields;
    final display = <String>[];
    for (final k in items.take(4)) {
      final field = value(k, row[k]);
      if (k == 'date' ||
          k == 'at' ||
          k == 'eventTime' ||
          k == 'status' ||
          k == 'type' ||
          k == 'packetType' ||
          k == 'message' ||
          k == 'km' ||
          k == 'speedKph') {
        display.add(field);
      } else if (k == 'ignition' && row[k] is bool) {
        display.add(row[k] == true ? l.fleetEngineOn : l.fleetEngineOff);
      } else {
        display.add('${label(k)} $field');
      }
    }
    return display.join('  ·  ');
  }

  String value(String key, dynamic data) {
    if (data == null || data == '') return '—';
    if (data is bool) {
      return data ? context.widgetL10n.jobYes : context.widgetL10n.jobNo;
    }
    const fmt = DateTimeFormatter();
    final isDate = const {
          'from',
          'to',
          'at',
          'start',
          'end',
          'first',
          'last',
          'stopUntil',
          'baseStart',
          'baseEnd',
          'date',
          'day',
          'timestamp'
        }.contains(key) ||
        key.endsWith('At') ||
        key.endsWith('Time') ||
        key.endsWith('Date');
    if (data is String &&
        isDate &&
        RegExp(r'^\d{4}-\d\d-\d\d').hasMatch(data)) {
      final stamp = DateTime.tryParse(data);
      if (stamp != null) {
        return data.length == 10
            ? fmt.formatDate(stamp)
            : fmt.formatDateTimeWithSeconds(stamp);
      }
    }
    if (data is! num) return data.toString();
    if (isDate && data >= 100000000000 && data < 10000000000000) {
      return fmt.formatDateTimeWithSeconds(
          DateTime.fromMillisecondsSinceEpoch(data.toInt()));
    }
    if (key.endsWith('Ms') ||
        (report.supportsJourney ||
                report == UserReportKey.r10 ||
                report == UserReportKey.r13) &&
            {
              'idle',
              'running',
              'engine',
              'moving',
              'parked',
              'stopped',
              'period',
              'unknown',
              'unknownIgnition',
              'stopIdle'
            }.contains(key)) {
      final span = Duration(milliseconds: data.toInt());
      return '${span.inHours}:${span.inMinutes.remainder(60).toString().padLeft(2, '0')}:${span.inSeconds.remainder(60).toString().padLeft(2, '0')}';
    }
    if (key == 'id' ||
        key.endsWith('Id') ||
        key == 'lat' ||
        key == 'lon' ||
        key == 'imei') {
      return data.toString();
    }
    final n = NumberFormat('#,##0.###').format(data);
    if (key == 'km' || key.endsWith('Km')) return '$n km';
    if (key == 'speedKph' ||
        ['top', 'average'].contains(key) &&
            [UserReportKey.r02, UserReportKey.r04].contains(report)) {
      return '$n km/h';
    }
    return n;
  }
}

Future<void> _detail(BuildContext context, UserReportController controller,
    ReportJob job, String title, Json row) async {
  final query = journeyQuery(job.key, row);
  await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => FractionallySizedBox(
          heightFactor: 0.88,
          child: SafeArea(
              top: false,
              child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(children: [
                    Row(children: [
                      Expanded(
                          child: Text(title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(ctx).textTheme.titleMedium)),
                      const CloseButton()
                    ]),
                    if (query != null)
                      SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                              icon: const Icon(Icons.route_outlined),
                              onPressed: () => Navigator.of(ctx).push(
                                  MaterialPageRoute<void>(
                                      builder: (_) => _Journey((
                                            job: job,
                                            query: query,
                                            owner: controller
                                          )))),
                              label: Text(ctx.widgetL10n.jobJourney))),
                    Expanded(child: _Fields(row, job.key)),
                  ])))));
}

class _Fields extends StatelessWidget {
  const _Fields(this.data, this.report);
  final Object data;
  final UserReportKey report;
  @override
  Widget build(BuildContext context) {
    final format = _Labels(context, report);
    final map = data is Map ? data as Map : null;
    final keys = map?.keys.toList(growable: false);
    return ListView.separated(
        itemCount: keys?.length ?? (data as List).length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final label = keys == null ? '#${index + 1}' : keys[index].toString();
          final value =
              keys == null ? (data as List)[index] : map![keys[index]];
          if (value is List || value is Map) {
            return ListTile(
                title: Text(format.label(label)),
                contentPadding: EdgeInsets.zero,
                trailing: Text('${value.length}  ›'),
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (ctx) => OpenVtsPageScaffold(
                        title: format.label(label),
                        body: _Fields(value, report)))));
          }
          return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(format.label(label),
                        style: Theme.of(context).textTheme.labelMedium),
                    const SizedBox(height: 4),
                    SelectableText(format.value(label, value),
                        style: Theme.of(context).textTheme.bodyLarge)
                  ]));
        });
  }
}

class _Journey extends ConsumerWidget {
  const _Journey(this.request);
  final JourneyRequest request;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.widgetL10n;
    final provider = reportJourneyProvider(request);
    return OpenVtsPageScaffold(
        title: l.jobRoute,
        body: ref.watch(provider).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => Center(
                child: TextButton.icon(
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l.retry),
                    onPressed: () => ref.invalidate(provider))),
            data: (result) {
              final paths = journeyPaths(result);
              final points = paths.expand((e) => e).toList();
              if (points.isEmpty) {
                return Center(child: Text(l.reportsNoResults));
              }
              return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: FlutterMap(
                      options: MapOptions(
                          initialCameraFit: CameraFit.bounds(
                              bounds: LatLngBounds.fromPoints(points),
                              padding: const EdgeInsets.all(36),
                              maxZoom: 16)),
                      children: [
                        const OpenVtsTileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png'),
                        PolylineLayer(polylines: [
                          for (final path in paths)
                            if (path.length > 1)
                              Polyline(
                                  points: path,
                                  strokeWidth: 4,
                                  borderStrokeWidth: 2,
                                  borderColor: Colors.white,
                                  color: Colors.black)
                        ]),
                        MarkerLayer(markers: [
                          for (final point in {points.first, points.last})
                            Marker(
                                point: point,
                                width: 28,
                                height: 28,
                                child: DecoratedBox(
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        border: Border.all(width: 2)),
                                    child: Icon(
                                        point == points.first
                                            ? Icons.trip_origin
                                            : Icons.flag_rounded,
                                        size: 16,
                                        color: Colors.black)))
                        ]),
                        const OpenVtsMapAttribution(layerId: 'osm'),
                      ]));
            }));
  }
}

List<List<LatLng>> journeyPaths(Json data) {
  final paths = <List<LatLng>>[];
  for (final raw in (data['paths'] as List? ?? const []).whereType<List>()) {
    final points = <LatLng>[];
    for (final pair in raw.whereType<List>()) {
      if (pair.length < 2 || pair[0] is! num || pair[1] is! num) continue;
      final lat = (pair[0] as num).toDouble(),
          lon = (pair[1] as num).toDouble();
      if (lat.abs() <= 90 && lon.abs() <= 180) points.add(LatLng(lat, lon));
    }
    if (points.isNotEmpty) paths.add(points);
  }
  return paths;
}
