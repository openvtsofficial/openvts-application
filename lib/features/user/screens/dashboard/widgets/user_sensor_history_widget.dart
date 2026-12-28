import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_spacing.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/widgets/open_vts_date_time_range_selector.dart';
import '../../../controllers/user_providers.dart';
import '../../../models/user_dashboard_model.dart';
import 'user_dashboard_vehicle_selector.dart';
import 'user_dashboard_widget_card.dart';

class UserSensorHistoryWidget extends ConsumerStatefulWidget {
  const UserSensorHistoryWidget({
    required this.config,
    required this.refreshTick,
    super.key,
  });

  final UserDashboardWidgetConfig config;
  final int refreshTick;

  @override
  ConsumerState<UserSensorHistoryWidget> createState() =>
      _UserSensorHistoryWidgetState();
}

class _UserSensorHistoryWidgetState
    extends ConsumerState<UserSensorHistoryWidget> {
  String? _selectedVehicleId;
  String? _selectedSensorId;
  late OpenVtsDateTimeRange _range;
  int _refreshKey = 0;

  @override
  void initState() {
    super.initState();
    _selectedVehicleId = userDashboardPropString(widget.config.props, const [
      'vehicleId',
      'vehicle_id',
    ]);
    _selectedSensorId = userDashboardPropString(widget.config.props, const [
      'sensorId',
      'sensor_id',
    ]);
    _range = _initialRange(widget.config.props);
  }

  @override
  void didUpdateWidget(covariant UserSensorHistoryWidget oldWidget) {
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
      _selectedSensorId = null;
      _refreshKey++;
    });
  }

  void _changeSensor(String? value) {
    if (value == null || value == _selectedSensorId) return;
    setState(() {
      _selectedSensorId = value;
      _refreshKey++;
    });
  }

  void _changeRange(OpenVtsDateTimeRange value) {
    setState(() {
      _range = value.normalized(dateTimeEnabled: true);
      _refreshKey++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final range = _resolvedRange();
    final state = ref.watch(
      userDashboardSensorHistoryProvider(
        UserDashboardSensorHistoryArgs(
          widgetId: widget.config.id,
          refreshKey: _refreshKey,
          vehicleId: _selectedVehicleId,
          sensorId: _selectedSensorId,
          from: range.start,
          to: range.end,
        ),
      ),
    );
    final data = state.valueOrNull;
    return UserDashboardWidgetCard(
      trailing: data == null || data.vehicles.isEmpty
          ? null
          : UserDashboardVehicleSelector(
              compact: true,
              vehicles: data.vehicles,
              value: data.selectedVehicleId,
              onChanged: _changeVehicle,
              includeAll: false,
            ),
      title: context.mobileText('Sensor History'),
      isLoading: state.isLoading,
      onRefresh: _reload,
      child: _buildBody(state),
    );
  }

  Widget _buildBody(
    AsyncValue<
            ({
              List<UserDashboardVehicleOption> vehicles,
              List<UserDashboardSensorOption> sensors,
              String? selectedVehicleId,
              String? selectedSensorId,
              UserDashboardSensorHistory? history,
              String? emptyMessage,
            })>
        state,
  ) {
    if (state.hasError) {
      return UserDashboardWidgetError(
        error: state.error!,
        onRetry: _reload,
      );
    }

    final data = state.valueOrNull;
    if (data == null) {
      return const DashboardLoading(height: 180);
    }

    final history = data.history;
    final selectedSensor = _selectedSensor(data);
    final unit = selectedSensor?.unit ?? history?.sensor?.unit ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (data.sensors.isNotEmpty) ...[
          _SensorSelector(
            sensors: data.sensors,
            value: data.selectedSensorId,
            onChanged: _changeSensor,
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          OpenVtsDateTimeRangeField(
            label: context.mobileText('Range'),
            title: context.mobileText('Sensor History Range'),
            value: _range,
            dateTimeEnabled: true,
            lastDate: DateTime.now(),
            onChanged: _changeRange,
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
        ],
        if (data.emptyMessage != null)
          UserDashboardWidgetEmpty(
            message: data.emptyMessage!,
            icon: Icons.sensors_off_outlined,
          )
        else if (history != null && !history.supported)
          UserDashboardWidgetEmpty(
            message: history.reason ?? 'This sensor history is not supported.',
            icon: Icons.sensors_off_outlined,
          )
        else if (history == null || history.points.isEmpty)
          UserDashboardWidgetEmpty(
            message: context.mobileText('No sensor points for this range.'),
            icon: Icons.show_chart_rounded,
          )
        else ...[
          const SizedBox(height: OpenVtsSpacing.xs),
          _SensorStatsGrid(stats: history.stats, unit: unit),
          const SizedBox(height: OpenVtsSpacing.md),
          _SensorHistoryChart(points: history.points, unit: unit),
        ],
      ],
    );
  }

  static OpenVtsDateTimeRange _initialRange(Map<String, dynamic> props) {
    final from = userDashboardPropDateTime(props, const ['from']);
    final to = userDashboardPropDateTime(props, const ['to']);
    if (from != null || to != null) {
      return OpenVtsDateTimeRange(
        start: from,
        end: to,
      ).normalized(dateTimeEnabled: true);
    }
    return _todayRange();
  }

  static OpenVtsDateTimeRange _todayRange() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    return OpenVtsDateTimeRange(start: start, end: now);
  }

  _ResolvedSensorRange _resolvedRange() {
    final normalizedRange = _range.normalized(dateTimeEnabled: true);
    final fallbackRange = _todayRange();
    final from = normalizedRange.start ?? fallbackRange.start!;
    final to = normalizedRange.end ?? fallbackRange.end!;
    return _ResolvedSensorRange(
      start: from.isAfter(to) ? to : from,
      end: from.isAfter(to) ? from : to,
    );
  }

  static UserDashboardSensorOption? _selectedSensor(
    ({
      List<UserDashboardVehicleOption> vehicles,
      List<UserDashboardSensorOption> sensors,
      String? selectedVehicleId,
      String? selectedSensorId,
      UserDashboardSensorHistory? history,
      String? emptyMessage,
    }) data,
  ) {
    for (final sensor in data.sensors) {
      if (sensor.id == data.selectedSensorId) return sensor;
    }
    return data.history?.sensor;
  }
}

