import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/helpers/widget_localizations.dart';
import '../../auth/controllers/auth_controller.dart';

/// Direct access without returning to the launcher or requiring a map load.
class FleetListAction extends ConsumerWidget {
  const FleetListAction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user =
        ref.watch(authControllerProvider.select((state) => state.user));
    final path = user?.role.fleetListPath;
    if (user == null ||
        path == null ||
        !user.access.canAccessPath(user.role, path)) {
      return const SizedBox.shrink();
    }
    return IconButton(
      tooltip: context.widgetL10n.fleetList,
      onPressed: () => context.push(path),
      icon: const Icon(Icons.format_list_bulleted_rounded),
    );
  }
}
