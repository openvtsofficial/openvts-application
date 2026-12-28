import 'dart:convert';

import '../../features/auth/models/current_user.dart';
import '../router/route_paths.dart';
import '../storage/local_cache.dart';

/// A bounded, display-only list of local launcher identifiers. No grants,
/// server payloads, credentials or vehicle data are stored here.
class HomeNavigationCache {
  HomeNavigationCache(this.cache, this.server);
  final LocalCache cache;
  final String server;
  static const _paths = {
    RoutePaths.userList,
    RoutePaths.userDashboard,
    RoutePaths.userVehicles,
    RoutePaths.userMap,
    RoutePaths.userReports,
    RoutePaths.userLandmarksStudio,
    RoutePaths.userTrackLinks,
    RoutePaths.userSupport,
    RoutePaths.userMessages,
    RoutePaths.userTransactions,
    RoutePaths.userSettings,
    RoutePaths.userAccounts,
    RoutePaths.userNotifications,
    RoutePaths.userOperations,
    RoutePaths.adminList,
    RoutePaths.adminDashboard,
    RoutePaths.adminUsers,
    RoutePaths.adminVehicles,
    RoutePaths.adminDrivers,
    RoutePaths.adminTeam,
    RoutePaths.adminInventory,
    RoutePaths.adminMap,
    RoutePaths.adminPayments,
    RoutePaths.adminSupport,
    RoutePaths.adminCalendar,
    RoutePaths.adminLogs,
    RoutePaths.adminPlans,
    RoutePaths.adminSettings,
    RoutePaths.adminTransactions,
    RoutePaths.superadminList,
    RoutePaths.superadminDashboard,
    RoutePaths.superadminAdministrators,
    RoutePaths.superadminVehicles,
    RoutePaths.superadminMap,
    RoutePaths.superadminCalendar,
    RoutePaths.superadminServer,
    RoutePaths.superadminSupport,
    RoutePaths.superadminPayments,
    RoutePaths.superadminSettings,
    RoutePaths.driverDashboard,
    RoutePaths.driverTrips,
    RoutePaths.driverCalendar,
    RoutePaths.driverDocuments,
    RoutePaths.driverMessages,
    RoutePaths.driverSettings,
  };

  String _key(CurrentUser user) => 'home.tiles.v1.${user.role.apiValue}';

  Set<String> read(CurrentUser user) {
    try {
      final data = jsonDecode(cache.getString(_key(user)) ?? 'null');
      if (data is! Map ||
          data['server'] != server ||
          data['id'] != user.id ||
          data['routes'] is! List) {
        return const {};
      }
      return (data['routes'] as List)
          .whereType<String>()
          .where(_paths.contains)
          .toSet();
    } catch (_) {
      return const {};
    }
  }

  Future<void> remember(CurrentUser user) async {
    if (!user.accessLoaded) return;
    try {
      final value = jsonEncode({
        'server': server,
        'id': user.id,
        'routes': _paths
            .where((p) => user.access.canAccessPath(user.role, p))
            .toList(),
      });
      if (cache.getString(_key(user)) != value) {
        await cache.setString(_key(user), value);
      }
    } catch (_) {
      // Local navigation is optional.
    }
  }
}
