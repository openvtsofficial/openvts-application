import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../controllers/user_providers.dart';
import '../../../models/user_dashboard_model.dart';
import 'user_dashboard_widget_card.dart';

class UserFleetStatusWidget extends ConsumerStatefulWidget {
  const UserFleetStatusWidget({
    required this.config,
    required this.refreshTick,
    super.key,
  });

  final UserDashboardWidgetConfig config;
  final int refreshTick;

  @override
  ConsumerState<UserFleetStatusWidget> createState() =>
      _UserFleetStatusWidgetState();
}

class _UserFleetStatusWidgetState extends ConsumerState<UserFleetStatusWidget> {
  int _refreshKey = 0;

  @override
  void didUpdateWidget(covariant UserFleetStatusWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick ||
        oldWidget.config.id != widget.config.id) {
      _reload();
    }
  }

  void _reload() => setState(() => _refreshKey++);

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      userDashboardFleetStatusProvider(
        UserDashboardRefreshArgs(
          widgetId: widget.config.id,
          refreshKey: _refreshKey,
        ),
      ),
    );
    final data = state.valueOrNull;
    final ready = data != null && !state.hasError;
    return UserDashboardWidgetCard(
        title: context.mobileText('Fleet Status'),
        isLoading: state.isLoading,
        onRefresh: _reload,
        trailing: ready && data.updatedAt != null
            ? _SnapshotTime(data.updatedAt!)
            : null,
        child: state.hasError
            ? UserDashboardWidgetError(error: state.error!, onRetry: _reload)
            : data == null
                ? const DashboardLoading(height: 213)
                : _FleetOverview(data));
  }
}

class _SnapshotTime extends ConsumerWidget {
  const _SnapshotTime(this.at);
  final DateTime at;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(appDateFormatterProvider);
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final today = DateUtils.isSameDay(at.toLocal(), DateTime.now());
    return Tooltip(
        message: date.formatDateTimeWithSeconds(at),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.schedule_rounded, size: 14, color: muted),
          const SizedBox(width: 5),
          Flexible(
              child: Text(today ? date.formatTime(at) : date.formatDate(at),
                  style: OpenVtsTypography.meta
                      .copyWith(color: muted, fontWeight: FontWeight.w500))),
        ]));
  }
}

typedef _Slice = ({String label, int count, Color color});

