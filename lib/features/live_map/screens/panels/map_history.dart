part of '../live_map_screen.dart';

class _HistorySetup extends StatelessWidget {
  const _HistorySetup({required this.onDate});
  final ValueChanged<DateTime> onDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(padding: const EdgeInsets.only(top: 12), children: [
      _MapDayPicker(onDate: onDate),
      Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Text(context.widgetL10n.fleetHistoryChooseDay,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant))),
    ]);
  }
}

/// The two tabs share local calendar days. Replay asks for confirmation
/// before fetching a custom date. History keeps its single-tap calendar.
class _MapDayPicker extends StatefulWidget {
  const _MapDayPicker(
      {required this.onDate,
      this.selected,
      this.forReplay = false,
      this.onOpenCalendar});
  final DateTime? selected;
  final ValueChanged<DateTime> onDate;
  final bool forReplay;
  final VoidCallback? onOpenCalendar;

  @override
  State<_MapDayPicker> createState() => _MapDayPickerState();
}

class _MapDayPickerState extends State<_MapDayPicker> {
  final _active = GlobalKey();
  void _reveal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chip = _active.currentContext;
      if (mounted && chip != null) {
        Scrollable.ensureVisible(chip, alignment: .5);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    if (widget.selected != null) _reveal();
  }

  @override
  void didUpdateWidget(_MapDayPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) _reveal();
  }

  Future<void> _custom() async {
    final today = DateTime.now();
    widget.onOpenCalendar?.call();
    final date = await _historyDialog<DateTime>(
        context,
        widget.forReplay
            ? DatePickerDialog(
                helpText: context.mobileText('Choose date'),
                initialDate: widget.selected ?? today,
                firstDate: DateTime(1900),
                lastDate: today,
                initialEntryMode: DatePickerEntryMode.calendarOnly,
              )
            : Builder(
                builder: (ctx) => Dialog(
                    insetPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 16),
                    child: SizedBox(
                        width: 360,
                        child: SingleChildScrollView(
                            child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                              Padding(
                                  padding: const EdgeInsetsDirectional.only(
                                      start: 18, end: 4, top: 4),
                                  child: Row(children: [
                                    Expanded(
                                        child: Text(
                                            ctx.widgetL10n
                                                .fleetHistorySelectDate,
                                            style: Theme.of(ctx)
                                                .textTheme
                                                .titleMedium)),
                                    CloseButton(
                                        onPressed: () => Navigator.pop(ctx)),
                                  ])),
                              CalendarDatePicker(
                                  initialDate: widget.selected ?? today,
                                  firstDate: DateTime(1900),
                                  lastDate: today,
                                  onDateChanged: (day) =>
                                      Navigator.pop(ctx, day)),
                            ]))))));
    if (mounted && date != null) widget.onDate(date);
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final scheme = Theme.of(context).colorScheme;
    final days = [
      for (var i = 0; i < 6; i++)
        DateTime(today.year, today.month, today.day - i)
    ];
    final prefix = widget.forReplay ? 'replay' : 'history';
    final selected =
        days.indexWhere((day) => DateUtils.isSameDay(day, widget.selected));
    Widget chip(String label, int i) {
      final active = widget.selected != null && selected == i;
      return Semantics(
          selected: active,
          child: TextButton(
              key: active ? _active : ValueKey('$prefix-date-$i'),
              style: TextButton.styleFrom(
                  minimumSize: const Size(48, 34),
                  tapTargetSize: MaterialTapTargetSize.padded,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                  backgroundColor:
                      active ? scheme.onSurface : scheme.surfaceContainerLow,
                  foregroundColor: active ? scheme.surface : scheme.onSurface,
                  shape: const StadiumBorder(),
                  textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0)),
              onPressed: i < 0 ? _custom : () => widget.onDate(days[i]),
              child: Row(mainAxisSize: MainAxisSize.min, spacing: 6, children: [
                if (i < 0) const Icon(Icons.calendar_today_outlined, size: 15),
                Text(label)
              ])));
    }

    return SingleChildScrollView(
        key: ValueKey('$prefix-days'),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(spacing: 6, children: [
          chip(context.mobileText('Today'), 0),
          chip(context.mobileText('Yesterday'), 1),
          for (int i = 2; i < 6; i++) chip(_mapFmt.formatDate(days[i]), i),
          chip(context.mobileText('Custom'), -1)
        ]));
  }
}

class _MapHistoryPanel extends ConsumerStatefulWidget {
  const _MapHistoryPanel(
      {required this.surfaceKey,
      required this.state,
      required this.timeline,
      required this.selected,
      required this.onDate,
      required this.onSelect,
      required this.onClear});
  final GlobalKey surfaceKey;
  final SuperadminVehicleHistoryState state;
  final MapHistoryTimeline? timeline;
  final String? selected;
  final ValueChanged<String> onSelect;
  final ValueChanged<DateTime> onDate;
  final VoidCallback onClear;
  @override
  ConsumerState<_MapHistoryPanel> createState() => _MapHistoryPanelState();
}

