import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../core/localization/app_language.dart';
import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../core/utils/unit_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../controllers/user_providers.dart';
import '../../../models/user_dashboard_model.dart';
import 'user_dashboard_chart.dart';
import 'user_dashboard_vehicle_selector.dart';
import 'user_dashboard_widget_card.dart';

class UserUsageLast7DaysWidget extends ConsumerStatefulWidget {
  const UserUsageLast7DaysWidget({
    required this.config,
    required this.refreshTick,
    super.key,
  });

  final UserDashboardWidgetConfig config;
  final int refreshTick;

  @override
  ConsumerState<UserUsageLast7DaysWidget> createState() =>
      _UserUsageLast7DaysWidgetState();
}

class _UserUsageLast7DaysWidgetState
    extends ConsumerState<UserUsageLast7DaysWidget> {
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
  void didUpdateWidget(covariant UserUsageLast7DaysWidget oldWidget) {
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
      userDashboardUsageProvider(
        UserDashboardVehicleScopedArgs(
          widgetId: widget.config.id,
          refreshKey: _refreshKey,
          vehicleId: _selectedVehicleId == 'all' ? null : _selectedVehicleId,
        ),
      ),
    );
    final data = state.valueOrNull;
    final series = data?.usage;
    return UserDashboardWidgetCard(
        title: context.mobileText('7-Day Usage'),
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

  Widget _content(UserDashboardUsageLast7Days usage, UnitFormatter units) {
    final totals = usage.totals;
    final locale =
        AppLanguage.formatLocale(Localizations.localeOf(context).toString());
    final dow = DateFormat.E(locale);
    const full = DateTimeFormatter();
    final points = <DashboardPoint>[];
    for (final p in usage.points) {
      final date = DateTime.tryParse(p.day);
      points.add((
        day: date == null ? p.label : dow.format(date),
        caption: date == null ? p.label : full.formatMonthDay(date),
        value: _metric == DashboardMetric.distance ? p.drivenKm : p.engineHours,
        comparison: null
      ));
    }
    (String, String) summary(DashboardMetric m) =>
        (m.label(context), m.format(m.read(totals), units));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DashboardTotals(
          first: summary(DashboardMetric.distance),
          second: summary(DashboardMetric.hours),
          selected: _metric.index,
          onTap: (i) => setState(() => _metric = DashboardMetric.values[i])),
      const SizedBox(height: 6),
      if (points.isEmpty)
        UserDashboardWidgetEmpty(
            message:
                context.mobileText('No usage data for the selected range.'),
            icon: Icons.bar_chart_rounded)
      else
        DashboardChart(points: points, metric: _metric, units: units),
      if (usage.sample != null) DashboardSampleNote(usage.sample!),
    ]);
  }
}
