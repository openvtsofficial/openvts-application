import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/errors/error_mapper.dart';
import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_spacing.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../models/user_dashboard_model.dart';

class UserDashboardWidgetCard extends StatelessWidget {
  const UserDashboardWidgetCard({
    required this.title,
    required this.child,
    this.isLoading = false,
    this.onRefresh,
    this.trailing,
    super.key,
  });

  final String title;
  final Widget child;
  final bool isLoading;
  final VoidCallback? onRefresh;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final ink = colors.onSurface;
    final muted = colors.onSurfaceVariant;
    final refresh = onRefresh == null
        ? const SizedBox(width: 8)
        : IconButton(
            tooltip: context.mobileText('Refresh widget'),
            onPressed: isLoading ? null : onRefresh,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            color: muted,
            iconSize: 18,
            icon: isLoading
                ? SizedBox.square(
                    dimension: 16,
                    child:
                        CircularProgressIndicator(color: muted, strokeWidth: 2))
                : const Icon(Icons.refresh_rounded));
    final heading = Semantics(
        header: true,
        child: Text(title,
            style: OpenVtsTypography.titleSmall.copyWith(
                color: ink,
                fontSize: 17,
                letterSpacing: -.45,
                fontWeight: FontWeight.w700)));
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(OpenVtsRadius.xl),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 2, 0),
            child: LayoutBuilder(builder: (context, box) {
              final stacked = trailing != null &&
                  (MediaQuery.textScalerOf(context).scale(14) > 17 ||
                      box.maxWidth < 275);
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Expanded(child: heading),
                      if (!stacked && trailing != null)
                        ConstrainedBox(
                            constraints:
                                BoxConstraints(maxWidth: box.maxWidth * .42),
                            child: trailing!),
                      refresh,
                    ]),
                    if (stacked)
                      Padding(
                          padding: const EdgeInsetsDirectional.only(end: 14),
                          child: trailing),
                  ]);
            })),
        Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16), child: child),
      ]),
    );
  }
}

/// Dashboard destinations are only supplied by the authorized User page.
class DashboardLinks extends InheritedWidget {
  const DashboardLinks(
      {super.key,
      required this.openMap,
      required this.track,
      required super.child});
  final VoidCallback? openMap;
  final ValueChanged<String>? track;
  static DashboardLinks? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DashboardLinks>();
  @override
  bool updateShouldNotify(DashboardLinks oldWidget) =>
      oldWidget.openMap != openMap || oldWidget.track != track;
}

class DashboardSampleNote extends StatelessWidget {
  const DashboardSampleNote(this.sample, {super.key});
  final DashboardSample sample;
  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Row(spacing: 6, children: [
          Icon(Icons.info_outline_rounded, size: 15, color: muted),
          Expanded(
              child: Text(
                  '${context.mobileText("Recent activity")} · ${userDashboardFormatNumber(sample.selected)} / ${userDashboardFormatNumber(sample.available)} ${context.mobileText("Vehicles").toLowerCase()}',
                  style: OpenVtsTypography.meta.copyWith(color: muted))),
        ]));
  }
}

/// A static placeholder avoids reanimating a busy dashboard on every tick.
class DashboardLoading extends StatelessWidget {
  const DashboardLoading({super.key, this.height = 158});
  final double height;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
        height: height,
        decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(OpenVtsRadius.md)));
  }
}

