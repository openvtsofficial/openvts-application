part of 'fleet_list_screen.dart';

class _FleetEntryTile extends ConsumerWidget {
  const _FleetEntryTile({
    required this.entry,
    required this.role,
    required this.formatter,
    required this.units,
    required this.expanded,
    required this.toggle,
    super.key,
  });

  final FleetEntry entry;
  final UserRole role;
  final AppDateFormatter formatter;
  final UnitFormatter units;
  final bool expanded;
  final VoidCallback toggle;

  String get _trackingPath => switch (role) {
        UserRole.superadmin =>
          RoutePaths.superadminVehicleTrackingPath(entry.id),
        UserRole.team ||
        UserRole.admin =>
          RoutePaths.adminVehicleTrackingPath(entry.id),
        _ => RoutePaths.userVehicleTrackingPath(entry.id),
      };

  String? get _detailsPath => switch (role) {
        UserRole.team ||
        UserRole.admin =>
          RoutePaths.adminVehicleDetailsPath(entry.id),
        UserRole.user ||
        UserRole.subuser =>
          RoutePaths.userVehicleDetailsPath(entry.id),
        _ => null,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = entry.metricsKey;
    final distance = key != null && (entry.lastUpdate != null || expanded)
        ? ref.watch(fleetDistanceProvider(key))
        : AsyncData<double?>(entry.demoDistance);
    final lookup = entry.addressLookup;
    final result =
        lookup == null ? null : ref.watch(fleetAddressProvider(lookup));
    final address = entry.address ?? result?.valueOrNull;
    final resolving = address == null && result?.isLoading == true;
    final position = entry.position;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l = AppLocalizations.of(context);
    final muted = colors.onSurfaceVariant;
    final largeText = MediaQuery.textScalerOf(context).scale(16) > 22;
    final accent = entry.status.tone(context);
    final speed = entry.speed;
    final age = entry.lastUpdate == null
        ? l.fleetNotReported
        : formatter.formatRelativeOrDate(entry.lastUpdate);
    final status = Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: accent.withValues(alpha: .10),
      ),
      child: Text(entry.status.label(context),
          style: theme.textTheme.labelMedium?.copyWith(
              color: accent, fontWeight: FontWeight.w700, height: 1.25)),
    );
    final showSpeed = speed != null &&
        (entry.status == FleetStatus.running ||
            entry.status == FleetStatus.idle);
    final vehicleName =
        [if (entry.name.isNotEmpty) entry.name, ...entry.groups].join('  ·  ');
    return Material(
      color: colors.surface,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: true,
          expanded: expanded,
          child: InkWell(
            onTap: toggle,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 6, 10),
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (!largeText) ...[
                  Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Stack(clipBehavior: Clip.none, children: [
                        FleetVehicleAvatar(entry: entry, size: 44),
                        if (entry.ignition != null)
                          PositionedDirectional(
                              end: -4,
                              bottom: -3,
                              child: Tooltip(
                                  message: entry.ignition!
                                      ? l.fleetEngineOn
                                      : l.fleetEngineOff,
                                  child: Container(
                                      padding: const EdgeInsets.all(3),
                                      decoration: BoxDecoration(
                                          color: colors.surface,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: colors.outlineVariant)),
                                      child: Icon(
                                          entry.ignition!
                                              ? Icons.key_rounded
                                              : Icons.key_off_rounded,
                                          color: entry.ignition!
                                              ? FleetStatus.running
                                                  .tone(context)
                                              : muted,
                                          size: 16)))),
                      ])),
                  const SizedBox(width: 13),
                ],
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                            spacing: 8,
                            runSpacing: 5,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(entry.title,
                                  maxLines: expanded ? null : 2,
                                  overflow:
                                      expanded ? null : TextOverflow.ellipsis,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                      fontSize: 16,
                                      letterSpacing: -.25,
                                      height: 1.35,
                                      fontWeight: FontWeight.w700)),
                              status,
                            ]),
                        if (vehicleName.isNotEmpty &&
                            vehicleName != entry.title) ...[
                          const SizedBox(height: 3),
                          Text(vehicleName,
                              maxLines: expanded ? null : 1,
                              overflow: expanded ? null : TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(fontSize: 13, color: muted)),
                        ],
                        if (!entry.restricted && entry.hasTracker) ...[
                          const SizedBox(height: 5),
                          Wrap(
                              spacing: 9,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                if (showSpeed)
                                  _Reading(
                                      Icons.speed_rounded,
                                      units.usesMiles
                                          ? units.speed(speed)
                                          : '${speed.round()} ${l.fleetSpeedUnit}',
                                      strong: true),
                                if (distance.valueOrNull case final km?
                                    when !expanded)
                                  Tooltip(
                                      message: l.fleetDistanceToday,
                                      child: _Reading(Icons.route_outlined,
                                          _distanceText(km, units, l),
                                          strong: true)),
                                if (largeText && entry.ignition != null)
                                  _Reading(
                                      Icons.key_rounded,
                                      entry.ignition!
                                          ? l.fleetEngineOn
                                          : l.fleetEngineOff),
                                if (entry.lastUpdate != null)
                                  _Reading(Icons.schedule_rounded, age)
                                else
                                  _Reading(Icons.sensors_off_rounded, age),
                              ]),
                          if (address != null ||
                              (position != null && !expanded))
                            _LocationLine(
                                id: entry.id,
                                expanded: expanded,
                                resolving: resolving,
                                address: address,
                                coordinates: position == null
                                    ? ''
                                    : _coordinates(position)),
                        ],
                      ]),
                ),
                SizedBox(
                    width: 48,
                    child: Column(children: [
                      if (entry.canTrack)
                        IconButton(
                            key: ValueKey('track-${entry.id}'),
                            tooltip: l.mobileTrackVehicle,
                            onPressed: () => context.push(_trackingPath),
                            icon: DecoratedBox(
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: colors.surfaceContainer),
                                child: Padding(
                                    padding: const EdgeInsets.all(9),
                                    child: Icon(Icons.my_location_rounded,
                                        color: colors.onSurface, size: 20)))),
                      if (entry.canTrack) const SizedBox(height: 2),
                      AnimatedRotation(
                          turns: expanded ? .5 : 0,
                          curve: Curves.easeOutCubic,
                          duration: const Duration(milliseconds: 180),
                          child: Icon(Icons.keyboard_arrow_down_rounded,
                              size: 21, color: muted)),
                    ])),
              ]),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 190),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          onEnd: () {
            if (!expanded) return;
            // AnimatedSize finishes before its last layout pass.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!context.mounted ||
                  ModalRoute.isCurrentOf(context) == false) {
                return;
              }
              final position = Scrollable.of(context).position;
              if (position.isScrollingNotifier.value ||
                  (context.size?.height ?? 0) > position.viewportDimension) {
                return;
              }
              Scrollable.ensureVisible(context,
                  alignmentPolicy:
                      ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic);
            });
          },
          child: expanded
              ? _expandedDetails(context, distance, address)
              : const SizedBox(width: double.infinity),
        ),
        Divider(
            height: 1,
            thickness: 1,
            indent: largeText ? 16 : 81,
            endIndent: 16,
            color: colors.outlineVariant),
      ]),
    );
  }

  String _coordinates(FleetPosition position) =>
      '${position.lat.toStringAsFixed(5)}, ${position.lng.toStringAsFixed(5)}';

  Widget _expandedDetails(
      BuildContext context, AsyncValue<double?> distance, String? address) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final position = entry.position;
    final details = _detailsPath;
    final identity = entry.metricsKey;
    final actions = <Widget>[
      if (identity != null)
        FilledButton.icon(
            onPressed: () => showFleetHistory(context, identity),
            icon: const Icon(Icons.history_rounded, size: 19),
            label: Text(context.mobileText('History'),
                textAlign: TextAlign.center)),
      if (details != null)
        OutlinedButton.icon(
            onPressed: () => context.push(details),
            icon: const Icon(Icons.info_outline_rounded, size: 18),
            label: Text(context.mobileText('Vehicle details'),
                textAlign: TextAlign.center)),
    ];
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: scheme.surfaceContainerLow),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (entry.restricted)
          _Info(
              Icons.lock_outline_rounded,
              entry.status == FleetStatus.licenseBlocked
                  ? l.mobileLicenseTrackingBlocked
                  : l.fleetRestricted)
        else if (!entry.hasTracker)
          _Info(Icons.sensors_off_rounded, l.mobileNoTrackingDevice)
        else ...[
          if (distance.valueOrNull != null ||
              distance.isLoading ||
              entry.odometerKm != null) ...[
            Wrap(spacing: 24, runSpacing: 12, children: [
              if (distance.valueOrNull != null || distance.isLoading)
                _Metric(
                    label: l.fleetDistanceToday,
                    value: distance.valueOrNull == null
                        ? '…'
                        : _distanceText(distance.valueOrNull!, units, l)),
              if (entry.odometerKm != null)
                _Metric(
                    label: context.mobileText('Odometer'),
                    value: _distanceText(entry.odometerKm!, units, l)),
            ]),
            const SizedBox(height: 12),
            Divider(height: 1, color: scheme.outlineVariant),
            const SizedBox(height: 8),
          ],
          if (entry.ignition != null)
            _Info(Icons.power_settings_new_rounded,
                entry.ignition! ? l.fleetEngineOn : l.fleetEngineOff),
          if (entry.lastUpdate != null)
            _Info(Icons.schedule_rounded,
                '${l.fleetUpdated} · ${formatter.formatDateTimeWithSeconds(entry.lastUpdate)}'),
          if (position != null)
            _Info(Icons.gps_fixed_rounded, _coordinates(position))
          else if (address == null)
            _Info(Icons.location_off_outlined, l.mobileVehicleNoLocation),
          if (entry.satellites != null)
            _Info(Icons.satellite_alt_rounded,
                '${context.mobileText('Satellites')} · ${entry.satellites}'),
        ],
        if (entry.expiry != null)
          _Info(Icons.event_outlined,
              '${l.calendarExpiry} · ${formatter.formatDate(entry.expiry)}'),
        if (actions.isNotEmpty) ...[
          const SizedBox(height: 12),
          LayoutBuilder(builder: (context, box) {
            if (actions.length == 1 ||
                box.maxWidth < MediaQuery.textScalerOf(context).scale(284)) {
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    actions.first,
                    if (actions.length > 1) ...[
                      const SizedBox(height: 8),
                      actions.last
                    ]
                  ]);
            }
            return Row(children: [
              Expanded(flex: 9, child: actions.first),
              const SizedBox(width: 8),
              Expanded(flex: 11, child: actions.last),
            ]);
          }),
        ],
      ]),
    );
  }
}

