import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/open_vts_colors.dart';
import '../../../../core/theme/open_vts_radius.dart';
import '../../../../core/theme/open_vts_spacing.dart';
import '../../../../core/theme/open_vts_typography.dart';
import '../../../../shared/helpers/mobile_text.dart';
import '../../../../shared/helpers/widget_localizations.dart';
import '../../../../shared/paging/server_list_pagination.dart';
import '../../../../shared/widgets/open_vts_card.dart';
import '../../../../shared/widgets/open_vts_empty_state.dart';
import '../../../../shared/widgets/open_vts_error_view.dart';
import '../../../../shared/widgets/open_vts_loader.dart';
import '../../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../../../shared/widgets/open_vts_search_field.dart';
import '../../../../shared/widgets/open_vts_searchable_dropdown.dart';
import '../../../fleet_list/screens/fleet_list_action.dart';
import '../../controllers/user_providers.dart';
import '../../controllers/user_vehicles_controller.dart';
import '../../models/user_vehicle_model.dart';
import '../../models/user_vehicle_state.dart';
import 'widgets/user_vehicle_card.dart';
import 'widgets/user_vehicle_status_segment.dart';

class UserVehiclesScreen extends ConsumerWidget {
  const UserVehiclesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userVehiclesControllerProvider);
    final controller = ref.read(userVehiclesControllerProvider.notifier);

    return OpenVtsPageScaffold(
      title: context.mobileText('Vehicles'),
      headerMode: OpenVtsPageHeaderMode.closeable,
      actions: [
        const FleetListAction(),
        Padding(
          padding: const EdgeInsets.only(right: OpenVtsSpacing.xxs),
          child: IconButton(
            tooltip: context.mobileText('Refresh'),
            onPressed: state.isRefreshing ? null : controller.refresh,
            icon: state.isRefreshing
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh_rounded, size: 18),
          ),
        ),
      ],
      body: _buildBody(
          context,
          state,
          controller,
          controller.isServerPaged
              ? ref.watch(vehicleFilterTypesProvider).valueOrNull ?? const []
              : const []),
    );
  }

  Widget _buildBody(
    BuildContext context,
    UserVehiclesState state,
    UserVehiclesController controller,
    List<UserVehicleTypeOption> referenceTypes,
  ) {
    if (state.isLoading && state.vehicles.isEmpty) {
      return const OpenVtsLoader();
    }

    if (state.errorMessage != null && state.vehicles.isEmpty) {
      return OpenVtsErrorView(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }

    final typeOptions = _typeOptions(state.vehicles,
        serverPaged: controller.isServerPaged,
        reference: referenceTypes,
        active: state.typeFilter);

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverList.list(children: [
            _ToolbarCard(
              state: state,
              typeOptions: typeOptions,
              onSearchChanged: controller.setSearchQuery,
              onStatusChanged: controller.setStatusFilter,
              onTypeChanged: controller.setTypeFilter,
              onClearFilters: controller.clearFilters,
            ),
            if (state.errorMessage != null) ...[
              const SizedBox(height: OpenVtsSpacing.sm),
              _InlineError(message: state.errorMessage!),
            ],
            const SizedBox(height: OpenVtsSpacing.sm),
            if (state.filteredVehicles.isEmpty)
              OpenVtsEmptyState(
                title: state.hasActiveFilters
                    ? context.mobileText('No vehicles found')
                    : context.mobileText('No vehicles'),
                message: state.hasActiveFilters
                    ? context.mobileText('Try a different search or filter.')
                    : context.mobileText('No vehicles assigned yet.'),
              ),
          ]),
          SliverList.builder(
              itemCount: state.filteredVehicles.length,
              itemBuilder: (context, index) {
                final vehicle = state.filteredVehicles[index];
                return Padding(
                    key: ValueKey(vehicle.id),
                    padding: const EdgeInsets.only(bottom: OpenVtsSpacing.sm),
                    child: UserVehicleCard(vehicle: vehicle));
              }),
          if (controller.pager != null)
            SliverToBoxAdapter(
                child: ServerListPagination(
                    meta: state.pagination,
                    loading: state.isLoading || state.isRefreshing,
                    onPageChanged: controller.goToPage)),
          const SliverToBoxAdapter(child: SizedBox(height: OpenVtsSpacing.lg)),
        ],
      ),
    );
  }
}

class _ToolbarCard extends StatelessWidget {
  const _ToolbarCard({
    required this.state,
    required this.typeOptions,
    required this.onSearchChanged,
    required this.onStatusChanged,
    required this.onTypeChanged,
    required this.onClearFilters,
  });

  final UserVehiclesState state;
  final List<_TypeFilterOption> typeOptions;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<UserVehicleStatusFilter> onStatusChanged;
  final ValueChanged<String?> onTypeChanged;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.mobileText("{value1} of {value2} vehicles", {
                    'value1': (state.filteredVehicles.length).toString(),
                    'value2': (state.pagination?.total ?? state.vehicles.length)
                        .toString(),
                  }),
                  style: OpenVtsTypography.label.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (typeOptions.length > 1 || state.typeFilter != null)
                Flexible(
                    child: _TypeFilterButton(
                        value: state.typeFilter,
                        options: typeOptions,
                        onChanged: onTypeChanged)),
              if (state.hasActiveFilters)
                IconButton(
                    tooltip: context.mobileText('Clear'),
                    onPressed: onClearFilters,
                    icon: const Icon(Icons.filter_alt_off_outlined, size: 20)),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          OpenVtsSearchField(
            value: state.searchQuery,
            hintText: context.widgetL10n.search,
            onChanged: onSearchChanged,
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          UserVehicleStatusSegment(
            serverPaged: state.pagination != null,
            current: state.statusFilter,
            onChanged: onStatusChanged,
            counts: state.pagination == null
                ? _calculateStatusCounts(state.vehicles)
                : null,
          ),
        ],
      ),
    );
  }
}

