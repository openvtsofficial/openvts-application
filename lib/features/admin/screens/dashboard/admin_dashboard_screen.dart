import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/open_vts_colors.dart';
import '../../../../core/theme/open_vts_radius.dart';
import '../../../../core/theme/open_vts_spacing.dart';
import '../../../../core/theme/open_vts_typography.dart';
import '../../../../core/utils/date_time_formatter.dart';
import '../../../../shared/helpers/mobile_text.dart';
import '../../../../shared/widgets/dashboard/open_vts_dashboard_metric_card.dart';
import '../../../../shared/widgets/open_vts_card.dart';
import '../../../../shared/widgets/open_vts_error_view.dart';
import '../../../../shared/widgets/open_vts_loader.dart';
import '../../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../../fleet_list/screens/fleet_list_action.dart';
import '../../controllers/admin_dashboard_controller.dart';
import '../../controllers/admin_providers.dart';
import '../../models/admin_dashboard_model.dart';
import '../../models/admin_dashboard_state.dart';
import 'widgets/admin_growth_chart_card.dart';
import 'widgets/admin_recent_payments_card.dart';
import 'widgets/admin_recent_users_card.dart';
import 'widgets/admin_recent_vehicles_card.dart';
import 'widgets/admin_top_clients_card.dart';
import 'widgets/admin_vehicle_expiry_card.dart';