class _LocationLine extends StatelessWidget {
  const _LocationLine(
      {required this.id,
      required this.expanded,
      required this.resolving,
      required this.address,
      required this.coordinates});

  final String id, coordinates;
  final String? address;
  final bool expanded, resolving;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final line = resolving
        ? SizedBox(
            height: MediaQuery.textScalerOf(context).scale(12.5) * 1.4,
            child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                    widthFactor: .72,
                    child: Container(
                        height: 7,
                        decoration: BoxDecoration(
                            color: theme.colorScheme.outlineVariant,
                            borderRadius: BorderRadius.circular(4))))))
        : Text(address ?? coordinates,
            key: ValueKey('fleet-location-$id'),
            maxLines: expanded ? null : 2,
            overflow: expanded ? null : TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall
                ?.copyWith(fontSize: 13, height: 1.35, color: muted));
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(Icons.location_on_outlined,
                size: 16,
                color: muted,
                semanticLabel: address == null && !resolving
                    ? l.mobileVehicleGpsPosition
                    : l.mobileAddress)),
        const SizedBox(width: 5),
        Expanded(child: line),
      ]),
    );
  }
}

class _Reading extends StatelessWidget {
  const _Reading(this.icon, this.label, {this.strong = false});

  final IconData icon;
  final String label;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = strong
        ? theme.colorScheme.onSurface
        : theme.colorScheme.onSurfaceVariant;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 16, color: color),
      const SizedBox(width: 4),
      Flexible(
          child: Text(label,
              style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 12.5,
                  fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
                  color: color,
                  fontFeatures: const [FontFeature.tabularFigures()]))),
    ]);
  }
}

String _distanceText(double km, UnitFormatter units, AppLocalizations l) => units
        .usesMiles
    ? units.distance(km)
    : '${NumberFormat('#,##0.#', AppLanguage.formatLocale(l.localeName)).format(km)} ${l.routeBuilderDistanceUnit}';

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      const SizedBox(height: 3),
      Text(value,
          style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 17, letterSpacing: -.25, fontWeight: FontWeight.w700)),
    ]);
  }
}

class _Info extends StatelessWidget {
  const _Info(this.icon, this.label);
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [
        Icon(icon,
            size: 17, color: Theme.of(context).colorScheme.onSurfaceVariant),
        const SizedBox(width: 9),
        Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium)),
      ]));
}
