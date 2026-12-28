import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/router/route_paths.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/helpers/widget_localizations.dart';
import '../../../../auth/controllers/auth_controller.dart';
import '../../../../fleet_list/controllers/fleet_list_controller.dart';
import '../../../../fleet_list/screens/fleet_vehicle_avatar.dart';
import 'user_dashboard_widget_card.dart';

/// A snapshot on dashboard refresh. Only the full List refreshes periodically.
class UserVehiclesListWidget extends ConsumerWidget {
  const UserVehiclesListWidget({required this.refreshTick, super.key});

  final int refreshTick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider.select((auth) => auth.user));
    if (user == null ||
        !user.access.canAccessPath(user.role, RoutePaths.userList)) {
      return const SizedBox.shrink();
    }
    final provider = fleetPreviewProvider(refreshTick);
    final state = ref.watch(provider);
    final results = state.results;
    final l = context.widgetL10n;
    final refresh = ref.read(provider.notifier).refresh;
    return UserDashboardWidgetCard(
      title: l.vehicles,
      onRefresh: state.loading ? null : refresh,
      isLoading: state.loading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.failed)
            TextButton(
                onPressed: refresh,
                child: Text(
                    context.mobileText('Unable to load vehicles. Retry.'))),
          if (results != null && !state.failed && results.entries.isEmpty)
            Text(context.mobileText('No vehicles found')),
          if (results != null)
            for (final entry in results.entries)
              ListTile(
                leading: FleetVehicleAvatar(entry: entry, size: 42),
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(entry.title,
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text(entry.hasTracker || entry.restricted
                    ? entry.status.label(context)
                    : l.mobileNoTrackingDevice),
                trailing: entry.canTrack
                    ? IconButton(
                        tooltip: l.mobileTrackVehicle,
                        icon: const Icon(Icons.my_location_rounded),
                        onPressed: () => context
                            .push(RoutePaths.userVehicleTrackingPath(entry.id)),
                      )
                    : null,
              ),
          OutlinedButton.icon(
            onPressed: () => context.push(RoutePaths.userList),
            icon: const Icon(Icons.format_list_bulleted_rounded),
            label: Text(results == null
                ? l.fleetList
                : '${l.fleetList} · ${results.total}'),
          ),
        ],
      ),
    );
  }
}
