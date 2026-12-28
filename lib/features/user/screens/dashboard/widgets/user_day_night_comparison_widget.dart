import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../core/utils/unit_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/widgets/open_vts_date_time_range_selector.dart';
import '../../../controllers/user_providers.dart';
import '../../../models/user_dashboard_model.dart';
import 'user_dashboard_chart.dart';
import 'user_dashboard_vehicle_selector.dart';
import 'user_dashboard_widget_card.dart';

class UserDayNightComparisonWidget extends ConsumerStatefulWidget {
  const UserDayNightComparisonWidget({
    required this.config,
    required this.refreshTick,
    super.key,
  });

  final UserDashboardWidgetConfig config;
  final int refreshTick;

  @override
  ConsumerState<UserDayNightComparisonWidget> createState() =>
      _UserDayNightComparisonWidgetState();
}

class _UserDayNightComparisonWidgetState
    extends ConsumerState<UserDayNightComparisonWidget> {
  late String _selectedVehicleId;
  late OpenVtsDateTimeRange _range;
  DashboardMetric _metric = DashboardMetric.distance;
  int _refreshKey = 0;

  @override
  void initState() {
    super.initState();
    _selectedVehicleId = userDashboardPropString(widget.config.props, const [
          'vehicleId',
          'vehicle_id',
        ]) ??
        'all';
    _range = _initialRange(widget.config.props);
  }

  @override
  void didUpdateWidget(covariant UserDayNightComparisonWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick ||
        oldWidget.config.id != widget.config.id) {
      _reload();
    }
  }

  void _reload() => setState(() => _refreshKey++);

  void _changeVehicle(String? value) {
    if (value == null || value == _selectedVehicleId) return;
    setState(() {
      _selectedVehicleId = value;
      _refreshKey++;
    });
  }

  void _changeRange(OpenVtsDateTimeRange value) {
    setState(() {
      _range = value.normalized(dateTimeEnabled: false);
      _refreshKey++;
    });
  }

  Widget _rangeField() => OpenVtsDateTimeRangeField(
        label: context.mobileText('Range'),
        title: context.mobileText('Day / Night Range'),
        value: _range,
        dateTimeEnabled: false,
        lastDate: DateTime.now(),
        onChanged: _changeRange,
      );

  @override
  Widget build(BuildContext context) {
    final fallback = _todayRange();
    final range = _range.normalized(dateTimeEnabled: false);
    final start = range.start ?? fallback.start!;
    final end = _endOfDay(range.end ?? fallback.end!);
    if (start.isAfter(end) ||
        end.difference(start) > const Duration(days: 60)) {
      return UserDashboardWidgetCard(
        title: context.mobileText('Day / Night Comparison'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _rangeField(),
          UserDashboardWidgetEmpty(
              icon: Icons.date_range_outlined,
              message:
                  '${context.mobileText("Max")} ${context.mobileText("{count} days", {
                    "count": 60
                  })}'),
        ]),
      );
    }
    final state =
        ref.watch(userDashboardDayNightProvider(UserDashboardRangeArgs(
      widgetId: widget.config.id,
      refreshKey: _refreshKey,
      vehicleId: _selectedVehicleId,
      from: start,
      to: end,
    )));
    final data = state.valueOrNull;
    return UserDashboardWidgetCard(
      title: context.mobileText('Day / Night Comparison'),
      isLoading: state.isLoading,
      onRefresh: _reload,
      trailing: data == null
          ? null
          : UserDashboardVehicleSelector(
              compact: true,
              vehicles: data.vehicles,
              value: _selectedVehicleId,
              sampled: data.comparison.sample != null,
              onChanged: _changeVehicle,
            ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _rangeField(),
        const SizedBox(height: 10),
        if (state.hasError)
          UserDashboardWidgetError(error: state.error!, onRetry: _reload)
        else if (data == null)
          const DashboardLoading()
        else
          _content(data.comparison, ref.watch(unitFormatterProvider)),
      ]),
    );
  }

  Widget _content(
      UserDashboardDayNightComparison comparison, UnitFormatter units) {
    final day = context.mobileText('Day');
    final night = context.mobileText('Night');
    final window = comparison.dayWindow;
    final dayHours = window.label.trim().isNotEmpty
        ? window.label
        : '${window.startHour}:00 – ${window.endHour}:00';
    final percentages = comparison.percentages;
    final distance = _metric == DashboardMetric.distance;
    final dayShare =
        distance ? percentages.dayDrivenKm : percentages.dayEngineHours;
    final nightShare =
        distance ? percentages.nightDrivenKm : percentages.nightEngineHours;
    final a = _metric.read(comparison.totals.day);
    final b = _metric.read(comparison.totals.night);
    final colors = Theme.of(context).colorScheme;
    const shortDate = DateTimeFormatter();
    final points = <DashboardPoint>[];
    for (final point in comparison.points) {
      final date = DateTime.tryParse(point.dayKey);
      final label = date == null ? point.label : shortDate.formatMonthDay(date);
      points.add((
        day: label,
        caption: label,
        value: _metric.read(point.day),
        comparison: _metric.read(point.night)
      ));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DashboardSwitch(
        labels: {
          for (final metric in DashboardMetric.values)
            metric: metric.label(context)
        },
        current: _metric,
        onSelect: (metric) => setState(() => _metric = metric),
      ),
      const SizedBox(height: 8),
      DashboardTotals(
        first: (
          '$day · ${userDashboardFormatDecimal(dayShare)}%',
          _metric.format(a, units)
        ),
        second: (
          '$night · ${userDashboardFormatDecimal(nightShare)}%',
          _metric.format(b, units)
        ),
      ),
      if (points.isEmpty)
        UserDashboardWidgetEmpty(
            message: context.mobileText('No day or night data for this range.'),
            icon: Icons.dark_mode_outlined)
      else if (points.length == 1)
        LinearProgressIndicator(
          value: a + b > 0 ? (a / (a + b)).clamp(0.0, 1.0) : 0,
          minHeight: 8,
          borderRadius: BorderRadius.circular(5),
          color: colors.onSurface,
          backgroundColor: a + b > 0
              ? colors.onSurfaceVariant.withValues(alpha: .5)
              : colors.surfaceContainerHigh,
        )
      else
        _DayNightChart(
            points: points,
            metric: _metric,
            units: units,
            labels: (day, night)),
      const SizedBox(height: 12),
      Row(spacing: 6, children: [
        Icon(Icons.wb_twilight_outlined,
            size: 16, color: colors.onSurfaceVariant),
        Expanded(
            child: Text(
                context
                    .mobileText('Day window: {value1}', {'value1': dayHours}),
                style: OpenVtsTypography.meta
                    .copyWith(color: colors.onSurfaceVariant))),
      ]),
      if (comparison.sample != null) DashboardSampleNote(comparison.sample!),
    ]);
  }

  static OpenVtsDateTimeRange _initialRange(Map<String, dynamic> props) {
    final from = userDashboardPropDateTime(props, const ['from']);
    final to = userDashboardPropDateTime(props, const ['to']);
    if (from != null || to != null) {
      return OpenVtsDateTimeRange(
        start: from,
        end: to,
      ).normalized(dateTimeEnabled: false);
    }
    return _todayRange();
  }

  static OpenVtsDateTimeRange _todayRange() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    return OpenVtsDateTimeRange(start: start, end: end);
  }

  static DateTime _endOfDay(DateTime value) {
    return DateTime(value.year, value.month, value.day, 23, 59, 59, 999);
  }
}

