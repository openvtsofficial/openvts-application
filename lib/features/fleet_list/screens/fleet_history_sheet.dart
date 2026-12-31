import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_time_formatter.dart';
import '../../../core/utils/unit_formatter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/helpers/mobile_text.dart';
import '../../superadmin/models/superadmin_vehicle_history_model.dart';
import '../controllers/fleet_list_controller.dart';
import '../models/fleet_entry.dart';
import '../models/fleet_history_event.dart';
import 'fleet_vehicle_avatar.dart';

Future<void> showFleetHistory(BuildContext context, FleetIdentity vehicle) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    clipBehavior: Clip.antiAlias,
    builder: (context) => FractionallySizedBox(
        heightFactor: .9, child: _HistorySheet(vehicle: vehicle)),
  );
}

class _HistorySheet extends ConsumerStatefulWidget {
  const _HistorySheet({required this.vehicle});
  final FleetIdentity vehicle;

  @override
  ConsumerState<_HistorySheet> createState() => _HistorySheetState();
}

class _HistorySheetState extends ConsumerState<_HistorySheet> {
  DateTime _day = DateUtils.dateOnly(DateTime.now());

  Future<void> _chooseDay() async {
    final selected = await showDatePicker(
        context: context,
        initialDate: _day,
        firstDate: DateTime(1970),
        lastDate: DateTime.now());
    if (mounted && selected != null) setState(() => _day = selected);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fleet = ref.watch(fleetListProvider.select((s) => s.results));
    final entry = fleet?.entries
        .where((row) => row.metricsKey == widget.vehicle)
        .firstOrNull;
    if (entry == null) {
      return SafeArea(
          child: Column(children: [
        const Align(
            alignment: AlignmentDirectional.centerEnd, child: CloseButton()),
        Expanded(child: Center(child: Text(l.fleetRestricted))),
      ]));
    }
    final day = fleetHistoryProvider((vehicle: widget.vehicle, date: _day));
    final history = ref.watch(day);
    final formatter = ref.watch(appDateFormatterProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final today = DateUtils.dateOnly(DateTime.now());
    final yesterday = DateUtils.addDaysToDate(today, -1);
    Widget dateOption(String label, DateTime date) => ChoiceChip(
        showCheckmark: false,
        label: Text(label,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                color: date == _day ? colors.surface : colors.onSurface)),
        selectedColor: colors.onSurface,
        selected: date == _day,
        shape: const StadiumBorder(),
        onSelected: (_) => setState(() => _day = date));
    return SafeArea(
        top: false,
        child: Column(children: [
          const SizedBox(height: 10),
          DecoratedBox(
              decoration: BoxDecoration(
                  color: colors.outlineVariant,
                  borderRadius: BorderRadius.circular(2)),
              child: const SizedBox(width: 38, height: 4)),
          Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 8, 12),
              child: Row(children: [
                FleetVehicleAvatar(entry: entry, size: 46),
                const SizedBox(width: 12),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(context.mobileText('History'),
                          style: theme.textTheme.labelMedium
                              ?.copyWith(color: colors.onSurfaceVariant)),
                      Text(entry.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleLarge?.copyWith(
                              fontSize: 19,
                              letterSpacing: -.35,
                              fontWeight: FontWeight.w700)),
                    ])),
                IconButton(
                    tooltip: l.refresh,
                    onPressed:
                        history.isLoading ? null : () => ref.invalidate(day),
                    icon: const Icon(Icons.refresh_rounded)),
                const CloseButton(),
              ])),
          Expanded(
              child: CustomScrollView(
            key: ValueKey(_day),
            slivers: [
              SliverToBoxAdapter(
                  child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
                      child: Wrap(
                          spacing: 7,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            dateOption(l.dateRangeToday, today),
                            dateOption(l.dateRangeYesterday, yesterday),
                            TextButton.icon(
                                onPressed: _chooseDay,
                                icon: const Icon(Icons.calendar_month_outlined,
                                    size: 18),
                                label: Text(formatter.formatDate(_day))),
                          ]))),
              ...history.when<List<Widget>>(
                skipLoadingOnRefresh: false,
                loading: () => [
                  const SliverToBoxAdapter(
                      child: LinearProgressIndicator(minHeight: 2))
                ],
                error: (_, __) => [
                  SliverToBoxAdapter(
                      child: Column(children: [
                    Text(context.mobileText('Unable to load history')),
                    TextButton.icon(
                        onPressed: () => ref.invalidate(day),
                        icon: const Icon(Icons.refresh_rounded),
                        label: Text(l.retry)),
                  ])),
                ],
                data: (result) {
                  if (result == null) {
                    return [
                      SliverToBoxAdapter(
                          child: Center(child: Text(l.fleetRestricted)))
                    ];
                  }
                  final events = ref.watch(fleetEventsProvider(result));
                  final addresses = ref
                          .watch(fleetHistoryAddressesProvider(result))
                          .valueOrNull ??
                      const <FleetPosition, String>{};
                  return [
                    // The server can report the whole requested window as
                    // stopped when there are no observations at all.
                    if (events.isNotEmpty ||
                        result.points.isNotEmpty ||
                        (result.analytics.movingTimeSec ?? 0) > 0 ||
                        (result.analytics.totalDistanceKm ?? 0) > 0)
                      SliverToBoxAdapter(
                          child: _Summary(
                              analytics: result.analytics,
                              units: ref.watch(unitFormatterProvider))),
                    if (events.isEmpty)
                      SliverToBoxAdapter(
                          child: Padding(
                              padding: const EdgeInsets.all(28),
                              child: Text(
                                  context.mobileText(
                                      'No history points for this range.'),
                                  textAlign: TextAlign.center)))
                    else ...[
                      SliverToBoxAdapter(
                          child: Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(20, 20, 20, 16),
                              child: Text(l.fleetTimeline,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700)))),
                      SliverList.builder(
                          itemCount: events.length,
                          itemBuilder: (context, index) => _TimelineRow(
                              event: events[index],
                              addresses: addresses,
                              last: index == events.length - 1)),
                    ],
                    const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  ];
                },
              ),
            ],
          )),
        ]));
  }
}

