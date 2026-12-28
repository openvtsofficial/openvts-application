import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/unit_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../models/user_dashboard_model.dart';

enum DashboardMetric {
  distance,
  hours;

  double read(UserDashboardMetricPair pair) =>
      this == distance ? pair.drivenKm : pair.engineHours;
  String label(BuildContext context) => this == distance
      ? context.mobileText('Distance')
      : context.mobileText('Engine hours');
  String format(double value, UnitFormatter units) {
    final number = this == distance ? units.distanceFromKm(value) : value;
    return '${NumberFormat("#,##0.0").format(number)} ${this == distance ? units.distanceLabel : "h"}';
  }
}

class DashboardSwitch<T> extends StatelessWidget {
  const DashboardSwitch(
      {super.key,
      required this.labels,
      required this.current,
      required this.onSelect});
  final Map<T, String> labels;
  final T current;
  final ValueChanged<T> onSelect;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(builder: (context, box) {
      final scale = MediaQuery.textScalerOf(context).scale(12);
      final perRow =
          box.maxWidth / labels.length < scale * 5.5 ? 1 : labels.length;
      return Material(
          color: colors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(OpenVtsRadius.md),
          child: Wrap(children: [
            for (final e in labels.entries)
              SizedBox(
                  width: box.maxWidth / perRow,
                  child: Semantics(
                      selected: e.key == current,
                      button: true,
                      child: InkWell(
                          borderRadius: BorderRadius.circular(OpenVtsRadius.md),
                          onTap: () => onSelect(e.key),
                          child: Container(
                            alignment: Alignment.center,
                            constraints: const BoxConstraints(minHeight: 42),
                            margin: const EdgeInsets.all(3),
                            padding: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 4),
                            decoration: BoxDecoration(
                                color: e.key == current
                                    ? colors.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10)),
                            child: Text(e.value,
                                textAlign: TextAlign.center,
                                style: OpenVtsTypography.meta.copyWith(
                                    color: e.key == current
                                        ? colors.onPrimary
                                        : colors.onSurfaceVariant,
                                    fontWeight: FontWeight.w600)),
                          ))))
          ]));
    });
  }
}

class DashboardTotals extends StatelessWidget {
  const DashboardTotals(
      {super.key,
      required this.first,
      required this.second,
      this.selected,
      this.onTap});
  final (String, String) first, second;
  final int? selected;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final selectable = onTap != null;
    Widget metric(int i) {
      final (label, amount) = i == 0 ? first : second;
      final active = selected == i;
      final value = Container(
          padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 6, 9),
          decoration: selectable
              ? BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          color:
                              active ? colors.onSurface : colors.outlineVariant,
                          width: active ? 2 : 1)))
              : null,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(spacing: 6, children: [
                  if (!selectable)
                    Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                            color: i == 0
                                ? colors.onSurface
                                : colors.onSurfaceVariant.withValues(alpha: .5),
                            borderRadius: BorderRadius.circular(3))),
                  Expanded(
                      child: Text(label,
                          style: OpenVtsTypography.label.copyWith(
                              color: active
                                  ? colors.onSurface
                                  : colors.onSurfaceVariant,
                              fontWeight: FontWeight.w500))),
                ]),
                const SizedBox(height: 4),
                FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(amount,
                        style: OpenVtsTypography.titleMedium.copyWith(
                            color: !selectable || active
                                ? colors.onSurface
                                : colors.onSurfaceVariant,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -.7))),
              ]));
      if (!selectable) return value;
      return Semantics(
          button: true,
          selected: active,
          child: InkWell(onTap: () => onTap!(i), child: value));
    }

    return LayoutBuilder(builder: (context, box) {
      if (MediaQuery.textScalerOf(context).scale(14) > 21 ||
          box.maxWidth < 244) {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [metric(0), metric(1)]);
      }
      return IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Expanded(child: metric(0)),
        const SizedBox(width: 14),
        Expanded(child: metric(1))
      ]));
    });
  }
}

typedef DashboardPoint = ({
  String day,
  String caption,
  double value,
  double? comparison
});

/// One adjustable control spans the whole plot. Horizontal movement chooses a
/// day while vertical drags stay available to the dashboard's scroll view.
class DashboardChart extends StatefulWidget {
  const DashboardChart(
      {super.key,
      required this.points,
      required this.metric,
      required this.units,
      this.labels,
      this.difference});
  final List<DashboardPoint> points;
  final DashboardMetric metric;
  final UnitFormatter units;
  final (String, String)? labels;
  final String? difference;
  @override
  State<DashboardChart> createState() => _DashboardChartState();
}

