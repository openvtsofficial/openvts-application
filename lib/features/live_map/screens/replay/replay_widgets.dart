part of '../live_map_screen.dart';

class _ReplayEndpointMarker extends StatelessWidget {
  const _ReplayEndpointMarker({required this.isStart});

  final bool isStart;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = isDark
        ? (isStart ? scheme.surface : scheme.surfaceContainerHighest)
        : (isStart ? const Color(0xFF111827) : const Color(0xFF27272A));

    return Center(
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: fill,
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark ? scheme.onSurface : Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.16),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          isStart ? Icons.trip_origin_rounded : Icons.flag_rounded,
          size: 13,
          color: isDark ? scheme.onSurface : Colors.white,
        ),
      ),
    );
  }
}

String _stopTitle(BuildContext context, SuperadminReplayStopMarker visit) {
  final type = visit.isIdle
      ? context.widgetL10n.fleetIdle
      : context.widgetL10n.routeBuilderWaypoint;
  return '$type #${visit.number}';
}

typedef _StopLayout = ({
  ReplayStopLocation location,
  Offset anchor,
  Rect target
});

/// Move only the numbered heads of nearby pins. Lines remain anchored to the
/// recorded positions. Use local screen cells instead of comparing every pair.
class _ReplayStopLayer extends StatelessWidget {
  const _ReplayStopLayer(
      {required this.stops,
      required this.onTap,
      this.history = false,
      this.selectedNumber});
  final bool history;
  final int? selectedNumber;
  final List<ReplayStopLocation> stops;
  final ValueChanged<ReplayStopLocation> onTap;

  @override
  Widget build(BuildContext context) {
    final map = MapCamera.of(context);
    final viewport = Rect.fromLTWH(0, 0, map.size.x, map.size.y);
    final visible = viewport.inflate(48);
    final safe = MediaQuery.paddingOf(context).deflateRect(viewport);
    final toolbar =
        _MapToolLayout(safe.height, replay: !history, history: history)
            .playbackBounds(safe);
    final origin = map.pixelOrigin;
    final occupied = <(int, int), List<Rect>>{};
    final pins = <_StopLayout>[];

    // Non-overlapping rects bound each bucket. The search has a fixed radius
    // even for thousands of visits at a depot.
    bool reserve(Rect target) {
      if (toolbar.overlaps(target)) return false;
      final x = (target.center.dx / 112).floor();
      final y = (target.center.dy / 48).floor();
      for (var col = x - 1; col <= x + 1; col++) {
        for (var row = y - 1; row <= y + 1; row++) {
          final nearby = occupied[(col, row)];
          if (nearby != null && nearby.any(target.overlaps)) return false;
        }
      }
      (occupied[(x, y)] ??= []).add(target);
      return true;
    }

    for (final location in stops) {
      final projected = map.project(
              LatLng(location.first.latitude, location.first.longitude)) -
          origin;
      final anchor = Offset(projected.x, projected.y);
      if (!visible.contains(anchor)) continue;
      final width = math.max(48.0, location.label.length * 9.0 + 18);
      final shift = width + 4;
      Rect box(double dx, double dy) => Rect.fromCenter(
          center: anchor + Offset(dx, dy), width: width, height: 48);
      final standard = box(0, history ? -42 : -32);
      var target = standard;
      if (!reserve(standard)) {
        // When the nearby space is full, retain the first accessible
        // alternative instead of falling back underneath the toolbar.
        final blocked = toolbar.overlaps(standard);
        Rect? fallback;
        // Check the closest positions first, then a second ring for
        // dense stops. Only construct boxes until we find a free spot.
        const offsets = <(int, double)>[
          (-1, -24),
          (1, -24),
          (0, 34),
          (-1, 28),
          (1, 28),
          (0, -82),
          (-1, -76),
          (1, -76),
          (0, 82),
          (-1, 82),
          (1, 82),
          (-2, -24),
          (2, -24),
          (-2, 28),
          (2, 28),
          (0, -134),
          (-1, -134),
          (1, -134),
          (-2, -76),
          (2, -76),
          (-2, 82),
          (2, 82),
          (-2, -134),
          (2, -134),
        ];
        for (final (column, dy) in offsets) {
          final alternative = box(column * shift, dy);
          if (alternative.left < 0 ||
              alternative.right > viewport.right ||
              alternative.top < 0 ||
              alternative.bottom > viewport.bottom) {
            continue;
          }
          if (toolbar.overlaps(alternative)) continue;
          if (blocked) fallback ??= alternative;
          if (reserve(alternative)) {
            target = alternative;
            break;
          }
        }
        if (blocked && target == standard && fallback != null) {
          target = fallback;
        }
      }
      pins.add((location: location, anchor: anchor, target: target));
    }
    if (selectedNumber != null) {
      final index =
          pins.indexWhere((pin) => pin.location.first.number == selectedNumber);
      if (index >= 0) pins.add(pins.removeAt(index));
    }
    return MobileLayerTransformer(
      child: Stack(
        children: [
          Positioned.fill(
              child: IgnorePointer(
                  child: CustomPaint(
                      painter:
                          _StopLines(pins, Theme.of(context).colorScheme)))),
          for (final pin in pins)
            Positioned.fromRect(
              key: ValueKey(pin.location.first.number),
              rect: pin.target,
              child: _ReplayStopPin(
                  location: pin.location,
                  history: history,
                  selected: pin.location.first.number == selectedNumber,
                  onTap: () => onTap(pin.location)),
            ),
        ],
      ),
    );
  }
}

