part of '../live_map_screen.dart';

bool _mapPositionAvailable(VehicleSummary vehicle) =>
    !vehicle.licenseBlocked &&
    !vehicle.serviceBlocked &&
    vehicle.hasValidLocation &&
    LiveMapSceneStore.validPosition(vehicle.latitude, vehicle.longitude) &&
    (vehicle.latitude != 0 || vehicle.longitude != 0);

String _mapStatus(BuildContext context, VehicleSummary vehicle) {
  if (vehicle.licenseBlocked) return context.mobileText('License Blocked');
  if (vehicle.serviceBlocked) return context.widgetL10n.fleetRestricted;
  return switch (classifyLiveVehicle(vehicle)) {
    LiveVehicleStatus.running => context.mobileText('Running'),
    LiveVehicleStatus.stop => context.mobileText('Stopped'),
    LiveVehicleStatus.inactive => context.mobileText('Inactive'),
  };
}

String _mapSpeed(VehicleSummary vehicle, UnitFormatter units) {
  if (!vehicle.speed.isFinite ||
      vehicle.speed < 0 ||
      classifyLiveVehicle(vehicle) == LiveVehicleStatus.inactive) {
    return '—';
  }
  return units.speed(effectiveLiveVehicle(vehicle).speed);
}

String _mapDistance(double? km, UnitFormatter units, {int decimals = 1}) =>
    km == null || !km.isFinite || km < 0
        ? '—'
        : units.distance(km, decimals: decimals);

class _MapVehicleTitle extends ConsumerWidget {
  const _MapVehicleTitle(this.vehicle);
  final VehicleSummary vehicle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final formatter = ref.watch(appDateFormatterProvider);
    final time = vehicle.serverTime ?? vehicle.updatedAt;
    final title = _vehicleDisplayName(vehicle);
    final secondary = [
      if (vehicle.plateNumber.trim().isNotEmpty &&
          vehicle.plateNumber.trim() != title)
        vehicle.plateNumber.trim(),
      if (time != null)
        formatter.formatDateTime(time.toLocal())
      else
        context.widgetL10n.fleetNotReported,
    ].join(' · ');
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 2, 0, 2),
      child: Row(
        children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(secondary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant)),
              ])),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: BoxConstraints(
                maxWidth:
                    math.min(216, MediaQuery.sizeOf(context).width * .44)),
            child: DecoratedBox(
              decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(24)),
              child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    _MapStatusDot(vehicle),
                    const SizedBox(width: 6),
                    Flexible(child: _MotionStatus(vehicle)),
                  ])),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapStatusDot extends StatelessWidget {
  const _MapStatusDot(this.vehicle);
  final VehicleSummary vehicle;
  @override
  Widget build(BuildContext context) => Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _vehicleMarkerColor(_vehicleMarkerStatus(vehicle))));
}

