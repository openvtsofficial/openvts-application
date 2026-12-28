part of '../live_map_screen.dart';

class _SingleVehicleTrackingStatus extends ConsumerWidget {
  const _SingleVehicleTrackingStatus({
    required this.vehicle,
    required this.isConnected,
  });

  final VehicleSummary? vehicle;
  final bool isConnected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final units = ref.watch(unitFormatterProvider);
    final dates = ref.watch(appDateFormatterProvider);
    final scheme = Theme.of(context).colorScheme;
    final vehicle = this.vehicle;
    final fixTime = vehicle?.locationServerTime;
    final detail = vehicle == null
        ? context.mobileText('Waiting for vehicle…')
        : vehicle.licenseBlocked
            ? context.mobileText('Tracking unavailable: license blocked')
            : vehicle.serviceBlocked
                ? context.mobileText('Tracking unavailable: service blocked')
                : vehicle.imei.trim().isEmpty
                    ? context.mobileText('No tracking device assigned')
                    : fixTime == null
                        ? vehicle.hasValidLocation
                            ? context.mobileText('GPS timestamp unavailable')
                            : context.mobileText('Waiting for GPS location')
                        : '${context.mobileText('Last GPS')}: ${dates.formatDateTimeWithSeconds(fixTime)}';
    return Material(
      color: scheme.surface,
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        key: const ValueKey('single-vehicle-tracking-status'),
        constraints: BoxConstraints(
          minHeight: 48,
          maxWidth: math.min(
            280,
            math.max(120, MediaQuery.sizeOf(context).width - 88),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Tooltip(
              message: isConnected
                  ? context.mobileText('Live connection connected')
                  : context.mobileText('Live tracking reconnecting…'),
              child: Icon(
                isConnected ? Icons.sensors_rounded : Icons.sync_rounded,
                size: 18,
                color: isConnected ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vehicle == null
                        ? context.mobileText('Vehicle tracking')
                        : _vehicleDisplayName(vehicle),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    detail,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: scheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  if (vehicle != null &&
                      !vehicle.serviceBlocked &&
                      !vehicle.licenseBlocked &&
                      vehicle.imei.isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Wrap(spacing: 12, runSpacing: 4, children: [
                      _TrackingMetric(
                          Icons.speed_rounded,
                          context.widgetL10n.fleetSpeed,
                          _mapSpeed(vehicle, units)),
                      _TrackingMetric(
                          Icons.route_outlined,
                          context.widgetL10n.fleetDistanceToday,
                          '${context.widgetL10n.dateRangeToday} · ${_mapDistance(vehicle.distanceKm, units, decimals: 2)}'),
                    ]),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackingMetric extends StatelessWidget {
  const _TrackingMetric(this.icon, this.label, this.value);
  final IconData icon;
  final String label, value;
  @override
  Widget build(BuildContext context) => Tooltip(
      message: label,
      child: Semantics(
          label: label,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 16),
            const SizedBox(width: 4),
            Flexible(
                child: Text(value,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()]))),
          ])));
}

class _MapTelemetryFilters extends StatelessWidget {
  const _MapTelemetryFilters({
    required this.selectedFilter,
    required this.allCount,
    required this.runningCount,
    required this.stopCount,
    required this.inactiveCount,
    required this.onSelected,
  });

  final _MapFilter selectedFilter;
  final int allCount;
  final int runningCount;
  final int stopCount;
  final int inactiveCount;
  final ValueChanged<_MapFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final filters = [
      (_MapFilter.all, context.mobileText('All'), allCount),
      (_MapFilter.running, context.mobileText('Running'), runningCount),
      (_MapFilter.stop, context.mobileText('Stop'), stopCount),
      (_MapFilter.inactive, context.mobileText('Inactive'), inactiveCount),
    ];

    // Scroll when translations or accessibility text need more than the
    // available row. Keep the reserved close-button area outside this view.
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          for (final (filter, label, count) in filters)
            _TelemetryFilterButton(
              label: label,
              count: count,
              isSelected: selectedFilter == filter,
              onTap: () => onSelected(filter),
            ),
        ],
      ),
    );
  }
}

class _TelemetryFilterButton extends StatelessWidget {
  const _TelemetryFilterButton({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isSelected ? scheme.surface : scheme.onSurface;
    // Equal minimum dimensions give the standard labels a circle. Long
    // translations and large text can expand the same shape into a pill.
    final shape = StadiumBorder(
        side: BorderSide(
      color: isSelected ? scheme.onSurface : scheme.outlineVariant,
    ));
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected ? scheme.onSurface : scheme.surface,
        shape: shape,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Container(
            constraints: const BoxConstraints(minWidth: 56, minHeight: 56),
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$count',
                    style: TextStyle(
                        color: color,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.1)),
                const SizedBox(height: 2),
                Text(label,
                    style: TextStyle(
                        fontSize: 11.5,
                        letterSpacing: -.1,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? scheme.surface
                            : scheme.onSurfaceVariant,
                        height: 1.1)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A round 36dp surface inside a full-size 48dp hit target.
class _MapControlSurface extends StatelessWidget {
  const _MapControlSurface({
    required this.child,
    this.emphasized = false,
    this.backgroundColor,
    this.inset = 6,
  });

  final Widget child;
  final bool emphasized;
  final Color? backgroundColor;
  final double inset;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final side = BorderSide(
      color: emphasized ? scheme.primary : scheme.outlineVariant,
    );
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.all(inset),
            child: Material(
              color: backgroundColor ??
                  (emphasized ? scheme.primary : scheme.surface),
              elevation: 1.5,
              shadowColor: scheme.shadow.withValues(alpha: .35),
              shape: CircleBorder(side: side),
            ),
          ),
        ),
        Material(type: MaterialType.transparency, child: child),
      ],
    );
  }
}

class _BottomDrawerButton extends StatelessWidget {
  const _BottomDrawerButton({required this.onTap, required this.single});
  final bool single;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _MapControlSurface(
      backgroundColor: Colors.black,
      inset: 2,
      child: SizedBox.square(
        dimension: 48,
        child: IconButton(
          tooltip: single
              ? context.widgetL10n.fleetVehicleDetails
              : context.widgetL10n.vehicles,
          onPressed: onTap,
          icon: Icon(
            single
                ? Icons.directions_car_outlined
                : Icons.keyboard_arrow_up_rounded,
            size: single ? 24 : 28,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