class _StopLines extends CustomPainter {
  const _StopLines(this.pins, this.scheme);
  final List<_StopLayout> pins;
  final ColorScheme scheme;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()..strokeCap = StrokeCap.round;
    for (final pin in pins) {
      canvas.drawLine(
          pin.anchor,
          pin.target.center,
          line
            ..color = scheme.surface
            ..strokeWidth = 5);
      canvas.drawLine(
          pin.anchor,
          pin.target.center,
          line
            ..color = scheme.onSurface
            ..strokeWidth = 2.5);
    }
  }

  @override
  bool shouldRepaint(_StopLines previous) =>
      previous.pins != pins || previous.scheme != scheme;
}

class _ReplayStopPin extends StatelessWidget {
  const _ReplayStopPin(
      {required this.location,
      required this.onTap,
      required this.history,
      required this.selected});
  final bool history;
  final bool selected;

  final ReplayStopLocation location;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = location.visits.length - 1;
    return Semantics(
      button: true,
      label:
          '${_stopTitle(context, location.first)}${extra > 0 ? ' +$extra' : ''}',
      child: GestureDetector(
        key: ValueKey(
            '${history ? 'history' : 'replay'}-stop-${location.first.number}'),
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ExcludeSemantics(
          child: Center(
            child: Container(
              height: 32,
              constraints: const BoxConstraints(minWidth: 32),
              padding: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                color: selected ? scheme.surface : scheme.onSurface,
                border: Border.all(
                    color: selected ? scheme.onSurface : scheme.surface,
                    width: selected ? 3 : 2),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: scheme.shadow.withValues(alpha: .2),
                      blurRadius: 4,
                      offset: const Offset(0, 2))
                ],
              ),
              child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(location.label,
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                          color: selected ? scheme.onSurface : scheme.surface,
                          fontSize: 13,
                          fontWeight: FontWeight.w800))),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReplayStopDetails extends ConsumerWidget {
  const _ReplayStopDetails({required this.location, required this.imei});

  final ReplayStopLocation location;
  final String imei;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final visits = location.visits;
    final lat = location.first.latitude, lng = location.first.longitude;
    final address =
        ref.watch(replayStopAddressProvider(imei, lat, lng)).valueOrNull;
    final dates = ref.watch(appDateFormatterProvider);
    final multiple = visits.length > 1;
    return SafeArea(
      top: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 6, 4),
          child: Row(children: [
            Expanded(
                child: Text(
                    multiple
                        ? '${context.mobileText('Stops')} · ${visits.length}'
                        : _stopTitle(context, location.first),
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700))),
            IconButton(
              key: const ValueKey('replay-stop-close'),
              tooltip: context.widgetL10n.close,
              icon: const Icon(Icons.close_rounded, size: 20),
              style: IconButton.styleFrom(minimumSize: const Size.square(48)),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ]),
        ),
        const Divider(height: 1),
        Flexible(
          child: ListView.builder(
            shrinkWrap: true,
            primary: false,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
            itemCount: visits.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Row(children: [
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (address != null && address.trim().isNotEmpty)
                        Text(address,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      Text(
                          '${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}',
                          textDirection: TextDirection.ltr,
                          style: theme.textTheme.bodySmall),
                    ],
                  )),
                  IconButton(
                      tooltip:
                          '${context.mobileText('Navigate')} · Google Maps',
                      onPressed: () =>
                          _openVehicleNavigation(context, lat, lng),
                      icon: const Icon(Icons.near_me_outlined, size: 21)),
                ]);
              }
              final visit = visits[index - 1];
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Divider(height: 18),
                    Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        spacing: 12,
                        runSpacing: 4,
                        children: [
                          Text(
                              multiple
                                  ? _stopTitle(context, visit)
                                  : context.mobileText('Duration'),
                              style: theme.textTheme.titleSmall),
                          Text(_formatReplayStopDuration(visit.duration),
                              style: theme.textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700)),
                        ]),
                    for (final pair in [
                      (context.mobileText('From'), visit.startTime),
                      (context.mobileText('To'), visit.endTime)
                    ])
                      Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              spacing: 12,
                              children: [
                                Text(pair.$1, style: theme.textTheme.bodySmall),
                                Text(
                                    pair.$2 == null
                                        ? '—'
                                        : dates.formatDateTimeWithSeconds(
                                            pair.$2!),
                                    style: theme.textTheme.bodyMedium),
                              ])),
                  ]);
            },
          ),
        ),
      ]),
    );
  }
}

