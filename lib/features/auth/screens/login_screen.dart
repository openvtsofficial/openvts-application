import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/app_preferences_provider.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/router/route_paths.dart';
import '../../../core/theme/open_vts_colors.dart';
import '../../../core/theme/open_vts_radius.dart';
import '../../../core/theme/open_vts_spacing.dart';
import '../../../core/theme/open_vts_typography.dart';
import '../../../shared/helpers/mobile_text.dart';
import '../../../shared/helpers/toast_helper.dart';
import '../../../shared/widgets/open_vts_language_picker.dart';
import '../../../shared/widgets/open_vts_monochrome_image.dart';
import '../controllers/auth_controller.dart';
import '../controllers/auth_state.dart';
import '../widgets/login_form.dart';
import '../widgets/mfa_login_form.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AuthState>(authControllerProvider, (previous, next) {
      if (previous?.status != AuthStatus.authenticated &&
          next.status == AuthStatus.authenticated) {
        ToastHelper.showSuccess(
          next.isDemo
              ? context.mobileText('Demo workspace opened')
              : context.mobileText('Login successful'),
        );
      }

      if (previous?.status == AuthStatus.loading &&
          next.status == AuthStatus.unauthenticated &&
          next.errorMessage != null &&
          next.errorMessage!.trim().isNotEmpty) {
        ToastHelper.showError(
          next.errorMessage!.replaceFirst(
            RegExp(r'^ApiException\(\d+\):\s*'),
            '',
          ),
        );
      }
    });

    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.status == AuthStatus.loading;
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            key: const ValueKey('login-language'),
            tooltip: context.mobileText('Language'),
            icon: const Icon(Icons.language_rounded),
            onPressed: () => showOpenVtsLanguagePicker(context),
          ),
          IconButton(
            onPressed: () async {
              await ref.read(themeModeProvider.notifier).toggle();
              if (context.mounted) {
                ref.invalidate(appLocalizationPreferencesProvider);
              }
            },
            tooltip: dark
                ? context.mobileText('Switch to light mode')
                : context.mobileText('Switch to dark mode'),
            icon: Icon(
                dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
          ),
          IconButton(
            tooltip: context.mobileText('Scan server QR code'),
            onPressed: () => context.push(RoutePaths.apiBaseUrlScanner),
            icon: const Icon(Icons.qr_code_scanner_rounded),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
          child: Center(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width < 360 ? 20 : 28,
              vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: _LoginPanel(
              isLoading: isLoading,
              errorMessage: authState.errorMessage,
              mfaForm: authState.mfaChallenge == null
                  ? null
                  : MfaLoginForm(
                      isLoading: authState.isVerifyingMfa,
                      onSubmit:
                          ref.read(authControllerProvider.notifier).verifyMfa,
                      onCancel:
                          ref.read(authControllerProvider.notifier).cancelMfa,
                    ),
              onSubmit: (identifier, password) {
                ref
                    .read(authControllerProvider.notifier)
                    .login(identifier: identifier, password: password);
              },
              onDemo: () {
                ref.read(authControllerProvider.notifier).enterDemo();
              },
            ),
          ),
        ),
      )),
    );
  }
}

class _LoginPanel extends StatelessWidget {
  const _LoginPanel({
    required this.isLoading,
    required this.onSubmit,
    required this.onDemo,
    this.errorMessage,
    this.mfaForm,
  });

  final bool isLoading;
  final String? errorMessage;
  final Widget? mfaForm;
  final void Function(String email, String password) onSubmit;
  final VoidCallback onDemo;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        OpenVtsMonochromeImage(
            child: Image.asset(
          isDark ? 'assets/brand/dark-logo.png' : 'assets/brand/logo.png',
          height: 62,
          cacheHeight: 190,
          errorBuilder: (_, __, ___) {
            return Text(
              context.mobileText('Open VTS'),
              style: OpenVtsTypography.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? OpenVtsColors.white : null,
              ),
            );
          },
        )),
        const SizedBox(height: OpenVtsSpacing.xxl),
        mfaForm ??
            LoginForm(
              isLoading: isLoading,
              onSubmit: onSubmit,
              onDemo: onDemo,
            ),
        if (errorMessage != null) ...[
          const SizedBox(height: OpenVtsSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(OpenVtsSpacing.sm),
            decoration: BoxDecoration(
              color: OpenVtsColors.error.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(OpenVtsRadius.md),
              border: Border.all(
                color: OpenVtsColors.error.withValues(alpha: 0.16),
              ),
            ),
            child: Text(
              errorMessage!,
              style: OpenVtsTypography.body.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
