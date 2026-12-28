import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/open_vts_spacing.dart';
import '../../features/auth/controllers/auth_controller.dart';
import '../helpers/widget_localizations.dart';

enum OpenVtsPageHeaderMode { standard, closeable }

class OpenVtsPageScaffold extends ConsumerWidget {
  const OpenVtsPageScaffold({
    required this.title,
    required this.body,
    this.actions,
    this.leading,
    this.padding = const EdgeInsets.all(OpenVtsSpacing.sm),
    this.headerMode = OpenVtsPageHeaderMode.standard,
    this.onClose,
    super.key,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? leading;
  final EdgeInsetsGeometry padding;
  final OpenVtsPageHeaderMode headerMode;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(
      authControllerProvider.select((state) => state.role),
    );

    return Scaffold(
      appBar: headerMode == OpenVtsPageHeaderMode.closeable
          ? _CloseablePageHeader(
              title: title,
              actions: actions,
              leading: leading,
              onClose: onClose,
              closeFallbackRoute: role?.homePath,
            )
          : AppBar(
              leading: leading,
              title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
              actions: actions,
            ),
      body: SafeArea(
        child: Padding(padding: padding, child: body),
      ),
    );
  }
}

class _CloseablePageHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const _CloseablePageHeader({
    required this.title,
    this.actions,
    this.leading,
    this.onClose,
    this.closeFallbackRoute,
  });

  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final VoidCallback? onClose;
  final String? closeFallbackRoute;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final back = leading == null && onClose == null;

    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: preferredSize.height,
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      elevation: 0,
      scrolledUnderElevation: 0,
      leading:
          back ? BackButton(onPressed: () => _handleClose(context)) : leading,
      leadingWidth: 56,
      titleSpacing: back ? 0 : OpenVtsSpacing.sm,
      title: Tooltip(
          message: title,
          excludeFromSemantics: true,
          child: Text(title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.appBarTheme.titleTextStyle?.copyWith(
                  fontWeight: FontWeight.w700, letterSpacing: -.35))),
      actions: [
        ...?actions,
        if (!back)
          IconButton(
            tooltip: context.widgetL10n.close,
            onPressed: onClose ?? () => _handleClose(context),
            icon: const Icon(Icons.close_rounded, size: 22),
          ),
        const SizedBox(width: 4),
      ],
    );
  }

  void _handleClose(BuildContext context) {
    if (context.canPop()) {
      context.pop();
      return;
    }

    if (closeFallbackRoute != null) {
      context.go(closeFallbackRoute!);
    }
  }
}