class _FleetOverview extends StatelessWidget {
  const _FleetOverview(this.data);
  final UserDashboardFleetStatus data;
  @override
  Widget build(BuildContext context) {
    final buckets = data.buckets;
    final total = data.totalVehicles > 0
        ? data.totalVehicles
        : math.max(data.withDevice, buckets.total) +
            data.noDevice +
            data.serviceRestricted;
    // Connected is a separate measure. Running and Idle are already included
    // in that count, so adding it to a slice would double-count devices.
    final statuses = [
      (context.mobileText('Running'), buckets.running),
      (context.mobileText('Idle'), buckets.idle),
      (context.mobileText('Stopped'), buckets.stopped),
      (context.mobileText('Inactive'), buckets.inactive),
      (context.mobileText('No data'), buckets.noData),
      (context.mobileText('No device'), data.noDevice),
      if (data.serviceRestricted > 0)
        (context.mobileText('Restricted'), data.serviceRestricted),
    ];
    final colors = Theme.of(context).colorScheme;
    final ink = colors.onSurface;
    final muted = colors.onSurfaceVariant;
    final surface = colors.surface;
    final slices = <_Slice>[
      for (final (i, status) in statuses.indexed)
        (
          label: status.$1,
          count: status.$2,
          color: Color.lerp(ink, surface, i * .68 / (statuses.length - 1))!
        ),
    ];
    final open = DashboardLinks.of(context)?.openMap;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      LayoutBuilder(builder: (context, box) {
        final small = box.maxWidth < 275 ||
            MediaQuery.textScalerOf(context).scale(13) > 15;
        final diameter = small ? 132.0 : math.min(154.0, box.maxWidth * .41);
        final ring = Semantics(
            label:
                '${userDashboardFormatNumber(total)} ${context.mobileText("Vehicles")}',
            excludeSemantics: true,
            child: SizedBox.square(
                dimension: diameter,
                child: CustomPaint(
                    painter: _FleetRing(
                        slices, total, colors.surfaceContainerHighest),
                    child: Center(
                        child: SizedBox(
                            width: diameter * .68,
                            child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(userDashboardFormatNumber(total),
                                          style: TextStyle(
                                              color: ink,
                                              fontSize: 34,
                                              height: 1.1,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: -1.6)),
                                      const SizedBox(height: 3),
                                      Text(context.mobileText('Vehicles'),
                                          style: OpenVtsTypography.meta
                                              .copyWith(color: muted)),
                                    ])))))));
        final legend = Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const {
              0: FixedColumnWidth(14),
              1: FlexColumnWidth(),
              2: IntrinsicColumnWidth(),
              3: IntrinsicColumnWidth()
            },
            children: [
              for (final s in slices)
                TableRow(children: [
                  Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: DecoratedBox(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, color: s.color),
                          child: const SizedBox.square(dimension: 8))),
                  Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(s.label,
                          style: OpenVtsTypography.meta.copyWith(
                              color: ink, fontWeight: FontWeight.w500))),
                  Padding(
                      padding: const EdgeInsetsDirectional.only(start: 4),
                      child: Text(userDashboardFormatNumber(s.count),
                          textAlign: TextAlign.end,
                          style: OpenVtsTypography.label.copyWith(
                              color: ink,
                              fontWeight: FontWeight.w700,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ]))),
                  Padding(
                      padding: const EdgeInsetsDirectional.only(start: 10),
                      child: Text(
                          total == 0
                              ? '—'
                              : NumberFormat('0.#%').format(s.count / total),
                          textAlign: TextAlign.end,
                          style: OpenVtsTypography.meta.copyWith(
                              color: muted,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ]))),
                ])
            ]);
        if (small) {
          return Column(children: [ring, const SizedBox(height: 12), legend]);
        }
        return Row(children: [
          ring,
          const SizedBox(width: 16),
          Expanded(child: legend)
        ]);
      }),
      const SizedBox(height: 14),
      Divider(height: 1, color: colors.outlineVariant),
      const SizedBox(height: 8),
      LayoutBuilder(builder: (context, box) {
        final counts = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                  '${userDashboardFormatNumber(buckets.connected)} ${context.mobileText("Connected")}',
                  style: OpenVtsTypography.body
                      .copyWith(color: ink, fontWeight: FontWeight.w600)),
              Text(
                  '${userDashboardFormatNumber(data.withDevice)} ${context.mobileText("With device")}',
                  style: OpenVtsTypography.meta.copyWith(color: muted)),
            ]);
        if (open == null) return counts;
        final button = TextButton.icon(
            onPressed: open,
            style: TextButton.styleFrom(
                backgroundColor: ink,
                foregroundColor: surface,
                minimumSize: const Size(0, 36),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
                tapTargetSize: MaterialTapTargetSize.padded),
            icon: const Icon(Icons.map_outlined, size: 17),
            label: Text(context.mobileText('Open map'),
                style: OpenVtsTypography.label
                    .copyWith(fontWeight: FontWeight.w600)));
        if (MediaQuery.textScalerOf(context).scale(13) > 16 ||
            box.maxWidth < 264) {
          return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [counts, const SizedBox(height: 8), button]);
        }
        return Row(children: [
          Expanded(child: counts),
          const SizedBox(width: 8),
          Flexible(
              child: Align(
                  alignment: AlignmentDirectional.centerEnd, child: button))
        ]);
      }),
    ]);
  }
}

class _FleetRing extends CustomPainter {
  const _FleetRing(this.slices, this.total, this.trackColor);
  final Color trackColor;
  final List<_Slice> slices;
  final int total;
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * .20;
    final bounds = Rect.fromCircle(center: center, radius: radius * .89);
    canvas.drawOval(bounds, paint..color = trackColor);
    if (total <= 0) return;
    var cursor = -math.pi / 2;
    for (final s in slices) {
      if (s.count <= 0) continue;
      final arc = math.pi * 2 * s.count / total;
      final gap = s.count == total ? 0.0 : math.min(.048, arc * .2);
      canvas.drawArc(
          bounds, cursor + gap / 2, arc - gap, false, paint..color = s.color);
      cursor += arc;
    }
  }

  @override
  bool shouldRepaint(_FleetRing oldDelegate) =>
      oldDelegate.total != total ||
      oldDelegate.trackColor != trackColor ||
      !listEquals(oldDelegate.slices, slices);
}
