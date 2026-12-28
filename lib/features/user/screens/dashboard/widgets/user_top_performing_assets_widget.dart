import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/unit_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../controllers/user_providers.dart';
import '../../../models/user_dashboard_model.dart';
import 'user_dashboard_chart.dart';
import 'user_dashboard_widget_card.dart';

class UserTopPerformingAssetsWidget extends ConsumerStatefulWidget {
  const UserTopPerformingAssetsWidget({
    required this.config,
    required this.refreshTick,
    super.key,
  });

  final UserDashboardWidgetConfig config;
  final int refreshTick;

  @override
  ConsumerState<UserTopPerformingAssetsWidget> createState() =>
      _UserTopPerformingAssetsWidgetState();
}

class _UserTopPerformingAssetsWidgetState
    extends ConsumerState<UserTopPerformingAssetsWidget> {
  _TopAssetsRange _range = _TopAssetsRange.today;
  int _refreshKey = 0;

  // Resolved once per range selection / refresh so build() never calls
  // DateTime.now() and accidentally shifts the provider identity.
  late DateTime _resolvedFrom;
  late DateTime _resolvedTo;

  @override
  void initState() {
    super.initState();
    final r = _range.resolve();
    _resolvedFrom = r.from;
    _resolvedTo = r.to;
  }

  @override
  void didUpdateWidget(covariant UserTopPerformingAssetsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick ||
        oldWidget.config.id != widget.config.id) {
      _reload();
    }
  }

  void _reload() {
    final r = _range.resolve();
    setState(() {
      _resolvedFrom = r.from;
      _resolvedTo = r.to;
      _refreshKey++;
    });
  }

  void _changeRange(_TopAssetsRange value) {
    if (value == _range) return;
    final r = value.resolve();
    setState(() {
      _range = value;
      _resolvedFrom = r.from;
      _resolvedTo = r.to;
      _refreshKey++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      userDashboardTopAssetsProvider(
        UserDashboardTopAssetsArgs(
          widgetId: widget.config.id,
          refreshKey: _refreshKey,
          from: _resolvedFrom,
          to: _resolvedTo,
          limit:
              userDashboardPropInt(widget.config.props, const ['limit']) ?? 10,
        ),
      ),
    );
    return UserDashboardWidgetCard(
      title: context.mobileText('Top Performing Assets'),
      isLoading: state.isLoading,
      onRefresh: _reload,
      child: _buildBody(state),
    );
  }

  Widget _buildBody(AsyncValue<UserDashboardTopAssets> state) {
    if (state.hasError) {
      return UserDashboardWidgetError(error: state.error!, onRetry: _reload);
    }
    final data = state.valueOrNull;
    if (data == null) return const DashboardLoading();
    final units = ref.watch(unitFormatterProvider);
    final peak = data.items.fold(0.0, (m, item) => math.max(m, item.drivenKm));
    final track = DashboardLinks.of(context)?.track;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DashboardSwitch(
          labels: {
            _TopAssetsRange.today: context.mobileText('Today'),
            _TopAssetsRange.last7Days: context.mobileText('Last 7 Days'),
            _TopAssetsRange.last30Days: context.mobileText('Last 30 Days'),
          },
          current: _range,
          onSelect: _changeRange,
        ),
        const SizedBox(height: 8),
        if (data.items.isEmpty)
          UserDashboardWidgetEmpty(
            message: context.mobileText('No top assets for this range.'),
            icon: Icons.route_outlined,
          ),
        for (final (i, item) in data.items.indexed)
          _AssetRow(
            rank: i + 1,
            item: item,
            distance: DashboardMetric.distance.format(item.drivenKm, units),
            fraction: peak <= 0 ? 0 : (item.drivenKm / peak).clamp(0.0, 1.0),
            onTap: track == null || item.vehicleId.isEmpty
                ? null
                : () => track(item.vehicleId),
          ),
        if (data.sample != null) DashboardSampleNote(data.sample!),
      ],
    );
  }
}

class _AssetRow extends StatelessWidget {
  const _AssetRow(
      {required this.rank,
      required this.item,
      required this.distance,
      required this.fraction,
      required this.onTap});

  final int rank;
  final UserDashboardTopAssetItem item;
  final String distance;
  final double fraction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final names = <String>{
      item.vehicleName.trim(),
      item.plateNumber?.trim() ?? '',
    }..remove('');
    if (names.isEmpty) {
      names.add(item.imei.isNotEmpty ? item.imei : item.vehicleId);
    }
    final label = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(names.first,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: OpenVtsTypography.label.copyWith(
                color: colors.onSurface, fontWeight: FontWeight.w600)),
        if (names.length > 1)
          Text(names.last,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: OpenVtsTypography.meta
                  .copyWith(color: colors.onSurfaceVariant)),
      ],
    );
    final value = Text(distance,
        style: OpenVtsTypography.label
            .copyWith(color: colors.onSurface, fontWeight: FontWeight.w700));
    return Semantics(
      button: onTap != null,
      hint: onTap == null ? null : context.mobileText('Open map'),
      child: InkWell(
        borderRadius: BorderRadius.circular(OpenVtsRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(spacing: 10, children: [
            SizedBox(
                width: 26,
                child: Text(rank.toString().padLeft(2, '0'),
                    style: OpenVtsTypography.meta.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600))),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                  if (MediaQuery.textScalerOf(context).scale(14) > 18)
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [label, value])
                  else
                    Row(spacing: 8, children: [Expanded(child: label), value]),
                  const SizedBox(height: 8),
                  ExcludeSemantics(
                    child: LinearProgressIndicator(
                      value: fraction,
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(4),
                      backgroundColor: colors.surfaceContainerHighest,
                      color: colors.onSurface,
                    ),
                  ),
                ])),
            if (onTap != null)
              Icon(Icons.chevron_right_rounded,
                  size: 17, color: colors.onSurfaceVariant),
          ]),
        ),
      ),
    );
  }
}

enum _TopAssetsRange {
  today,
  last7Days,
  last30Days;

  _ResolvedRange resolve() {
    final now = DateTime.now();
    switch (this) {
      case _TopAssetsRange.today:
        return _ResolvedRange(
          from: DateTime(now.year, now.month, now.day),
          to: now,
        );
      case _TopAssetsRange.last7Days:
        return _ResolvedRange(
          from: now.subtract(const Duration(days: 7)),
          to: now,
        );
      case _TopAssetsRange.last30Days:
        return _ResolvedRange(
          from: now.subtract(const Duration(days: 30)),
          to: now,
        );
    }
  }
}

class _ResolvedRange {
  const _ResolvedRange({required this.from, required this.to});

  final DateTime from;
  final DateTime to;
}