class _ReplayMovingMarker extends StatelessWidget {
  const _ReplayMovingMarker({required this.courseDegrees});

  final double? courseDegrees;

  @override
  Widget build(BuildContext context) {
    final angle = ((courseDegrees ?? 0) % 360) * math.pi / 180;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isDark
                  ? scheme.surface.withValues(alpha: 0.92)
                  : Colors.white.withValues(alpha: 0.92),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
          ),
          Transform.rotate(
            angle: angle,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: scheme.onSurface,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.navigation_rounded,
                size: 17,
                color: scheme.surface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReplayInfoHud extends StatelessWidget {
  const _ReplayInfoHud({
    required this.vehicleName,
    required this.point,
    required this.tripDistanceKm,
    required this.engineHours,
  });

  final String? vehicleName;
  final SuperadminReplayPoint point;
  final double? tripDistanceKm;
  final double? engineHours;

  @override
  Widget build(BuildContext context) {
    final displayName =
        vehicleName?.trim().isNotEmpty == true ? vehicleName!.trim() : 'Replay';
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 236),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isDark
              ? scheme.surface.withValues(alpha: 0.98)
              : const Color(0xFFFFFFFF).withValues(alpha: 0.98),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isDark ? scheme.outlineVariant : const Color(0xFFE6E8EC),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ReplayMiniSpeedometer(speedKph: point.speedKph),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: scheme.onSurface,
                            height: 1.08,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _formatReplayControlTime(point.effectiveTime),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurfaceVariant,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 1),
                              child: Text(
                                context.mobileText('Trip'),
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onSurfaceVariant,
                                  height: 1,
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                _formatReplayDistanceKm(tripDistanceKm),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                  color: scheme.onSurface,
                                  height: 1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Container(
                height: 1,
                color: isDark ? scheme.outlineVariant : const Color(0xFFEDEFF3),
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: _ReplayHudStat(
                      label: context.mobileText('Odometer'),
                      value: _formatReplayOdometer(point.odometer),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 12,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    color: isDark
                        ? scheme.outlineVariant
                        : const Color(0xFFE5E7EB),
                  ),
                  Expanded(
                    flex: 5,
                    child: _ReplayHudStat(
                      label: context.mobileText('Engine Hours'),
                      value: _formatReplayHours(engineHours),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReplayHudStat extends StatelessWidget {
  const _ReplayHudStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w800,
            color: scheme.onSurfaceVariant,
            height: 1,
          ),
        ),
        const SizedBox(height: 3),
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              maxLines: 1,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: scheme.onSurface,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ReplayMiniSpeedometer extends ConsumerWidget {
  const _ReplayMiniSpeedometer({required this.speedKph});

  final double? speedKph;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speed = (speedKph ?? 0).clamp(0, 120).toDouble();
    final uf = ref.watch(unitFormatterProvider);
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: 64,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 3,
            top: 0,
            right: 3,
            height: 38,
            child: CustomPaint(
              painter: _ReplayMiniSpeedometerPainter(
                speedKph: speed,
                colorScheme: scheme,
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 0,
            right: 0,
            child: Text(
              _formatReplayNumber(speed, speed >= 10 ? 0 : 1),
              textAlign: TextAlign.center,
              maxLines: 1,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w900,
                color: scheme.onSurface,
                height: 1,
              ),
            ),
          ),
          Positioned(
            top: 30,
            left: 0,
            right: 0,
            child: Text(
              uf.speedLabel,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: scheme.onSurfaceVariant,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReplayMiniSpeedometerPainter extends CustomPainter {
  const _ReplayMiniSpeedometerPainter({
    required this.speedKph,
    required this.colorScheme,
  });

  final double speedKph;
  final ColorScheme colorScheme;

  @override
  void paint(Canvas canvas, Size size) {
    final progress = (speedKph / 120).clamp(0.0, 1.0).toDouble();
    final arcRect = Rect.fromLTWH(7, 6, size.width - 14, size.width - 14);
    const startAngle = math.pi;
    const sweepAngle = math.pi;
    final center = arcRect.center;
    final backgroundPaint = Paint()
      ..color = colorScheme.outlineVariant
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final activePaint = Paint()
      ..color = colorScheme.onSurface
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final tickPaint = Paint()
      ..color = colorScheme.outlineVariant
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    final radius = arcRect.width / 2;

    canvas.drawArc(arcRect, startAngle, sweepAngle, false, backgroundPaint);
    canvas.drawArc(
      arcRect,
      startAngle,
      sweepAngle * progress,
      false,
      activePaint,
    );

    for (final tickProgress in const [0.0, 0.25, 0.5, 0.75, 1.0]) {
      final tickAngle = startAngle + (sweepAngle * tickProgress);
      final outer = Offset(
        center.dx + math.cos(tickAngle) * (radius - 5),
        center.dy + math.sin(tickAngle) * (radius - 5),
      );
      final inner = Offset(
        center.dx + math.cos(tickAngle) * (radius - 8),
        center.dy + math.sin(tickAngle) * (radius - 8),
      );
      canvas.drawLine(inner, outer, tickPaint);
    }

    final indicatorAngle = startAngle + (sweepAngle * progress);
    final indicatorCenter = Offset(
      center.dx + math.cos(indicatorAngle) * radius,
      center.dy + math.sin(indicatorAngle) * radius,
    );
    canvas.drawCircle(
      indicatorCenter,
      3.5,
      Paint()..color = colorScheme.surface,
    );
    canvas.drawCircle(
      indicatorCenter,
      2.2,
      Paint()..color = colorScheme.onSurface,
    );
  }

  @override
  bool shouldRepaint(covariant _ReplayMiniSpeedometerPainter oldDelegate) {
    return oldDelegate.speedKph != speedKph ||
        oldDelegate.colorScheme != colorScheme;
  }
}

class _ReplayControlDrawer extends StatelessWidget {
  const _ReplayControlDrawer({
    required this.surfaceKey,
    required this.points,
    required this.index,
    required this.isPlaying,
    required this.speed,
    required this.onSeek,
    required this.onSkipStart,
    required this.onTogglePlayback,
    required this.onSkipEnd,
    required this.onSpeedChanged,
    required this.camera,
    required this.linked,
    required this.onClear,
  });

  final GlobalKey surfaceKey;
  final List<SuperadminReplayPoint> points;
  final int index;
  final bool isPlaying;
  final double speed;
  final ValueChanged<int> onSeek;
  final VoidCallback onSkipStart;
  final VoidCallback onTogglePlayback;
  final VoidCallback onSkipEnd;
  final ValueChanged<double> onSpeedChanged;
  final Widget? camera;
  final bool linked;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final maxIndex = points.isEmpty ? 0 : points.length - 1;
    final clampedIndex = index < 0
        ? 0
        : index > maxIndex
            ? maxIndex
            : index;
    final sliderMax = math.max(1, maxIndex).toDouble();
    final canPlay = points.length > 1;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return IgnorePointer(
      ignoring: points.isEmpty,
      child: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: DecoratedBox(
            key: surfaceKey,
            decoration: BoxDecoration(
              color: isDark ? scheme.surface : Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              border: Border(
                top: BorderSide(
                  color: isDark
                      ? scheme.outlineVariant
                      : Colors.black.withValues(alpha: 0.08),
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark
                          ? scheme.outlineVariant
                          : Colors.black.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 4),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: scheme.onSurface,
                      inactiveTrackColor: scheme.outlineVariant,
                      thumbColor: scheme.onSurface,
                      overlayColor: scheme.onSurface.withValues(alpha: 0.12),
                      trackHeight: 3,
                    ),
                    child: Slider(
                      min: 0,
                      max: sliderMax,
                      divisions: maxIndex > 0 ? maxIndex : null,
                      value: clampedIndex.toDouble(),
                      onChanged:
                          canPlay ? (value) => onSeek(value.round()) : null,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            points.isEmpty
                                ? '--'
                                : _formatReplayControlTime(
                                    points.first.effectiveTime,
                                  ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _replayControlMetaStyle(scheme: scheme),
                          ),
                        ),
                        Text(
                          points.isEmpty
                              ? '0 / 0'
                              : '${clampedIndex + 1} / ${points.length}',
                          style: _replayControlMetaStyle(
                            scheme: scheme,
                            weight: FontWeight.w800,
                            color: scheme.onSurface,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            points.isEmpty
                                ? '--'
                                : _formatReplayControlTime(
                                    points.last.effectiveTime,
                                  ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: _replayControlMetaStyle(scheme: scheme),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      if (camera != null) camera!,
                      _ReplayControlIconButton(
                        icon: Icons.skip_previous_rounded,
                        tooltip: context.mobileText('Skip start'),
                        onTap: canPlay ? onSkipStart : null,
                      ),
                      const SizedBox(width: 8),
                      _ReplayControlIconButton(
                        icon: isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        tooltip: isPlaying
                            ? context.mobileText('Pause')
                            : context.mobileText('Play'),
                        filled: true,
                        onTap: canPlay ? onTogglePlayback : null,
                      ),
                      const SizedBox(width: 8),
                      _ReplayControlIconButton(
                        icon: Icons.skip_next_rounded,
                        tooltip: context.mobileText('Skip end'),
                        onTap: canPlay ? onSkipEnd : null,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _ReplaySpeedSelector(
                            speed: speed,
                            video: linked,
                            compact: camera != null,
                            onChanged: onSpeedChanged,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _ReplayControlIconButton(
                        icon: Icons.close_rounded,
                        tooltip: context.mobileText('Clear replay'),
                        onTap: onClear,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReplayControlIconButton extends StatelessWidget {
  const _ReplayControlIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.filled = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onTap != null;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Ink(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: filled
                  ? scheme.onSurface
                  : isDark
                      ? scheme.surface
                      : const Color(0xFFFFFFFF),
              shape: BoxShape.circle,
              border: Border.all(
                color: filled
                    ? scheme.onSurface.withValues(alpha: 0.12)
                    : isDark
                        ? scheme.outlineVariant
                        : const Color(0xFFE5E7EB),
              ),
              boxShadow: isEnabled
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              icon,
              size: 22,
              color: filled
                  ? scheme.surface
                  : isEnabled
                      ? scheme.onSurface
                      : scheme.outlineVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _ReplaySpeedSelector extends StatelessWidget {
  const _ReplaySpeedSelector(
      {required this.speed,
      required this.onChanged,
      required this.video,
      required this.compact});

  final double speed;
  final bool video;
  final bool compact;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PopupMenuButton<double>(
      tooltip: context.mobileText('Replay speed'),
      onSelected: onChanged,
      color: isDark ? scheme.surface : Colors.white,
      itemBuilder: (context) => video
          ? [
              for (final rate in VideoReplay.speeds)
                PopupMenuItem<double>(
                    value: rate.toDouble(), child: Text('$rate×'))
            ]
          : _replaySpeedOptions
              .map(
                (option) => PopupMenuItem<double>(
                  value: option.value,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 18,
                        child: option.value == speed
                            ? Icon(
                                Icons.check_rounded,
                                size: 16,
                                color: scheme.onSurface,
                              )
                            : null,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.mobileText("{value1} {value2}x", {
                          'value1':
                              (context.mobileText(option.label)).toString(),
                          'value2': (option.value.toInt()).toString(),
                        }),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(growable: false),
      child: Container(
        height: 38,
        padding: EdgeInsets.symmetric(horizontal: compact ? 4 : 11),
        decoration: BoxDecoration(
          color: isDark ? scheme.surfaceContainer : const Color(0xFFF7F7F8),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isDark ? scheme.outlineVariant : const Color(0xFFE5E7EB),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!compact) ...[
              Icon(Icons.speed_rounded,
                  size: 15, color: scheme.onSurfaceVariant),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                video || compact
                    ? '${speed.toInt()}×'
                    : _replaySpeedLabel(context, speed),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_up_rounded,
              size: 16,
              color: scheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