/// Keep every daily pair readable and separately selectable on a phone.
class _DayNightChart extends StatefulWidget {
  const _DayNightChart(
      {required this.points,
      required this.metric,
      required this.units,
      required this.labels});
  final List<DashboardPoint> points;
  final DashboardMetric metric;
  final UnitFormatter units;
  final (String, String) labels;
  @override
  State<_DayNightChart> createState() => _DayNightChartState();
}

class _DayNightChartState extends State<_DayNightChart> {
  int _page = 0;
  static const _perPage = 7;
  @override
  Widget build(BuildContext context) {
    final pages = (widget.points.length / _perPage).ceil();
    final page = math.min(_page, pages - 1);
    final points = widget.points.skip(page * _perPage).take(_perPage).toList();
    return Column(children: [
      if (pages > 1)
        Row(children: [
          IconButton(
              tooltip: MaterialLocalizations.of(context).previousPageTooltip,
              onPressed:
                  page == 0 ? null : () => setState(() => _page = page - 1),
              icon: const Icon(Icons.chevron_left_rounded)),
          Expanded(
              child: Text('${page + 1} / $pages', textAlign: TextAlign.center)),
          IconButton(
              tooltip: MaterialLocalizations.of(context).nextPageTooltip,
              onPressed: page + 1 == pages
                  ? null
                  : () => setState(() => _page = page + 1),
              icon: const Icon(Icons.chevron_right_rounded)),
        ]),
      DashboardChart(
          key: ValueKey(points.first.caption),
          points: points,
          metric: widget.metric,
          units: widget.units,
          labels: widget.labels,
          difference: '${points.first.caption} – ${points.last.caption}'),
    ]);
  }
}
