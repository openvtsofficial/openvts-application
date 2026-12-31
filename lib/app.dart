import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_vts/app_entry.dart';

import 'core/access/workspace_scope_provider.dart';
import 'core/config/app_config.dart';
import 'core/localization/app_localization_delegates.dart';
import 'core/notifications/mobile_push_lifecycle_observer.dart';
import 'core/notifications/mobile_push_navigation.dart';
import 'core/notifications/mobile_push_service.dart';
import 'core/providers/app_preferences_provider.dart';
import 'core/providers/core_providers.dart';
import 'core/providers/network_status.dart';
import 'core/router/app_router.dart';
import 'core/theme/open_vts_theme.dart';
import 'features/auth/controllers/auth_controller.dart';
import 'features/auth/controllers/auth_state.dart';
import 'features/fleet_agent/fleet_agent_controller.dart';
import 'l10n/app_localizations.dart';
import 'shared/helpers/toast_helper.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    // Remove the icon and end any turn when the account or access changes.
    ref.listen(workspaceDataScopeProvider, (_, __) {
      ref.invalidate(fleetAgentControllerProvider);
    });
    final prefs = ref.watch(appLocalizationPreferencesProvider);

    return _MobilePushLifecycleScope(
      child: MaterialApp.router(
        title: AppConfig.appName,
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: ToastHelper.messengerKey,
        theme: OpenVtsTheme.light,
        darkTheme: OpenVtsTheme.dark,
        themeMode: prefs.themeMode,
        locale: Locale(prefs.languageCode),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: appLocalizationDelegates,
        routerConfig: router,
        builder: (context, child) {
          return Directionality(
            textDirection: prefs.textDirection,
            child: NetworkStatus(
                child: AppEntry(child: child ?? const SizedBox.shrink())),
          );
        },
      ),
    );
  }
}

class _MobilePushLifecycleScope extends ConsumerStatefulWidget {
  const _MobilePushLifecycleScope({required this.child});

  final Widget child;

  @override
  ConsumerState<_MobilePushLifecycleScope> createState() =>
      _MobilePushLifecycleScopeState();
}

class _MobilePushLifecycleScopeState
    extends ConsumerState<_MobilePushLifecycleScope> {
  late final MobilePushLifecycleObserver _lifecycleObserver;
  late final MobilePushNavigation _mobilePushNavigation;
  late final MobilePushService _mobilePushService;

  @override
  void initState() {
    super.initState();
    // Start the encrypted read while Flutter builds the initial route.
    // restoreSession shares this future and handles any storage failure.
    if (!ref.read(demoModeStoreProvider).isEnabled) {
      ref.read(tokenStorageProvider).hydrateCache().ignore();
    }
    _mobilePushNavigation = MobilePushNavigation(ref);
    _mobilePushService = ref.read(mobilePushServiceProvider)
      ..setNavigationHandler(_mobilePushNavigation.handleNotificationTap)
      ..setNotificationCenterRefreshHook(
        _mobilePushNavigation.handleForegroundMessage,
      );
    _lifecycleObserver = MobilePushLifecycleObserver(onResume: _handleResume)
      ..attach();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      // Run mobile push setup fully in the background after first frame so
      // notification failures cannot delay splash/login/role home rendering.
      Future<void>.microtask(() async {
        if (!mounted) {
          return;
        }

        final authState = ref.read(authControllerProvider);
        final controller = ref.read(mobilePushControllerProvider.notifier);
        controller.updateAuthenticationState(
          isAuthenticated: authState.hasVerifiedAccess,
        );
        // Hydrate cached push state only. Do not trigger remote config
        // fetches or token registration at cold startup — those are gated
        // and performed only after auth/session restore when allowed.
        unawaited(controller.initializeAfterAppStart());
        if (authState.hasVerifiedAccess) {
          unawaited(
            _mobilePushNavigation.consumePendingNotificationTapIfPossible(),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _mobilePushService
      ..setNavigationHandler(null)
      ..setNotificationCenterRefreshHook(null);
    _lifecycleObserver.detach();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authControllerProvider, (previous, next) {
      final controller = ref.read(mobilePushControllerProvider.notifier);
      controller.updateAuthenticationState(
        isAuthenticated: next.hasVerifiedAccess,
      );

      if (_shouldRegisterForAuthChange(previous, next)) {
        // Attempt background registration only when controller gating allows
        // it (cached permission, cached config, cooldown cleared, etc.).
        if (controller.shouldAttemptBackgroundRegistration) {
          unawaited(controller.registerTokenForCurrentSession());
        }
      }
      if (next.hasVerifiedAccess) {
        unawaited(
          _mobilePushNavigation.consumePendingNotificationTapIfPossible(),
        );
      }
    });

    return widget.child;
  }

  Future<void> _handleResume() async {
    final authState = ref.read(authControllerProvider);
    final controller = ref.read(mobilePushControllerProvider.notifier);
    controller.updateAuthenticationState(
      isAuthenticated: authState.hasVerifiedAccess,
    );

    // Resume path must not await network work and should only attempt
    // fire-and-forget registration when cached gating allows it.
    if (authState.hasVerifiedAccess &&
        controller.shouldAttemptBackgroundRegistration) {
      unawaited(controller.registerTokenForCurrentSession());
    }
  }

  bool _shouldRegisterForAuthChange(AuthState? previous, AuthState next) {
    if (!next.hasVerifiedAccess) {
      return false;
    }

    return previous?.hasVerifiedAccess != true ||
        previous?.user?.id != next.user?.id ||
        previous?.activeRole != next.activeRole;
  }
}