class _DashboardChartState extends State<DashboardChart> {
  int? _selected;
  @override
  void didUpdateWidget(DashboardChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.points.length != widget.points.length ||
        oldWidget.points.firstOrNull?.caption !=
            widget.points.firstOrNull?.caption) {
      _selected = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final points = widget.points;
    if (points.isEmpty) return const SizedBox.shrink();
    final colors = Theme.of(context).colorScheme;
    final peak = points.fold(
        0.0, (m, p) => math.max(m, math.max(p.value, p.comparison ?? 0)));
    final labels = widget.labels;
    final formatter = widget.metric;
    String detail(int i) {
      final p = points[i];
      final a = formatter.format(p.value, widget.units);
      final b = p.comparison;
      return labels == null || b == null
          ? '${p.caption}  ·  $a'
          : '${p.caption}  ·  ${labels.$1} $a  ·  ${labels.$2} ${formatter.format(b, widget.units)}';
    }

    final scale = MediaQuery.textScalerOf(context).scale(12);
    return LayoutBuilder(builder: (context, box) {
      final rtl = Directionality.of(context) == TextDirection.rtl;
      final col = box.maxWidth / points.length;
      if (col < scale * 2.15 || scale > 18) {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (int i = 0; i < points.length; i++)
                Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: Text(detail(i), style: OpenVtsTypography.label))
            ]);
      }
      void locate(double x, {bool toggle = false}) {
        final index = ((rtl ? box.maxWidth - x : x) / col)
            .floor()
            .clamp(0, points.length - 1);
        setState(() => _selected = toggle && _selected == index ? null : index);
      }

      final active = _selected;
      Widget bar(int i, double value, bool previous) {
        final ratio = peak == 0 ? 0.0 : (value / peak).clamp(0.0, 1.0);
        final base = previous
            ? colors.onSurfaceVariant.withValues(alpha: .5)
            : colors.onSurface;
        return Container(
            width: math.min(labels == null ? 24.0 : 14.0,
                col * (labels == null ? .52 : .29)),
            height: ratio == 0 ? 0 : math.max(2, ratio * 94),
            decoration: BoxDecoration(
                color: active != null && active != i
                    ? base.withValues(alpha: previous ? .22 : .42)
                    : base,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(5))));
      }

      Widget columns(
        Widget Function(int i, DashboardPoint point) build, {
        CrossAxisAlignment alignment = CrossAxisAlignment.center,
      }) {
        return Row(crossAxisAlignment: alignment, children: [
          for (final (i, point) in points.indexed)
            Expanded(child: build(i, point)),
        ]);
      }

      Widget caption(String value, {bool emphasized = false}) {
        return Center(
            child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(value,
              style: OpenVtsTypography.meta.copyWith(
                color: emphasized ? colors.onSurface : colors.onSurfaceVariant,
                fontWeight: emphasized ? FontWeight.w700 : FontWeight.w500,
              )),
        ));
      }

      Widget summary() {
        if (active == null && labels == null && peak > 0) {
          final compact = NumberFormat.compact();
          return columns((i, p) {
            final converted = formatter == DashboardMetric.distance
                ? widget.units.distanceFromKm(p.value)
                : p.value;
            return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: caption(compact.format(converted)));
          });
        }
        // A completed week of zeros is different from a missing series.
        final text = active != null
            ? detail(active)
            : peak == 0
                ? '${points.first.caption} – ${points.last.caption}  ·  ${formatter.format(0, widget.units)}'
                : widget.difference ?? '';
        return Text(text,
            textAlign: TextAlign.center,
            style: OpenVtsTypography.meta.copyWith(
              color:
                  active == null ? colors.onSurfaceVariant : colors.onSurface,
              fontWeight: active == null ? FontWeight.w500 : FontWeight.w600,
            ));
      }

      Widget plot() {
        if (peak == 0) {
          return SizedBox(
              height: 16,
              child: Stack(alignment: Alignment.center, children: [
                Divider(color: colors.outlineVariant, height: 1),
                columns((i, p) => Center(
                        child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: active == i ? colors.onSurface : colors.surface,
                        border: Border.all(
                            color: colors.onSurfaceVariant, width: 1.4),
                      ),
                    ))),
              ]));
        }
        return SizedBox(
            height: 96,
            child: Stack(children: [
              for (final y in [0.0, 48.0, 95.0])
                Positioned(
                    top: y,
                    left: 0,
                    right: 0,
                    child: Divider(
                        height: 1,
                        color: colors.outlineVariant.withValues(alpha: .65))),
              Positioned.fill(
                child: columns(
                    (i, p) => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          spacing: 3,
                          children: [
                            bar(i, p.value, false),
                            if (p.comparison != null)
                              bar(i, p.comparison!, true),
                          ],
                        ),
                    alignment: CrossAxisAlignment.end),
              ),
            ]));
      }

      final next = (active ?? -1) + 1;
      final previous = (active ?? points.length) - 1;
      return Semantics(
        label: formatter.label(context),
        value: active == null
            ? points.asMap().keys.map(detail).join(', ')
            : detail(active),
        increasedValue: next < points.length ? detail(next) : null,
        decreasedValue: previous >= 0 ? detail(previous) : null,
        onIncrease: next < points.length
            ? () => setState(() => _selected = next)
            : null,
        onDecrease:
            previous >= 0 ? () => setState(() => _selected = previous) : null,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (d) => locate(d.localPosition.dx, toggle: true),
          onHorizontalDragStart: (d) => locate(d.localPosition.dx),
          onHorizontalDragUpdate: (d) => locate(d.localPosition.dx),
          child: Column(children: [
            ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 32),
                child: Center(child: summary())),
            plot(),
            const SizedBox(height: 8),
            columns((i, p) => caption(p.day, emphasized: active == i)),
          ]),
        ),
      );
    });
  }
}
