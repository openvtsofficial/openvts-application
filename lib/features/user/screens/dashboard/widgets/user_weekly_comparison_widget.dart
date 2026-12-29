import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../core/localization/app_language.dart';
import '../../../../../core/utils/unit_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../controllers/user_providers.dart';
import '../../../models/user_dashboard_model.dart';
import 'user_dashboard_chart.dart';
import 'user_dashboard_vehicle_selector.dart';
import 'user_dashboard_widget_card.dart';

class UserWeeklyComparisonWidget extends ConsumerStatefulWidget {
  const UserWeeklyComparisonWidget({
    required this.config,
    required this.refreshTick,
    super.key,
  });

  final UserDashboardWidgetConfig config;
  final int refreshTick;

  @override
  ConsumerState<UserWeeklyComparisonWidget> createState() =>
      _UserWeeklyComparisonWidgetState();
}

class _UserWeeklyComparisonWidgetState
    extends ConsumerState<UserWeeklyComparisonWidget> {
  late String _selectedVehicleId;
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
  }

  @override
  void didUpdateWidget(covariant UserWeeklyComparisonWidget oldWidget) {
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

  @override
  Widget build(BuildContext context) {
    final unitFormatter = ref.watch(unitFormatterProvider);
    final state = ref.watch(
      userDashboardWeeklyProvider(
        UserDashboardVehicleScopedArgs(
          widgetId: widget.config.id,
          refreshKey: _refreshKey,
          vehicleId: _selectedVehicleId == 'all' ? null : _selectedVehicleId,
        ),
      ),
    );
    final data = state.valueOrNull;
    final series = data?.comparison;
    return UserDashboardWidgetCard(
        title: context.mobileText('Weekly Comparison'),
        isLoading: state.isLoading,
        onRefresh: _reload,
        trailing: data == null
            ? null
            : UserDashboardVehicleSelector(
                compact: true,
                vehicles: data.vehicles,
                value: _selectedVehicleId,
                sampled: series?.sample != null,
                onChanged: _changeVehicle),
        child: state.hasError
            ? UserDashboardWidgetError(error: state.error!, onRetry: _reload)
            : series == null
                ? const DashboardLoading()
                : _content(series, unitFormatter));
  }

  Widget _content(
      UserDashboardWeeklyComparison comparison, UnitFormatter units) {
    final now = _metric.read(comparison.totals.thisWeek);
    final prior = _metric.read(comparison.totals.lastWeek);
    final change = now - prior;
    final sign = change > 0 ? '+' : '';
    final percent = prior > 0
        ? '  ($sign${NumberFormat("0.#%").format(change / prior)})'
        : '';
    final difference = '$sign${_metric.format(change, units)}$percent';
    final current = context.mobileText('This week');
    final previous = context.mobileText('Last week');
    final start = DateTime.tryParse(comparison.week.thisWeek.from ?? '')
        ?.toUtc()
        .add(Duration(minutes: comparison.timezoneOffsetMin));
    final formatter = DateFormat.E(
        AppLanguage.formatLocale(Localizations.localeOf(context).toString()));
    final points = <DashboardPoint>[];
    for (final p in comparison.points) {
      final label = start == null
          ? p.label
          : formatter.format(
              DateTime(start.year, start.month, start.day + p.dayIndex));
      points.add((
        day: label,
        caption: label,
        value: _metric.read(p.thisWeek),
        comparison: _metric.read(p.lastWeek)
      ));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DashboardSwitch(
          labels: {for (final m in DashboardMetric.values) m: m.label(context)},
          current: _metric,
          onSelect: (m) => setState(() => _metric = m)),
      const SizedBox(height: 6),
      DashboardTotals(
          first: (current, _metric.format(now, units)),
          second: (previous, _metric.format(prior, units))),
      if (points.isEmpty)
        UserDashboardWidgetEmpty(
            message: context.mobileText('No weekly comparison data.'),
            icon: Icons.compare_arrows_outlined)
      else
        DashboardChart(
            points: points,
            metric: _metric,
            units: units,
            labels: (current, previous),
            difference: difference),
      if (comparison.sample != null) DashboardSampleNote(comparison.sample!),
    ]);
  }
}
