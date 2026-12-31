import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/controllers/auth_controller.dart';
import '../../l10n/app_localizations.dart';

final offlineProvider = StreamProvider<bool>((ref) async* {
  final network = Connectivity();
  bool offline(List<ConnectivityResult> connections) =>
      connections.isEmpty ||
      connections.every((c) => c == ConnectivityResult.none);
  yield offline(await network.checkConnectivity());
  yield* network.onConnectivityChanged.map(offline).distinct();
});

class NetworkStatus extends ConsumerWidget {
  const NetworkStatus({required this.child, super.key});
  final Widget child;

  static bool offlineOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_ConnectionState>()?.offline ??
      false;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offline = ref.watch(offlineProvider).valueOrNull == true;
    ref.listen(offlineProvider, (before, next) {
      if (before?.valueOrNull == true && next.valueOrNull == false) {
        ref.read(authControllerProvider.notifier).refreshAccess();
      }
    });
    final colors = Theme.of(context).colorScheme;
    // Keep Navigator mounted while the connection changes, including dialogs.
    return Column(children: [
      if (offline)
        Material(
          color: colors.errorContainer,
          child: SafeArea(
              bottom: false,
              child: Semantics(
                liveRegion: true,
                child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.wifi_off_rounded,
                              size: 17, color: colors.onErrorContainer),
                          const SizedBox(width: 8),
                          Flexible(
                              child: Text(
                                  AppLocalizations.of(context).networkOffline,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                          color: colors.onErrorContainer))),
                        ])),
              )),
        ),
      Expanded(
          child: _ConnectionState(
        offline: offline,
        child: MediaQuery.removePadding(
            context: context, removeTop: offline, child: child),
      )),
    ]);
  }
}

class _ConnectionState extends InheritedWidget {
  const _ConnectionState({required this.offline, required super.child});
  final bool offline;

  @override
  bool updateShouldNotify(_ConnectionState oldWidget) =>
      offline != oldWidget.offline;
}