class _TypeFilterButton extends StatelessWidget {
  const _TypeFilterButton({
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String? value;
  final List<_TypeFilterOption> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final selected = _selectedOption;
    final isSelected = value != null;
    final backgroundColor =
        isSelected ? _primaryInkColor(context) : _softSurfaceColor(context);
    final textColor = isSelected
        ? Theme.of(context).colorScheme.onPrimary
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return Semantics(
        button: true,
        label: context.mobileText('Vehicle type filter'),
        child: InkWell(
          borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
          onTap: () async {
            final choice = await showOpenVtsDropdownPicker<String>(
                context: context,
                title: context.mobileText('Vehicle type filter'),
                selectedValue: value ?? '',
                searchHintText: context.widgetL10n.search,
                options: [
                  OpenVtsDropdownOption(
                      value: '', label: context.mobileText('All Types')),
                  for (final item in options)
                    OpenVtsDropdownOption(value: item.value, label: item.label),
                ]);
            if (!context.mounted || choice == null) return;
            final filter = choice.option?.value;
            onChanged(filter == '' ? null : filter);
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
              border: Border.all(color: _softBorderColor(context)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.category_outlined, size: 15, color: textColor),
                const SizedBox(width: 6),
                Flexible(
                    child: Text(
                  selected?.label ?? context.mobileText('All Types'),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: OpenVtsTypography.meta.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w800,
                  ),
                )),
                const SizedBox(width: 4),
                Icon(Icons.expand_more_rounded, size: 16, color: textColor),
              ],
            ),
          ),
        ));
  }

  _TypeFilterOption? get _selectedOption {
    for (final option in options) {
      if (option.value == value) return option;
    }
    return null;
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      decoration: BoxDecoration(
        color: OpenVtsColors.error.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
        border: Border.all(color: OpenVtsColors.error.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 16,
            color: OpenVtsColors.error,
          ),
          const SizedBox(width: OpenVtsSpacing.xs),
          Expanded(
            child: Text(
              message,
              style: OpenVtsTypography.meta.copyWith(
                color: OpenVtsColors.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeFilterOption {
  const _TypeFilterOption({required this.value, required this.label});

  final String value;
  final String label;
}

List<_TypeFilterOption> _typeOptions(List<UserVehicleListItem> vehicles,
    {bool serverPaged = false,
    List<UserVehicleTypeOption> reference = const [],
    String? active}) {
  final byValue = <String, _TypeFilterOption>{};
  if (serverPaged) {
    for (final entry in reference) {
      final name = entry.name.trim();
      if (name.isNotEmpty) {
        byValue[name] = _TypeFilterOption(value: name, label: name);
      }
    }
    if (active != null && active.isNotEmpty) {
      byValue.putIfAbsent(
          active, () => _TypeFilterOption(value: active, label: active));
    }
  }
  for (final vehicle in vehicles) {
    final type = vehicle.vehicleType;
    if (type == null) continue;
    final value = serverPaged
        ? type.name.trim()
        : type.id.trim().isNotEmpty
            ? type.id.trim().toLowerCase()
            : type.slug.trim().isNotEmpty
                ? type.slug.trim().toLowerCase()
                : type.name.trim().toLowerCase();
    if (value.isEmpty) continue;
    final label = type.name.trim().isNotEmpty
        ? type.name.trim()
        : type.slug.trim().isNotEmpty
            ? type.slug.trim()
            : type.id.trim();
    byValue[value] = _TypeFilterOption(value: value, label: label);
  }
  final options = byValue.values.toList(growable: false)
    ..sort((left, right) => left.label.compareTo(right.label));
  return options;
}

Map<UserVehicleStatusFilter, int> _calculateStatusCounts(
  List<UserVehicleListItem> vehicles,
) {
  final counts = <UserVehicleStatusFilter, int>{
    UserVehicleStatusFilter.all: vehicles.length,
    UserVehicleStatusFilter.active: 0,
    UserVehicleStatusFilter.inactive: 0,
    UserVehicleStatusFilter.licenseBlocked: 0,
  };

  for (final vehicle in vehicles) {
    if (vehicle.isLicenseBlocked) {
      counts[UserVehicleStatusFilter.licenseBlocked] =
          (counts[UserVehicleStatusFilter.licenseBlocked] ?? 0) + 1;
    } else if (vehicle.isActive) {
      counts[UserVehicleStatusFilter.active] =
          (counts[UserVehicleStatusFilter.active] ?? 0) + 1;
    } else {
      counts[UserVehicleStatusFilter.inactive] =
          (counts[UserVehicleStatusFilter.inactive] ?? 0) + 1;
    }
  }

  return counts;
}

Color _softSurfaceColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? OpenVtsColors.darkSurface
      : OpenVtsColors.background;
}

Color _softBorderColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? OpenVtsColors.darkBorder
      : OpenVtsColors.border;
}

Color _primaryInkColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? OpenVtsColors.darkTextPrimary
      : OpenVtsColors.brandInk;
}