class _SensorSelector extends StatelessWidget {
  const _SensorSelector({
    required this.sensors,
    required this.value,
    required this.onChanged,
  });

  final List<UserDashboardSensorOption> sensors;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: context.mobileText('Sensor'),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: OpenVtsSpacing.sm,
          vertical: OpenVtsSpacing.xs,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(OpenVtsRadius.md),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      items: [
        for (final sensor in sensors)
          DropdownMenuItem<String>(
            value: sensor.id,
            child: Text(
              _label(sensor),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged,
    );
  }

  static String _label(UserDashboardSensorOption sensor) {
    final unit = sensor.unit?.trim();
    if (unit != null && unit.isNotEmpty) return '${sensor.name} ($unit)';
    return sensor.name;
  }
}

class _SensorStatsGrid extends StatelessWidget {
  const _SensorStatsGrid({required this.stats, required this.unit});

  final UserDashboardSensorHistoryStats stats;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final bounds = [
      (context.mobileText('First'), stats.first),
      (context.mobileText('Last'), stats.last),
    ];
    final summary = [
      (context.mobileText('Min'), stats.min),
      (context.mobileText('Avg'), stats.avg),
      (context.mobileText('Max'), stats.max),
    ];
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(builder: (context, box) {
      final large = MediaQuery.textScalerOf(context).scale(14) > 18;
      final numeric = OpenVtsTypography.label
          .copyWith(color: colors.onSurface, fontWeight: FontWeight.w700);
      final meta =
          OpenVtsTypography.meta.copyWith(color: colors.onSurfaceVariant);
      Widget statsRow(List<(String, double?)> values) {
        if (large) {
          return Column(children: [
            for (final (key, value) in values)
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(children: [
                    Expanded(child: Text(key, style: meta)),
                    Flexible(
                        child: Text(_formatSensorValue(value, unit),
                            style: numeric))
                  ])),
          ]);
        }
        return Row(spacing: 8, children: [
          for (final (key, value) in values)
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(key, style: meta),
                  const SizedBox(height: 2),
                  Text(_formatSensorValue(value, unit), style: numeric),
                ])),
        ]);
      }

      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        statsRow(bounds),
        Divider(height: 20, color: colors.outlineVariant),
        statsRow(summary),
      ]);
    });
  }
}

class _SensorHistoryChart extends ConsumerWidget {
  const _SensorHistoryChart({required this.points, required this.unit});