class _VehicleListTile extends ConsumerWidget {
  const _VehicleListTile({super.key, required this.vehicle, this.onTap});
  final VehicleSummary vehicle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final units = ref.watch(unitFormatterProvider);
    final date = ref.watch(appDateFormatterProvider);
    final instant = vehicle.serverTime ?? vehicle.updatedAt;
    final title = _vehicleDisplayName(vehicle);
    final status = _mapStatus(context, vehicle);
    final secondary = theme.textTheme.bodySmall?.copyWith(
        fontSize: 11.5, height: 1.25, color: scheme.onSurfaceVariant);
    final speed = _mapSpeed(vehicle, units);
    final distance = _mapDistance(vehicle.distanceKm, units);
    final subtitle = instant == null
        ? context.widgetL10n.fleetNotReported
        : date.formatDateTime(instant.toLocal());
    final narrow = MediaQuery.textScalerOf(context).scale(14) > 19 ||
        MediaQuery.sizeOf(context).width < 345;
    final metrics =
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Text(speed,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600, fontSize: 13, height: 1.25)),
      const SizedBox(height: 2),
      Text(distance,
          maxLines: 1, overflow: TextOverflow.ellipsis, style: secondary),
    ]);
    return Semantics(
      button: onTap != null,
      enabled: onTap != null,
      label:
          '$title, $status, $subtitle, ${context.widgetL10n.jobVelocity} $speed, ${context.widgetL10n.fleetDistanceToday} $distance',
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 51),
            child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(children: [
                  if (!narrow) ...[
                    Container(
                        width: 32,
                        height: 32,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                            color: scheme.surfaceContainerLow,
                            shape: BoxShape.circle),
                        child: Image.asset(
                            liveVehicleIconAsset(vehicle.vehicleTypeSlug,
                                classifyLiveVehicle(vehicle)),
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(
                                Icons.directions_car_outlined,
                                size: 20))),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                      flex: 3,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title,
                                maxLines: narrow ? 2 : 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                    height: 1.25)),
                            const SizedBox(height: 2),
                            Row(children: [
                              _MapStatusDot(vehicle),
                              const SizedBox(width: 5),
                              Flexible(
                                  child: Text(status,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: secondary)),
                              if (!narrow) ...[
                                Text('  ·  ', style: secondary),
                                Flexible(
                                    flex: 2,
                                    child: Text(subtitle,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: secondary)),
                              ],
                            ]),
                            if (narrow)
                              Text(subtitle,
                                  style: secondary,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis),
                          ])),
                  const SizedBox(width: 8),
                  Flexible(
                      flex: narrow ? 2 : 1, fit: FlexFit.tight, child: metrics),
                ]))),
      ),
    );
  }
}