const DateTimeFormatter _dateFormatter = DateTimeFormatter();
const double _dashboardMaxWidth = 920;

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(adminDashboardControllerProvider);
    final controller = ref.read(adminDashboardControllerProvider.notifier);

    return OpenVtsPageScaffold(
      title: context.mobileText('Dashboard'),
      headerMode: OpenVtsPageHeaderMode.closeable,
      actions: const [FleetListAction()],
      padding: EdgeInsets.zero,
      body: _buildBody(context, state, controller),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AdminDashboardState state,
    AdminDashboardController controller,
  ) {
    if (state.isInitialLoading && !state.hasData) {
      return const OpenVtsLoader();
    }

    if (!state.hasData) {
      return OpenVtsErrorView(
        message: state.errorMessage ?? 'Dashboard could not be loaded.',
        onRetry: () => controller.load(),
      );
    }

    final dashboard = state.dashboard!;

    return RefreshIndicator(
      color: Theme.of(context).colorScheme.primary,
      onRefresh: () => controller.refresh(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: const EdgeInsets.all(OpenVtsSpacing.sm),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _dashboardMaxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (state.isRefreshing)
                    const Padding(
                      padding: EdgeInsets.only(bottom: OpenVtsSpacing.sm),
                      child: LinearProgressIndicator(minHeight: 2),
                    ),
                  if (state.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: OpenVtsSpacing.sm),
                      child: _InlineErrorBanner(
                        message: state.errorMessage!,
                        onRetry: () => controller.refresh(),
                      ),
                    ),
                  _KpiGrid(dashboard: dashboard),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  _VehicleLiveStatusSection(
                    status: dashboard.vehicleLiveStatus,
                    totalVehicles: dashboard.totals.totalVehicles,
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  _RevenueForecastSection(dashboard: dashboard),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  AdminGrowthChartCard(points: dashboard.graph),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  AdminVehicleExpiryCard(
                    expiry: dashboard.expiry,
                    currency: dashboard.selectedCurrency,
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  AdminTopClientsCard(
                    clients: dashboard.topClients,
                    currency: dashboard.selectedCurrency,
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  AdminRecentUsersCard(users: dashboard.recent.users),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  AdminRecentVehiclesCard(vehicles: dashboard.recent.vehicles),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  AdminRecentPaymentsCard(
                    payments: dashboard.recent.payments,
                    fallbackCurrency: dashboard.selectedCurrency,
                  ),
                  const SizedBox(height: OpenVtsSpacing.lg),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.dashboard});

  final AdminDashboardSummary dashboard;

  @override
  Widget build(BuildContext context) {
    final currency = dashboard.selectedCurrency;
    final kpis = <_KpiData>[
      _KpiData(
        title: context.mobileText('All Vehicles'),
        value: formatCompactNumber(dashboard.totals.totalVehicles),
        subtitle: context.mobileText("{value1} registered", {
          'value1': (formatNumber(dashboard.totals.totalVehicles)).toString(),
        }),
        icon: Icons.directions_car_outlined,
      ),
      _KpiData(
        title: context.mobileText('All Users'),
        value: formatCompactNumber(dashboard.totals.totalUsers),
        subtitle: context.mobileText("{value1} registered", {
          'value1': (formatNumber(dashboard.totals.totalUsers)).toString(),
        }),
        icon: Icons.group_outlined,
      ),
      _KpiData(
        title: context.mobileText('Last Month Revenue'),
        value: formatCurrency(dashboard.revenue.lastMonthRevenue, currency),
        icon: _currencyIcon(currency),
      ),
      _KpiData(
        title: context.mobileText('Pending Payments'),
        value: formatCurrency(dashboard.revenue.pendingAmount, currency),
        subtitle: context.mobileText("{value1} invoices", {
          'value1': (dashboard.revenue.pendingCount).toString(),
        }),
        icon: Icons.credit_card_outlined,
      ),
      _KpiData(
        title: context.mobileText('Vehicle Expiry'),
        value: '${dashboard.expiry.thisWeek} / ${dashboard.expiry.thisMonth}',
        subtitle: context.mobileText('wk / mo'),
        icon: Icons.calendar_today_outlined,
      ),
      _KpiData(
        title: context.mobileText('Device Installs'),
        value: formatCompactNumber(dashboard.installs.thisMonth),
        subtitle: context.mobileText('this month'),
        icon: Icons.build_outlined,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = OpenVtsDashboardMetricCard.gridColumns(
          context,
          constraints.maxWidth,
        );

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kpis.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: OpenVtsSpacing.sm,
            crossAxisSpacing: OpenVtsSpacing.sm,
            mainAxisExtent: OpenVtsDashboardMetricCard.gridExtent(context),
          ),
          itemBuilder: (context, index) => _KpiCard(data: kpis[index]),
        );
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({required this.data});

  final _KpiData data;

  @override
  Widget build(BuildContext context) {
    return OpenVtsDashboardMetricCard(
      title: data.title,
      value: data.value,
      icon: data.icon,
      subtitle: data.subtitle,
    );
  }
}

class _VehicleLiveStatusSection extends StatelessWidget {
  const _VehicleLiveStatusSection({
    required this.status,
    required this.totalVehicles,
  });

  final AdminVehicleLiveStatus status;
  final int totalVehicles;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final segments = <_StatusSegment>[
      _StatusSegment(
        label: context.mobileText('Connected'),
        value: status.connected,
        icon: Icons.wifi_rounded,
        color: isDark ? const Color(0xFFE7E7E7) : const Color(0xFF181818),
      ),
      _StatusSegment(
        label: context.mobileText('Running'),
        value: status.running,
        icon: Icons.speed_outlined,
        color: isDark ? const Color(0xFFA2A2A2) : const Color(0xFF404040),
      ),
      _StatusSegment(
        label: context.mobileText('Stop'),
        value: status.stop,
        icon: Icons.pause_circle_outline_rounded,
        color: isDark ? const Color(0xFF727272) : const Color(0xFF727272),
      ),
      _StatusSegment(
        label: context.mobileText('Inactive'),
        value: status.inactive,
        icon: Icons.warning_amber_rounded,
        color: isDark ? const Color(0xFF535353) : const Color(0xFFA6A6A6),
      ),
      _StatusSegment(
        label: context.mobileText('No Data'),
        value: status.noData,
        icon: Icons.storage_outlined,
        color: isDark ? const Color(0xFF404040) : const Color(0xFFDDDDDD),
      ),
    ];
    final barTotal = math.max(status.installedDevices, 1);

    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: Icon(
                  Icons.directions_car_outlined,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              Flexible(
                child: Text(
                  context.mobileText('Vehicle Live Status'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: OpenVtsTypography.label.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: Text(
                  'LIVE',
                  style: OpenVtsTypography.meta.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Wrap(
            spacing: OpenVtsSpacing.xs,
            runSpacing: OpenVtsSpacing.xs,
            children: [
              _MetricPill(
                label: context.mobileText('Vehicles'),
                value: formatNumber(totalVehicles),
                icon: Icons.directions_car_outlined,
              ),
              _MetricPill(
                label: context.mobileText('Devices'),
                value: formatNumber(status.installedDevices),
                icon: Icons.memory_outlined,
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Wrap(
            spacing: OpenVtsSpacing.xs,
            runSpacing: OpenVtsSpacing.xs,
            children: [
              for (final segment in segments)
                _StatusPill(
                  label: segment.label,
                  value: segment.value,
                  icon: segment.icon,
                ),
              _StatusPill(
                label: context.mobileText('No Device'),
                value: status.noDevice,
                icon: Icons.wifi_off_outlined,
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
            child: SizedBox(
              height: 10,
              child: ColoredBox(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Row(
                  children: [
                    for (final segment in segments)
                      if (segment.value > 0)
                        Expanded(
                          flex: math.max(
                            1,
                            ((segment.value / barTotal) * 1000).round(),
                          ),
                          child: ColoredBox(color: segment.color),
                        ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          Wrap(
            spacing: OpenVtsSpacing.sm,
            runSpacing: OpenVtsSpacing.xxs,
            children: [
              for (final segment in segments)
                _StatusLegendItem(
                  label: segment.label,
                  percent: _statusPercent(segment.value, barTotal),
                  color: segment.color,
                ),
              if (status.noDevice > 0)
                _StatusLegendItem(
                  label: context.mobileText('No Device'),
                  count: status.noDevice,
                  color: Theme.of(context).colorScheme.outline,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RevenueForecastSection extends StatelessWidget {
  const _RevenueForecastSection({required this.dashboard});

  final AdminDashboardSummary dashboard;

  @override
  Widget build(BuildContext context) {
    final revenue = dashboard.revenue;
    final currency = dashboard.selectedCurrency;
    final currentMonthRevenue = revenue.thisMonthRevenue;
    final target = revenue.projectedThisMonth;
    final projected = revenue.projectedThisMonth;
    final collectedPct = _progressPercent(currentMonthRevenue, target);
    final projectedPct = _progressPercent(projected, target);
    final delta = projected - target;

    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: Icon(
                  Icons.trending_up_rounded,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              Flexible(
                child: Text(
                  context.mobileText('Revenue Forecast'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: OpenVtsTypography.label.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: _PrimaryValueBlock(
                  label: context.mobileText('This month'),
                  value: formatCurrency(currentMonthRevenue, currency),
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.sm),
              _InlineMetric(
                label: context.mobileText('Target'),
                value: formatCurrency(target, currency),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Row(
            children: [
              Text(
                context.mobileText("{value1}% collected", {
                  'value1': (collectedPct.round()).toString(),
                }),
                style: OpenVtsTypography.meta.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.sm),
              Expanded(
                child: Text(
                  context.mobileText("Projected {value1}", {
                    'value1': (formatCurrency(projected, currency)).toString(),
                  }),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: OpenVtsTypography.meta.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          _RevenueProgressBar(
            collectedPct: collectedPct,
            projectedPct: projectedPct,
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Row(
            children: [
              _RevenueLegendItem(
                label: context.mobileText('Collected'),
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: OpenVtsSpacing.sm),
              _RevenueLegendItem(
                label: context.mobileText('Projected'),
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.45),
              ),
              const SizedBox(width: OpenVtsSpacing.sm),
              Expanded(
                child: Text(
                  context.mobileText("Delta {value1}", {
                    'value1': (formatCurrency(delta, currency)).toString(),
                  }),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: OpenVtsTypography.meta.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    _InfoRow(
                      label: context.mobileText('Last month revenue'),
                      value: formatCurrency(revenue.lastMonthRevenue, currency),
                    ),
                    _InfoRow(
                      label: context.mobileText('Pending payments'),
                      value:
                          '${formatCurrency(revenue.pendingAmount, currency)} · '
                          '${revenue.pendingCount} invoices',
                    ),
                  ],
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.sm),
              OutlinedButton.icon(
                onPressed: () => context.push(RoutePaths.adminPayments),
                style: OutlinedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: OpenVtsSpacing.xs,
                    vertical: 8,
                  ),
                  foregroundColor: Theme.of(context).colorScheme.onSurface,
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                  textStyle: OpenVtsTypography.meta.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                icon: const Icon(Icons.arrow_forward_rounded, size: 15),
                label: Text(context.mobileText('View Payments')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: OpenVtsSpacing.xs,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.md),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Theme.of(context).colorScheme.outline),
          const SizedBox(width: OpenVtsSpacing.xxs),
          Flexible(
              child: Text(
            label,
            style: OpenVtsTypography.meta.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          )),
          const SizedBox(width: OpenVtsSpacing.xxs),
          Flexible(
              child: Text(
            value,
            style: OpenVtsTypography.meta.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          )),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final int value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(OpenVtsRadius.md),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: OpenVtsSpacing.xxs),
          Flexible(
              child: Text(
            label,
            style: OpenVtsTypography.meta.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
            ),
          )),
          const SizedBox(width: OpenVtsSpacing.xxs),
          Flexible(
              child: Text(
            formatNumber(value),
            style: OpenVtsTypography.meta.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          )),
        ],
      ),
    );
  }
}

class _StatusLegendItem extends StatelessWidget {
  const _StatusLegendItem({
    required this.label,
    required this.color,
    this.percent,
    this.count,
  });

  final String label;
  final Color color;
  final int? percent;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final trailing = count == null ? '$percent%' : formatNumber(count!);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: OpenVtsSpacing.xxs),
        Text(
          '$label · $trailing',
          style: OpenVtsTypography.meta.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _RevenueProgressBar extends StatelessWidget {
  const _RevenueProgressBar({
    required this.collectedPct,
    required this.projectedPct,
  });

  final double collectedPct;
  final double projectedPct;

  @override
  Widget build(BuildContext context) {
    final markerLeft = (projectedPct.clamp(0, 100) / 100).toDouble();

    return SizedBox(
      height: 12,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final markerDx = (constraints.maxWidth * markerLeft).clamp(
            1.0,
            constraints.maxWidth - 2,
          );

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                top: 2,
                bottom: 2,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
                  child: ColoredBox(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor:
                            (collectedPct.clamp(0, 100) / 100).toDouble(),
                        child: ColoredBox(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: markerDx - 1,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 2,
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RevenueLegendItem extends StatelessWidget {
  const _RevenueLegendItem({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: OpenVtsSpacing.xxs),
        Text(
          label,
          style: OpenVtsTypography.meta.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _PrimaryValueBlock extends StatelessWidget {
  const _PrimaryValueBlock({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: OpenVtsTypography.meta.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            maxLines: 1,
            style: OpenVtsTypography.numeric.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _InlineMetric extends StatelessWidget {
  const _InlineMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: OpenVtsTypography.meta.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerRight,
          child: Text(
            value,
            maxLines: 1,
            style: OpenVtsTypography.label.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: OpenVtsSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: OpenVtsTypography.meta.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: OpenVtsSpacing.sm),
          Flexible(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: OpenVtsTypography.meta.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineErrorBanner extends StatelessWidget {
  const _InlineErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: OpenVtsColors.error.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(OpenVtsRadius.md),
        border: Border.all(color: OpenVtsColors.error.withValues(alpha: 0.18)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(OpenVtsSpacing.sm),
        child: Row(
          children: [
            const Icon(
              Icons.info_outline_rounded,
              size: 16,
              color: OpenVtsColors.error,
            ),
            const SizedBox(width: OpenVtsSpacing.xs),
            Expanded(
              child: Text(
                message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: OpenVtsTypography.meta.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              child: Text(context.mobileText('Retry')),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiData {
  const _KpiData({
    required this.title,
    required this.value,
    required this.icon,
    this.subtitle,
  });

  final String title;
  final String value;
  final IconData icon;
  final String? subtitle;
}

class _StatusSegment {
  const _StatusSegment({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;
}

const Set<String> _knownCurrencyCodes = <String>{
  'AED',
  'AUD',
  'CAD',
  'CHF',
  'CNY',
  'EUR',
  'GBP',
  'INR',
  'JPY',
  'NZD',
  'SAR',
  'SGD',
  'USD',
};

String formatCurrency(num value, String currency) {
  final code = _normalizeCurrencyCode(currency);
  final locale = code == 'INR' ? 'en_IN' : 'en_US';
  final number = NumberFormat.decimalPattern(locale).format(value.round());

  if (!_knownCurrencyCodes.contains(code)) {
    return '$code $number';
  }

  try {
    return NumberFormat.simpleCurrency(
      locale: locale,
      name: code,
      decimalDigits: 0,
    ).format(value);
  } catch (_) {
    return '$code $number';
  }
}

String formatCompactNumber(num value) {
  return NumberFormat.compact(locale: 'en_IN').format(value);
}

String formatNumber(num value) {
  return NumberFormat.decimalPattern('en_IN').format(value);
}

String formatDateSafe(DateTime? value) {
  if (value == null) {
    return '-';
  }
  return _dateFormatter.formatDate(value.toLocal());
}

String formatTimeSafe(DateTime? value) {
  if (value == null) {
    return '-';
  }
  return _dateFormatter.formatTime(value.toLocal());
}

String _normalizeCurrencyCode(String currency) {
  final raw = currency.trim().toUpperCase();
  const aliases = <String, String>{
    'CA': 'CAD',
    'US': 'USD',
    'IN': 'INR',
    'EU': 'EUR',
    'GB': 'GBP',
    'AE': 'AED',
  };
  return aliases[raw] ?? (raw.isEmpty ? 'USD' : raw);
}

IconData _currencyIcon(String currency) {
  return _normalizeCurrencyCode(currency) == 'INR'
      ? Icons.currency_rupee_rounded
      : Icons.account_balance_wallet_outlined;
}

int _statusPercent(int value, int total) {
  if (total <= 0) {
    return 0;
  }
  return ((value / total) * 100).clamp(0, 100).round();
}

double _progressPercent(num value, num total) {
  if (total <= 0) {
    return 0;
  }
  return ((value / total) * 100).clamp(0, 100).toDouble();
}
