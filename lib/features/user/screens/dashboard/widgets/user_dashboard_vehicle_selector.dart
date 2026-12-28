import 'dart:collection';

import 'package:flutter/material.dart';

import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/widgets/open_vts_searchable_dropdown.dart';
import '../../../models/user_dashboard_model.dart';

/// Converts a [UserDashboardVehicleOption] to a searchable dropdown option.
///
/// The [searchText] field carries the IMEI and vehicle ID so the search sheet
/// can match on them even though they are not shown in the main label.
OpenVtsDropdownOption<String> userDashboardVehicleOption(
  UserDashboardVehicleOption vehicle,
) {
  final plate = vehicle.plateNumber?.trim() ?? '';
  final label = plate.isNotEmpty ? '${vehicle.name} · $plate' : vehicle.name;
  final extras = [
    if ((vehicle.imei ?? '').isNotEmpty) vehicle.imei!,
    vehicle.id,
  ].join(' ');
  return OpenVtsDropdownOption<String>(
    value: vehicle.id,
    label: label,
    searchText: extras,
  );
}

/// Reusable searchable vehicle picker for User Dashboard widgets.
///
/// Pass [includeAll] = true (default) to add an "All Vehicles" sentinel at
/// the top (sentinel value: `'all'`). Sensor History must pass false because
/// it always requires a specific vehicle.
class UserDashboardVehicleSelector extends StatelessWidget {
  const UserDashboardVehicleSelector({
    required this.vehicles,
    required this.value,
    required this.onChanged,
    this.includeAll = true,
    this.compact = false,
    this.sampled = false,
    super.key,
  });

  final List<UserDashboardVehicleOption> vehicles;

  /// Currently selected vehicle ID, or `'all'` when [includeAll] is true and
  /// no specific vehicle is selected.
  final String? value;

  final ValueChanged<String?> onChanged;

  /// Whether to prepend an "All Vehicles" option (value `'all'`).
  final bool includeAll;
  final bool compact;
  final bool sampled;

  @override
  Widget build(BuildContext context) {
    // The picker can have thousands of vehicles. Keep the projection lazy
    // so a chart redraw doesn't allocate a full set of search options.
    final defaults = [
      if (includeAll)
        OpenVtsDropdownOption<String>(
          value: 'all',
          label: context.mobileText('All Vehicles'),
        ),
    ];
    final options = UnmodifiableListView(
        defaults.followedBy(vehicles.map(userDashboardVehicleOption)));
    return OpenVtsSearchableDropdown<String>(
      label: context.mobileText('Vehicle'),
      options: options,
      value: value,
      allowClear: false,
      searchHintText:
          '${context.mobileText("Search name, plate or IMEI")} / ID',
      onChanged: onChanged,
      trigger: compact ? _compactTrigger(context) : null,
    );
  }

  Widget _compactTrigger(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final label = value == 'all'
        ? (sampled
            ? context.mobileText('Vehicles')
            : context.mobileText('All Vehicles'))
        : vehicles.where((v) => v.id == value).firstOrNull?.name ??
            context.mobileText('Select vehicle');
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: 1,
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 6, 6),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Flexible(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface))),
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down_rounded,
                size: 16, color: colors.onSurface),
          ]),
        ),
      ),
    );
  }
}