class _VehicleDetailsContent extends ConsumerWidget {
  const _VehicleDetailsContent(
      {required this.vehicle,
      required this.onLive,
      this.scrollController,
      this.details,
      this.notice});
  final VehicleSummary vehicle;
  final ScrollController? scrollController;
  final SuperadminVehicleDetails? details;
  final ValueChanged<CameraChoice> onLive;
  final Widget? notice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final units = ref.watch(unitFormatterProvider);
    final dates = ref.watch(appDateFormatterProvider);
    final l = context.widgetL10n;
    final restricted = vehicle.licenseBlocked || vehicle.serviceBlocked;
    final visibleDetails = details;
    final showCamera = !restricted &&
        visibleDetails != null &&
        vehicle.imei.trim().isNotEmpty &&
        visibleDetails.imei.trim() == vehicle.imei.trim() &&
        visibleDetails.cameras.isNotEmpty;
    final ignition = vehicle.ignition ?? vehicle.acc;
    String? lookup(List<String> keys) =>
        _findVehicleDetailValue(visibleDetails, keys);
    String? hours(double? value) =>
        value == null || !value.isFinite || value < 0
            ? null
            : _formatVehicleEngineHoursValue(value);
    String? time(DateTime? value) =>
        value == null ? null : dates.formatDateTime(value.toLocal());
    final facts = <(String, String?)>[
      (context.mobileText('Odometer'), _mapDistance(vehicle.odometerKm, units)),
      (
        context.mobileText('Today Eng. Hours'),
        hours(vehicle.engineHoursToday ?? vehicle.engineHours)
      ),
      (context.mobileText('Total Eng. Hours'), hours(vehicle.totalEngineHours)),
      if (_mapPositionAvailable(vehicle))
        (context.mobileText('Lat / Long'), _coordinates(vehicle)),
      (context.mobileText('Server time'), time(vehicle.serverTime)),
      (context.mobileText('Device time'), time(vehicle.deviceTime)),
      (
        context.mobileText('Last connection'),
        time(vehicle.lastSeenAt ?? vehicle.serverTime)
      ),
      (
        context.mobileText('Vehicle Type'),
        lookup(const ['vehicletypename', 'vehicletype', 'type', 'category']) ??
            vehicle.vehicleTypeSlug
      ),
      ('IMEI', vehicle.imei),
      (
        context.mobileText('VIN Number'),
        lookup(const ['vinnumber', 'vin', 'chassisnumber', 'chassisno'])
      ),
      (
        context.mobileText('GPS Model'),
        lookup(const [
          'gpsmodel',
          'devicemodel',
          'trackermodel',
          'modelname',
          'model'
        ])
      ),
      (
        context.mobileText('Primary User'),
        lookup(const [
          'primaryusername',
          'primaryuser',
          'username',
          'ownername',
          'owner'
        ])
      ),
    ];
    return LayoutBuilder(builder: (context, bounds) {
      // One fixed row for the live metrics and actions keeps the address
      // visible even at the initial quarter-height split.
      final footerHeight = math.min(48.0, bounds.maxHeight);
      final compact = bounds.maxHeight - footerHeight < 105;
      return Column(
        children: [
          Expanded(
            child: ListView(
              key: const ValueKey('map-vehicle-overview'),
              controller: scrollController,
              primary: scrollController == null,
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 18),
              children: [
                _MapLocation(vehicle: vehicle, compact: compact),
                if (notice != null) notice!,
                const Divider(height: 1),
                if (ignition != null || vehicle.satellites != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        spacing: 16,
                        runSpacing: 10,
                        children: [
                          if (ignition != null)
                            _MapSignal(Icons.key_rounded,
                                ignition ? l.fleetEngineOn : l.fleetEngineOff),
                          if (vehicle.satellites != null)
                            _MapSignal(Icons.satellite_alt_outlined,
                                '${vehicle.satellites} ${context.mobileText('Satellites')}'),
                        ]),
                  ),
                for (final (label, value) in facts)
                  if (value != null &&
                      value.trim().isNotEmpty &&
                      value != '--' &&
                      value != '—') ...[
                    if (label == context.mobileText('Server time') ||
                        label == context.mobileText('Vehicle Type'))
                      const Divider(height: 16),
                    _MapFact(label: label, value: value),
                  ],
              ],
            ),
          ),
          if (footerHeight >= 40)
            SizedBox(
              height: footerHeight,
              child: _VehicleDetailsFooter(
                vehicle,
                camera: showCamera
                    ? VehicleCameras(
                        vehicleId: vehicle.id,
                        label: _vehicleDisplayName(vehicle),
                        onSelected: onLive,
                        channels: visibleDetails.cameras,
                        iconOnly: true)
                    : null,
              ),
            ),
        ],
      );
    });
  }
}

String _coordinates(VehicleSummary vehicle) =>
    '${vehicle.latitude.toStringAsFixed(6)}, ${vehicle.longitude.toStringAsFixed(6)}';

class _MotionStatus extends ConsumerStatefulWidget {
  const _MotionStatus(this.vehicle);
  final VehicleSummary vehicle;
  @override
  ConsumerState<_MotionStatus> createState() => _MotionStatusState();
}

class _MotionStatusState extends ConsumerState<_MotionStatus> {
  // One local clock for the open overview only, independent of GPS refreshes.
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (mounted && TickerMode.valuesOf(context).enabled) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n;
    final now = DateTime.now();
    final vehicle = vehicleWithMotionEvidence(ref, widget.vehicle, now: now);
    final duration = liveMotionDuration(vehicle, now: now);
    var label = _mapStatus(context, vehicle);
    if (duration != null) {
      final minimum = vehicle.motionStateSinceIsMinimum &&
          vehicle.motionState == classifyLiveVehicle(vehicle, now: now).name;
      final elapsed = [
        if (duration.inHours > 0) '${duration.inHours} ${l.fleetHourUnit}',
        if (duration.inMinutes < 1)
          '< 1 ${l.routeBuilderMinutes}'
        else
          '${duration.inMinutes % 60} ${l.routeBuilderMinutes}',
      ].join(' ');
      label = '$label (${minimum ? '≥' : ''}$elapsed)';
    }
    return Text(label,
        key: const ValueKey('map-motion-status'),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context)
            .textTheme
            .labelMedium
            ?.copyWith(fontWeight: FontWeight.w700));
  }
}

