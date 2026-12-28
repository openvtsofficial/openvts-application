import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/router/route_paths.dart';

import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../core/utils/permission_helper.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/helpers/toast_helper.dart';
import '../../../../../shared/widgets/open_vts_card.dart';
import '../../../../../shared/widgets/open_vts_status_chip.dart';
import '../../../../../shared/widgets/open_vts_vehicle_tracking_button.dart';
import '../../../../auth/controllers/auth_controller.dart';
import '../../../models/user_vehicle_model.dart';

class UserVehicleCard extends ConsumerStatefulWidget {
  const UserVehicleCard({required this.vehicle, super.key});
  final UserVehicleListItem vehicle;
  @override
  ConsumerState<UserVehicleCard> createState() => _UserVehicleCardState();
}

class _UserVehicleCardState extends ConsumerState<UserVehicleCard> {
  bool expanded = false;
  @override
  void didUpdateWidget(UserVehicleCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.vehicle.id != widget.vehicle.id) expanded = false;
  }

  @override
  Widget build(BuildContext context) {
    final vehicle = widget.vehicle, theme = Theme.of(context);
    final canTrack = PermissionHelper.canAccessUserPath(
        ref.watch(authControllerProvider.select((state) => state.user)),
        RoutePaths.userMap);
    final name = _vehicleTitle(vehicle);
    final detail = [vehicle.plateNumber.trim(), vehicle.vehicleTypeName.trim()]
        .where((v) => v.isNotEmpty && v != '-' && v != name)
        .join(' · ');
    final status = OpenVtsStatusChip(
        label: vehicle.isLicenseBlocked
            ? context.mobileText('License Blocked')
            : vehicle.isActive
                ? context.mobileText('Active')
                : context.mobileText('Inactive'),
        type: vehicle.isActive && !vehicle.isLicenseBlocked
            ? OpenVtsStatusType.success
            : OpenVtsStatusType.neutral);
    final compact = MediaQuery.textScalerOf(context).scale(14) > 18 ||
        MediaQuery.sizeOf(context).width < 359 ||
        vehicle.isLicenseBlocked;
    return OpenVtsCard(
      onTap: () => context.push(RoutePaths.userVehicleDetailsPath(vehicle.id),
          extra: vehicle),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 6, 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(name,
                    maxLines: expanded ? null : 2,
                    overflow: expanded ? null : TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                if (detail.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(detail,
                      maxLines: expanded ? null : 2,
                      overflow: expanded ? null : TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant)),
                ],
                if (compact)
                  Padding(
                      padding: const EdgeInsets.only(top: 5), child: status),
              ])),
          const SizedBox(width: 4),
          if (!compact) status,
          if (canTrack &&
              vehicle.id.trim().isNotEmpty &&
              !vehicle.isLicenseBlocked)
            Padding(
                padding: const EdgeInsetsDirectional.only(start: 4),
                child: OpenVtsVehicleTrackingButton(
                    onPressed: () => context.push(
                        RoutePaths.userVehicleTrackingPath(vehicle.id,
                            imei: vehicle.imei)))),
          Semantics(
              expanded: expanded,
              child: IconButton(
                  key: ValueKey('vehicle-meta-${vehicle.id}'),
                  tooltip: expanded
                      ? MaterialLocalizations.of(context).expandedIconTapHint
                      : MaterialLocalizations.of(context).collapsedIconTapHint,
                  onPressed: () => setState(() => expanded = !expanded),
                  icon: Icon(expanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded))),
        ]),
        if (expanded) ...[
          const Divider(height: 16),
          for (final (title, value) in [
            ('VIN', vehicle.vin),
            ('IMEI', vehicle.imei),
            ('SIM', vehicle.simNumber)
          ])
            if (value.trim().isNotEmpty && value.trim() != '-')
              _Identifier(title, value.trim()),
          if (vehicle.createdAt != null)
            Padding(
                padding: const EdgeInsetsDirectional.only(top: 6, bottom: 6),
                child: Text(
                    '${context.mobileText('Created')} · ${ref.watch(appDateFormatterProvider).formatDate(vehicle.createdAt!)}',
                    style: theme.textTheme.bodySmall)),
        ],
      ]),
    );
  }
}

class _Identifier extends StatelessWidget {
  const _Identifier(this.title, this.value);
  final String title, value;
  @override
  Widget build(BuildContext context) => Row(children: [
        SizedBox(
            width: 62,
            child: Text(title, style: Theme.of(context).textTheme.labelMedium)),
        Expanded(
            child: SelectableText(value,
                style: Theme.of(context).textTheme.bodyMedium)),
        IconButton(
            tooltip: '${context.mobileText('Copy')} $title',
            icon: const Icon(Icons.copy_rounded, size: 18),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: value));
              if (context.mounted) {
                ToastHelper.showSuccess(context.mobileText('Copied'),
                    context: context);
              }
            }),
      ]);
}

String _vehicleTitle(UserVehicleListItem vehicle) {
  if (vehicle.name.trim().isNotEmpty) return vehicle.name.trim();
  if (vehicle.plateNumber.trim().isNotEmpty) return vehicle.plateNumber.trim();
  if (vehicle.imei.trim().isNotEmpty) return vehicle.imei.trim();
  return 'Vehicle';
}