class UserDashboardWidgetError extends StatelessWidget {
  const UserDashboardWidgetError({
    required this.error,
    this.onRetry,
    super.key,
  });

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final failure = ErrorMapper.from(error);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(OpenVtsRadius.md),
        border: Border.all(color: colorScheme.error.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline_rounded, size: 17, color: colorScheme.error),
          const SizedBox(width: OpenVtsSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.mobileText(failure.message),
                  style: OpenVtsTypography.meta.copyWith(
                    color: colorScheme.onErrorContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (onRetry != null && failure.canRetry)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: onRetry,
                      style: TextButton.styleFrom(
                        minimumSize: const Size(52, 48),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: const EdgeInsets.symmetric(
                          horizontal: OpenVtsSpacing.xs,
                        ),
                      ),
                      child: Text(context.mobileText('Retry')),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UserDashboardWidgetEmpty extends StatelessWidget {
  const UserDashboardWidgetEmpty({
    required this.message,
    this.icon = Icons.inbox_outlined,
    super.key,
  });

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: OpenVtsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: colorScheme.outline),
          const SizedBox(height: OpenVtsSpacing.xs),
          Text(
            message,
            textAlign: TextAlign.center,
            style: OpenVtsTypography.meta.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class UserDashboardMetricTile extends StatelessWidget {
  const UserDashboardMetricTile({
    required this.label,
    required this.value,
    this.subtitle,
    super.key,
  });

  final String label;
  final String value;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.md),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: OpenVtsTypography.meta.copyWith(
              color: colorScheme.outline,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              maxLines: 1,
              style: OpenVtsTypography.numeric.copyWith(
                color: colorScheme.onSurface,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: OpenVtsTypography.meta.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class UserDashboardMiniBar extends StatelessWidget {
  const UserDashboardMiniBar({
    required this.label,
    required this.value,
    required this.total,
    this.color,
    this.trailing,
    super.key,
  });

  final String label;
  final num value;
  final num total;
  final Color? color;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final denominator = math.max(total.toDouble(), 1);
    final percent = (value.toDouble() / denominator).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: OpenVtsTypography.meta.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: OpenVtsSpacing.sm),
            Text(
              trailing ?? userDashboardFormatNumber(value),
              style: OpenVtsTypography.meta.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 7,
            color: color ?? colorScheme.primary,
            backgroundColor: colorScheme.surfaceContainerHighest,
          ),
        ),
      ],
    );
  }
}

String userDashboardFormatNumber(num value) {
  return NumberFormat.decimalPattern().format(value.round());
}

String userDashboardFormatCompact(num value) {
  return NumberFormat.compact().format(value);
}

String userDashboardFormatDecimal(num value, {int digits = 1}) {
  return value.toStringAsFixed(digits);
}

String userDashboardFormatDistance(num km) {
  return '${userDashboardFormatDecimal(km)} km';
}

String userDashboardFormatHours(num hours) {
  return '${userDashboardFormatDecimal(hours)} h';
}

String userDashboardFormatDateTime(
  DateTime? value, {
  AppDateFormatter? formatter,
}) {
  if (value == null) return 'Not updated yet';
  if (formatter != null) return formatter.formatDateTime(value);
  return const DateTimeFormatter().formatDateTime(value);
}

String userDashboardFormatShortTime(
  DateTime? value, {
  AppDateFormatter? formatter,
}) {
  if (value == null) return 'No time';
  if (formatter != null) {
    return DateUtils.isSameDay(value.toLocal(), DateTime.now())
        ? formatter.formatTime(value)
        : formatter.formatDateTime(value);
  }
  return const DateTimeFormatter().formatDateTime(value);
}

String? userDashboardPropString(Map<String, dynamic> props, List<String> keys) {
  for (final key in keys) {
    final value = props[key];
    if (value == null) continue;
    final text = value.toString().trim();
    if (text.isNotEmpty) return text;
  }
  return null;
}

int? userDashboardPropInt(Map<String, dynamic> props, List<String> keys) {
  final value = userDashboardPropString(props, keys);
  return value == null ? null : int.tryParse(value);
}

DateTime? userDashboardPropDateTime(
  Map<String, dynamic> props,
  List<String> keys,
) {
  final value = userDashboardPropString(props, keys);
  return value == null ? null : DateTime.tryParse(value);
}

DateTime userDashboardDefaultRangeStart({int days = 7}) {
  final now = DateTime.now();
  return now.subtract(Duration(days: days));
}

DateTime userDashboardDefaultRangeEnd() {
  return DateTime.now();
}