class _MapHistoryPanelState extends ConsumerState<_MapHistoryPanel> {
  final _scroll = ScrollController();
  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  double get _rowHeight =>
      30 + MediaQuery.textScalerOf(context).scale(14) * 4.8;

  @override
  void didUpdateWidget(_MapHistoryPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected == null || oldWidget.selected == widget.selected) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final index = widget.timeline?.rows
              .indexWhere((row) => row.id == widget.selected) ??
          -1;
      if (index < 0) return;
      final view = _scroll.position;
      final offset = index * _rowHeight;
      if (offset >= view.pixels &&
          offset + _rowHeight <= view.pixels + view.viewportDimension) {
        return;
      }
      final target =
          offset - math.max(0.0, (view.viewportDimension - _rowHeight) / 2);
      _scroll.animateTo(target.clamp(0.0, view.maxScrollExtent).toDouble(),
          duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final req = widget.state.request!;
    final body = _body(context);
    final theme = Theme.of(context);
    final dates = ref.watch(appDateFormatterProvider);
    return SafeArea(
        child: Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: LayoutBuilder(builder: (context, box) {
                  final height = math.max(1.0, box.maxHeight);
                  final scale = MediaQuery.textScalerOf(context).scale(12);
                  final min = math.min(.75, (110 + scale * 4) / height);
                  return _MapDrawerSheet(
                      surfaceKey: widget.surfaceKey,
                      minimum: min,
                      initial: math.max(min, .48),
                      maximum: math.max(min, math.min(.8, 1 - 146 / height)),
                      header: Row(children: [
                        Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              Text(req.vehicleLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700)),
                              Text(dates.formatDate(req.from),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                      color:
                                          theme.colorScheme.onSurfaceVariant)),
                            ])),
                        if (widget.timeline != null &&
                            widget.timeline!.rows.isNotEmpty)
                          _HistoryActions(widget.timeline!, req),
                        TextButton.icon(
                            onPressed: widget.onClear,
                            icon: const Icon(Icons.clear_rounded, size: 16),
                            label: Text(context.mobileText('Clear')),
                            style: TextButton.styleFrom(
                                foregroundColor: theme.colorScheme.onSurface)),
                      ]),
                      body: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _MapDayPicker(
                                onDate: widget.onDate, selected: req.from),
                            const Divider(height: 1),
                            Expanded(child: body),
                          ]));
                }))));
  }

  Widget _body(BuildContext context) {
    final state = widget.state;
    final timeline = widget.timeline;
    if (state.isLoading) {
      return const Center(
          child: SizedBox.square(
              dimension: 24, child: CircularProgressIndicator(strokeWidth: 2)));
    }
    if (state.errorMessage != null ||
        timeline == null ||
        timeline.rows.isEmpty) {
      return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: _VehicleDetailsNotice(
              message:
                  state.errorMessage ?? context.widgetL10n.fleetHistoryEmptyDay,
              icon: state.errorMessage == null
                  ? Icons.history_rounded
                  : Icons.error_outline,
              onRetry: state.errorMessage == null
                  ? null
                  : () => ref
                      .read(liveMapVehicleHistoryControllerProvider.notifier)
                      .retry()));
    }
    final dates = ref.watch(appDateFormatterProvider);
    final units = ref.watch(unitFormatterProvider);
    final addresses = ref.watch(historyAddressesProvider(timeline));
    return LayoutBuilder(
        builder: (context, box) => Column(children: [
              if (box.maxHeight > _rowHeight + 60)
                _HistoryStats(timeline: timeline, units: units),
              Expanded(
                  child: ListView.builder(
                      controller: _scroll,
                      itemCount: timeline.rows.length,
                      itemExtent: _rowHeight,
                      itemBuilder: (context, index) {
                        final item = timeline.rows[index];
                        return _HistoryRow(
                            key: ValueKey('history-row-${item.id}'),
                            item: item,
                            resolved: addresses.valueOrNull?[item.position],
                            resolving: addresses.isLoading,
                            units: units,
                            dates: dates,
                            imei: state.request!.imei,
                            selected: widget.selected == item.id,
                            onTap: () => widget.onSelect(item.id));
                      })),
            ]));
  }
}

String _historyDuration(int? seconds) => seconds == null
    ? '—'
    : _formatReplayStopDuration(Duration(seconds: seconds));