  final List<UserDashboardSensorHistoryPoint> points;
  final String unit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatter = ref.watch(appDateFormatterProvider);
    return SizedBox(
      height: 172,
      child: CustomPaint(
        painter: _SensorHistoryChartPainter(
          points: points,
          unit: unit,
          formatter: formatter,
          ink: Theme.of(context).colorScheme.onSurface,
          gridColor: Theme.of(context).colorScheme.outlineVariant,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class _SensorHistoryChartPainter extends CustomPainter {
  const _SensorHistoryChartPainter({
    required this.points,
    required this.unit,
    required this.formatter,
    required this.ink,
    required this.gridColor,
  });

  final List<UserDashboardSensorHistoryPoint> points;
  final String unit;
  final AppDateFormatter formatter;
  final Color ink;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final validPoints =
        points.where((point) => point.v != null).toList(growable: false);
    if (validPoints.isEmpty || size.width <= 0 || size.height <= 0) return;

    final left = math.min(78.0, size.width * .26);
    const right = 10.0;
    const top = 10.0;
    const bottom = 24.0;
    final chartWidth = math.max(size.width - left - right, 1).toDouble();
    final chartHeight = math.max(size.height - top - bottom, 1).toDouble();
    final minValue = validPoints.fold<double>(
      validPoints.first.v!,
      (minValue, point) => math.min(minValue, point.v!),
    );
    final maxValue = validPoints.fold<double>(
      validPoints.first.v!,
      (maxValue, point) => math.max(maxValue, point.v!),
    );
    final valueSpan = math.max(maxValue - minValue, 1).toDouble();
    final startTime = validPoints.first.t;
    final endTime = validPoints.last.t;
    final timeSpanMs = startTime != null && endTime != null
        ? math.max(endTime.difference(startTime).inMilliseconds, 1)
        : 1;

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    for (var line = 0; line < 4; line++) {
      final y = top + chartHeight * line / 3;
      canvas.drawLine(
        Offset(left, y),
        Offset(size.width - right, y),
        gridPaint,
      );
    }

    final areaPath = Path();
    final linePath = Path();
    final offsets = <Offset>[];
    for (var index = 0; index < validPoints.length; index++) {
      final point = validPoints[index];
      final x = _xForPoint(
        point,
        index,
        validPoints.length,
        startTime,
        timeSpanMs,
        left,
        chartWidth,
      );
      final value = point.v!;
      final y =
          top + chartHeight - chartHeight * ((value - minValue) / valueSpan);
      final offset = Offset(x, y);
      offsets.add(offset);
      if (index == 0) {
        linePath.moveTo(offset.dx, offset.dy);
        areaPath.moveTo(offset.dx, top + chartHeight);
        areaPath.lineTo(offset.dx, offset.dy);
      } else {
        linePath.lineTo(offset.dx, offset.dy);
        areaPath.lineTo(offset.dx, offset.dy);
      }
    }
    areaPath.lineTo(offsets.last.dx, top + chartHeight);
    areaPath.close();

    canvas.drawPath(
      areaPath,
      Paint()
        ..color = ink.withValues(alpha: 0.08)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      linePath,
      Paint()
        ..color = ink
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final pointPaint = Paint()..color = ink;
    for (final offset in offsets.take(24)) {
      canvas.drawCircle(offset, 2.4, pointPaint);
    }

    _paintLabel(
      canvas,
      _axisValue(maxValue),
      const Offset(0, top),
      alignment: TextAlign.left,
    );
    _paintLabel(
      canvas,
      _axisValue(minValue),
      Offset(0, top + chartHeight - 10),
      alignment: TextAlign.left,
    );
    final sameDay = DateUtils.isSameDay(
        validPoints.first.t?.toLocal(), validPoints.last.t?.toLocal());
    String axisTime(DateTime? value) =>
        sameDay ? formatter.formatTime(value) : formatter.formatDate(value);
    if (validPoints.first.t != null) {
      _paintLabel(
        canvas,
        axisTime(validPoints.first.t),
        Offset(left, top + chartHeight + 8),
        alignment: TextAlign.left,
      );
    }
    if (validPoints.length > 1 && validPoints.last.t != null) {
      _paintLabel(
        canvas,
        axisTime(validPoints.last.t),
        Offset(size.width - right, top + chartHeight + 8),
        alignment: TextAlign.right,
      );
    }
  }

  double _xForPoint(
    UserDashboardSensorHistoryPoint point,
    int index,
    int count,
    DateTime? startTime,
    int timeSpanMs,
    double left,
    double chartWidth,
  ) {
    if (point.t != null && startTime != null) {
      final elapsed = point.t!.difference(startTime).inMilliseconds;
      return left + chartWidth * (elapsed / timeSpanMs).clamp(0.0, 1.0);
    }
    final denominator = math.max(count - 1, 1).toDouble();
    return left + chartWidth * index / denominator;
  }

  String _axisValue(double value) {
    final suffix = unit.trim().isEmpty ? '' : ' $unit';
    return '${userDashboardFormatDecimal(value, digits: 1)}$suffix';
  }

  void _paintLabel(
    Canvas canvas,
    String text,
    Offset offset, {
    required TextAlign alignment,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: OpenVtsTypography.meta.copyWith(
          color: ink.withValues(alpha: .8),
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: alignment,
      maxLines: 1,
      ellipsis: '',
    )..layout(maxWidth: offset.dx == 0 ? 58 : 92);

    final dx = switch (alignment) {
      TextAlign.right => offset.dx - painter.width,
      TextAlign.center => offset.dx - painter.width / 2,
      _ => offset.dx,
    };
    painter.paint(canvas, Offset(dx, offset.dy));
  }

  @override
  bool shouldRepaint(covariant _SensorHistoryChartPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.unit != unit ||
        oldDelegate.formatter != formatter ||
        oldDelegate.ink != ink ||
        oldDelegate.gridColor != gridColor;
  }
}

class _ResolvedSensorRange {
  const _ResolvedSensorRange({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

String _formatSensorValue(double? value, String unit) {
  if (value == null) return 'No value';
  final suffix = unit.trim().isEmpty ? '' : ' $unit';
  return '${userDashboardFormatDecimal(value, digits: 2)}$suffix';
}