class _MapLocation extends ConsumerWidget {
  const _MapLocation({required this.vehicle, required this.compact});
  final bool compact;
  final VehicleSummary vehicle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.widgetL10n;
    final theme = Theme.of(context);
    final available = _mapPositionAvailable(vehicle);
    final address = available
        ? ref.watch(liveMapAddressProvider(vehicle)).valueOrNull
        : null;
    final location =
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(l.mobileLastKnownPosition,
          style: theme.textTheme.labelMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      SizedBox(height: compact ? 1 : 4),
      Text(
          !available
              ? l.mobileVehicleNoLocation
              : address ?? _coordinates(vehicle),
          textDirection:
              available && address == null ? TextDirection.ltr : null,
          style: theme.textTheme.bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600)),
    ]);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? 3 : 14),
      child: location,
    );
  }
}

class _VehicleDetailsFooter extends ConsumerWidget {
  const _VehicleDetailsFooter(this.vehicle, {required this.camera});
  final VehicleSummary vehicle;
  final Widget? camera;

  Future<void> _share(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !_mapPositionAvailable(vehicle)) return;
    final link = _googleLocationLink(vehicle.latitude, vehicle.longitude);
    try {
      await Share.share(link.toString(),
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);
    } catch (_) {
      if (context.mounted) {
        ToastHelper.showError(context.widgetL10n.shareTrackFailure,
            context: context);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final available = _mapPositionAvailable(vehicle);
    final scheme = Theme.of(context).colorScheme;
    final units = ref.watch(unitFormatterProvider);
    final l = context.widgetL10n;
    Widget metric(String label, String value) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: scheme.onSurfaceVariant, height: 1.15)),
            ),
            const SizedBox(height: 2),
            Flexible(
              flex: 2,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(value,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700, height: 1.2)),
              ),
            ),
          ],
        );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 14, end: 4),
        child: Row(children: [
          Expanded(
              flex: 4, child: metric(l.jobVelocity, _mapSpeed(vehicle, units))),
          const SizedBox(width: 8),
          Expanded(
            flex: 6,
            child: metric(l.fleetDistanceToday,
                _mapDistance(vehicle.distanceKm, units, decimals: 2)),
          ),
          SizedBox(
              height: 22,
              child: VerticalDivider(width: 12, color: scheme.outlineVariant)),
          if (camera != null) camera!,
          IconButton(
            key: const ValueKey('map-google-location'),
            tooltip: context.mobileText('Navigate'),
            icon: const Icon(Icons.near_me_outlined, size: 21),
            onPressed: available
                ? () => _openVehicleNavigation(
                    context, vehicle.latitude, vehicle.longitude)
                : null,
          ),
          Builder(
            builder: (anchor) => IconButton(
              key: const ValueKey('map-share-location'),
              tooltip: l.shareTrackAction,
              icon: const Icon(Icons.share_outlined, size: 20),
              onPressed: available ? () => _share(anchor) : null,
            ),
          ),
        ]),
      ),
    );
  }
}

class _MapSignal extends StatelessWidget {
  const _MapSignal(this.icon, this.value);
  final IconData icon;
  final String value;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
      const SizedBox(width: 6),
      Flexible(child: Text(value, style: theme.textTheme.labelLarge)),
    ]);
  }
}

class _MapFact extends StatelessWidget {
  const _MapFact({required this.label, required this.value});
  final String label, value;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
              flex: 4,
              child: Text(label,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant))),
          const SizedBox(width: 12),
          Expanded(
              flex: 6,
              child: Text(value,
                  textAlign: TextAlign.end,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600))),
        ]));
  }
}