String _duration(int seconds, AppLocalizations l) {
  final hours = seconds ~/ 3600;
  final minutes = seconds ~/ 60 % 60;
  return [
    if (hours > 0) '$hours ${l.fleetHourUnit}',
    if (minutes > 0) '$minutes ${l.routeBuilderMinutes}',
    if (seconds < 60) '$seconds ${l.fleetSecondUnit}',
  ].join(' ');
}

class _Summary extends StatelessWidget {
  const _Summary({required this.analytics, required this.units});
  final SuperadminVehicleHistoryAnalytics analytics;
  final UnitFormatter units;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final values = <(String, String)>[
      if (analytics.totalDistanceKm case final distance?
          when distance.isFinite && distance >= 0)
        (l.jobDistance, units.distance(distance)),
      if (analytics.movingTimeSec case final time? when time >= 0)
        (l.mobileRunning, _duration(time, l)),
      if (analytics.stopTimeSec case final time? when time >= 0)
        (l.jobStopped, _duration(time, l)),
    ];
    if (values.isEmpty) return const SizedBox.shrink();
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 18),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
            color: colors.onSurface, borderRadius: BorderRadius.circular(18)),
        child: LayoutBuilder(builder: (context, box) {
          final vertical = box.maxWidth <
              MediaQuery.textScalerOf(context).scale(96) * values.length;
          Widget metric(String label, String value) {
            final caption = Text(label,
                textAlign: vertical ? TextAlign.start : TextAlign.center,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: colors.surface.withValues(alpha: .76)));
            final number = Text(value,
                textAlign: vertical ? TextAlign.end : TextAlign.center,
                style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.surface, fontWeight: FontWeight.w700));
            return vertical
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(children: [
                      Expanded(child: caption),
                      const SizedBox(width: 8),
                      Expanded(child: number)
                    ]))
                : Column(
                    children: [caption, const SizedBox(height: 5), number]);
          }

          return vertical
              ? Column(children: [
                  for (final (label, value) in values) metric(label, value)
                ])
              : Row(children: [
                  for (final (label, value) in values)
                    Expanded(child: metric(label, value))
                ]);
        }));
  }
}

class _TimelineRow extends ConsumerWidget {
  const _TimelineRow(
      {required this.event, required this.last, required this.addresses});
  final FleetHistoryEvent event;
  final Map<FleetPosition, String> addresses;
  final bool last;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final units = ref.watch(unitFormatterProvider);
    final dates = ref.watch(appDateFormatterProvider);
    final time = [
      if (event.start != null) dates.formatTime(event.start),
      if (event.end != null)
        DateUtils.isSameDay(event.start?.toLocal(), event.end?.toLocal())
            ? dates.formatTime(event.end)
            : dates.formatDateTime(event.end),
    ].join(' – ');
    String? place(HistoryPlace? place) {
      final point = place?.point;
      return place?.address ??
          addresses[point] ??
          (point == null
              ? null
              : '${point.lat.toStringAsFixed(5)}, ${point.lng.toStringAsFixed(5)}');
    }

    final from = place(event.origin), to = place(event.destination);
    final locations = [
      if (from != null)
        to != null && to != from ? '${l.fleetFrom} · $from' : from,
      if (to != null && to != from) '${l.fleetTo} · $to',
    ];
    final tone = (event.status ?? FleetStatus.inactive).tone(context);
    final marker = switch (event.status) {
      FleetStatus.running => Icons.navigation_rounded,
      FleetStatus.idle => Icons.pause_rounded,
      FleetStatus.stopped => Icons.local_parking_rounded,
      FleetStatus.noData => Icons.gps_off_rounded,
      _ => Icons.location_on_outlined,
    };
    final metrics = [
      if (event.duration case final seconds? when seconds >= 0)
        _duration(seconds, l),
      if (event.distance case final km? when km.isFinite && km > 0)
        units.distance(km),
      if (event.speed case final speed? when speed.isFinite && speed >= 0)
        event.peak == null
            ? units.speed(speed)
            : '${l.jobAverage} ${units.speed(speed)}',
      if (event.peak case final speed? when speed.isFinite && speed >= 0)
        '${l.jobTop} ${units.speed(speed)}',
    ];
    final label = event.status?.label(context) ??
        (event.title.isEmpty ? l.mobileVehicleGpsPosition : event.title);
    final stamp = Text(time,
        style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()]));
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Stack(children: [
          if (!last)
            PositionedDirectional(
                start: 15,
                width: 1,
                top: 31,
                bottom: 0,
                child: ColoredBox(color: theme.colorScheme.outlineVariant)),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
                width: 31,
                height: 31,
                decoration: BoxDecoration(
                    color: tone.withValues(alpha: .12), shape: BoxShape.circle),
                child: Icon(marker, color: tone, size: 16)),
            const SizedBox(width: 13),
            Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 23),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (time.isNotEmpty) stamp,
                          Text(label,
                              style: theme.textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700)),
                          if (metrics.isNotEmpty) ...[
                            const SizedBox(height: 3),
                            Text(metrics.join('   ·   '),
                                style: theme.textTheme.bodyMedium),
                          ],
                          for (final location in locations) ...[
                            const SizedBox(height: 4),
                            Text(location,
                                style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant)),
                          ],
                        ]))),
          ]),
        ]));
  }
}
