import 'package:flutter/material.dart';

import '../../../core/theme/open_vts_map_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/helpers/mobile_text.dart';
import '../../../shared/utils/live_vehicle_icon.dart';
import '../../../shared/utils/live_vehicle_presentation.dart';
import '../models/fleet_entry.dart';

extension FleetStatusLabel on FleetStatus {
  String label(BuildContext context) {
    final l = AppLocalizations.of(context);
    return switch (this) {
      FleetStatus.all => l.fleetAllLabel,
      FleetStatus.running => l.mobileRunning,
      FleetStatus.stopped => l.jobStopped,
      FleetStatus.idle => l.fleetIdle,
      FleetStatus.inactive => l.mobileInactive,
      FleetStatus.noData => l.fleetNoData,
      FleetStatus.licenseBlocked => context.mobileText('License blocked'),
      FleetStatus.restricted => l.fleetRestricted,
    };
  }

  Color tone(BuildContext context) {
    final theme = Theme.of(context);
    final base = switch (this) {
      FleetStatus.running => OpenVtsMapColors.success,
      FleetStatus.idle => OpenVtsMapColors.warning,
      FleetStatus.stopped => OpenVtsMapColors.error,
      _ => null,
    };
    if (base == null) return theme.colorScheme.onSurfaceVariant;
    return theme.brightness == Brightness.dark
        ? Color.lerp(base, Colors.white, .52)!
        : base;
  }
}

/// The directory and the map share the same local marker catalogue.
class FleetVehicleAvatar extends StatelessWidget {
  const FleetVehicleAvatar({required this.entry, this.size = 52, super.key});

  final FleetEntry entry;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = entry.status.tone(context);
    final type = entry.type.toLowerCase();
    final marker = liveVehicleIconAsset(
        type,
        switch (entry.status) {
          FleetStatus.running || FleetStatus.idle => LiveVehicleStatus.running,
          FleetStatus.stopped => LiveVehicleStatus.stop,
          _ => LiveVehicleStatus.inactive,
        },
        idle: entry.status == FleetStatus.idle);
    final tilt = const {
      'car',
      'car2',
      'car3',
      'jeep',
      'truck',
      'truck2',
      'truck3',
      'bike',
      'scooty',
      'bus',
      'minitruck',
      'van',
      'schoolbus',
      'sportcar'
    }.contains(type);
    final fallback = Icon(
        entry.restricted
            ? Icons.lock_outline_rounded
            : Icons.directions_car_outlined,
        color: color,
        size: size * .5);
    return ExcludeSemantics(
        child: Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * .34),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: .14), color.withValues(alpha: .045)],
        ),
        border: Border.all(color: color.withValues(alpha: .09)),
      ),
      child: entry.restricted || marker.endsWith('/default.png')
          ? fallback
          : Transform.rotate(
              angle: tilt ? .55 : 0,
              child: Image.asset(marker,
                  width: size * .69,
                  height: size * .69,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: (_, __, ___) => fallback),
            ),
    ));
  }
}