class _HistoryStats extends StatelessWidget {
  const _HistoryStats({required this.timeline, required this.units});
  final MapHistoryTimeline timeline;
  final UnitFormatter units;
  @override
  Widget build(BuildContext context) {
    final history = timeline.history;
    final a = history.analytics;
    final d = a.totalDistanceKm ?? history.totalDistanceKm,
        peak = a.maxSpeedKph ?? history.maxSpeedKph;
    final theme = Theme.of(context);
    final l = context.widgetL10n;
    final values = [
      if (a.provisional) (l.fleetHistoryData, l.fleetHistoryProvisional),
      if (history.request.overspeedKph != null)
        (
          l.mobileLabelCatalogOverspeedTitle,
          '${history.overspeedSegments.length} · >${units.speed(history.request.overspeedKph!.toDouble())}'
        ),
      if (a.source['distanceSource'] == 'fallback_bucketed')
        (l.jobDistance, l.fleetHistoryEstimated),
      if (d != null) (l.jobDistance, units.distance(d, decimals: 2)),
      (l.jobMoving, _historyDuration(a.movingTimeSec)),
      (l.routeBuilderStops, timeline.byNumber.length.toString()),
      (l.jobStopped, _historyDuration(a.stopTimeSec)),
      (l.fleetIdle, _historyDuration(a.idleTimeSec)),
      if (a.avgMovingSpeedKph != null)
        (l.fleetHistoryAverage, units.speed(a.avgMovingSpeedKph!)),
      if (peak != null) (l.fleetHistoryMaximum, units.speed(peak)),
      if (a.sampledDuration) (l.fleetHistoryDurations, l.fleetHistoryEstimated),
      (
        l.fleetHistoryMinStop,
        '${history.request.stopMinutes} ${l.routeBuilderMinutes}'
      ),
    ];
    return ColoredBox(
        color: theme.colorScheme.surfaceContainerLow,
        child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            child: Row(spacing: 24, children: [
              for (final (name, value) in values)
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(name,
                      style: TextStyle(
                          fontSize: 11,
                          color: theme.colorScheme.onSurfaceVariant)),
                  Text(value,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w700)),
                ])
            ])));
  }
}

class _HistoryRow extends ConsumerWidget {
  const _HistoryRow(
      {super.key,
      required this.item,
      required this.resolved,
      required this.resolving,
      required this.units,
      required this.dates,
      required this.imei,
      required this.selected,
      required this.onTap});
  final MapHistoryEntry item;
  final String? resolved;
  final bool resolving;
  final UnitFormatter units;
  final AppDateFormatter dates;
  final String imei;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final p = item.position;
    String detail = item.address;
    if (item.running) {
      detail = [
        units.distance(item.km!, decimals: 2),
        if (item.average != null)
          '${context.mobileText("Avg")} ${units.speed(item.average!)}',
        if (item.maximum != null)
          '${context.mobileText("Max")} ${units.speed(item.maximum!)}',
      ].join('   ·   ');
    } else if (p != null && detail.isEmpty) {
      final address = selected && resolved == null && !resolving
          ? ref
              .watch(replayStopAddressProvider(imei, p.latitude, p.longitude))
              .valueOrNull
          : null;
      detail = resolved ??
          address ??
          '${p.latitude.toStringAsFixed(5)}, ${p.longitude.toStringAsFixed(5)}';
    }
    final time = [
      for (final t in [item.start, item.end])
        if (t != null) dates.formatTimeWithSeconds(t)
    ].join(' – ');
    final l = context.widgetL10n;
    final title = switch (item.title) {
      'Start Point' => l.fleetHistoryStartPoint,
      'End Point' => l.fleetHistoryEndPoint,
      'Running' => l.jobMoving,
      'Idle' => l.fleetIdle,
      'Stop' => l.routeBuilderWaypoint,
      _ => item.title,
    };
    return Semantics(
        selected: selected,
        button: true,
        child: Material(
            color: selected ? scheme.secondaryContainer : scheme.surface,
            child: InkWell(
                onTap: onTap,
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(spacing: 12, children: [
                      Column(children: [
                        Expanded(
                            child: VerticalDivider(
                                width: 1,
                                color: item.id == 'start'
                                    ? Colors.transparent
                                    : scheme.outlineVariant)),
                        CircleAvatar(
                            radius: 15,
                            backgroundColor: item.number != null || selected
                                ? scheme.onSurface
                                : scheme.surfaceContainerHighest,
                            foregroundColor: item.number != null || selected
                                ? scheme.surface
                                : scheme.onSurface,
                            child: item.number != null
                                ? FittedBox(
                                    child: Text('${item.number}',
                                        style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700)))
                                : Icon(
                                    item.running
                                        ? Icons.route_outlined
                                        : item.id == 'start'
                                            ? Icons.play_arrow_rounded
                                            : Icons.flag_rounded,
                                    size: 17)),
                        Expanded(
                            child: VerticalDivider(
                                width: 1,
                                color: item.id == 'end'
                                    ? Colors.transparent
                                    : scheme.outlineVariant)),
                      ]),
                      Expanded(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 3,
                              children: [
                            Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                      child: Text(title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700))),
                                  if (item.seconds != null)
                                    Flexible(
                                        child: Text(
                                            _historyDuration(item.seconds),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600))),
                                ]),
                            Text(time,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12)),
                            if (detail.isNotEmpty)
                              Text(detail,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 12,
                                      height: 1.25,
                                      color: scheme.onSurfaceVariant)),
                          ])),
                    ])))));
  }
}
