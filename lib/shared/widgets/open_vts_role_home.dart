import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/router/route_paths.dart';
import '../../core/theme/open_vts_typography.dart';
import '../../features/auth/controllers/auth_state.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/open_vts_monochrome_image.dart';
import '../utils/api_file_url.dart';
import 'open_vts_language_picker.dart';
import 'open_vts_search_field.dart';

class OpenVtsRoleHomeItem {
  const OpenVtsRoleHomeItem({
    required this.label,
    required this.icon,
    required this.route,
    this.enabled = true,
  });

  final String label;
  final IconData icon;
  final String route;
  final bool enabled;

  Iterable<OpenVtsRoleHomeItem> forHome(AuthState state) sync* {
    final user = state.user;
    if (user == null) return;
    if (user.access.canAccessPath(user.role, route)) {
      yield this;
    } else if (!user.accessLoaded && state.previewRoutes.contains(route)) {
      yield OpenVtsRoleHomeItem(
          label: label, icon: icon, route: route, enabled: false);
    }
  }
}

String? resolveProfileImageUrl(String baseUrl, String? profileUrl) =>
    resolveApiFileUrl(baseUrl, profileUrl ?? '');

class OpenVtsRoleHome extends StatelessWidget {
  static Future<PackageInfo>? _packageInfo;

  const OpenVtsRoleHome({
    required this.displayName,
    required this.roleLabel,
    required this.items,
    required this.onToggleTheme,
    this.onNotificationsPressed,
    this.onLanguagePressed,
    this.onRefresh,
    this.accessAvailable = true,
    this.checkingAccess = false,
    required this.onProfilePressed,
    this.notificationBadgeCount = 0,
    this.profileImageUrl,
    super.key,
  });

  final String displayName;
  final String roleLabel;
  final List<OpenVtsRoleHomeItem> items;
  final VoidCallback onToggleTheme;
  final VoidCallback? onNotificationsPressed;
  final VoidCallback? onLanguagePressed;
  final Future<void> Function()? onRefresh;
  final bool accessAvailable;
  final bool checkingAccess;
  final VoidCallback onProfilePressed;
  final int notificationBadgeCount;
  final String? profileImageUrl;

  static const _featuredRoutes = {
    RoutePaths.userList,
    RoutePaths.userMap,
    RoutePaths.superadminList,
    RoutePaths.superadminMap,
    RoutePaths.adminList,
    RoutePaths.adminMap,
    RoutePaths.driverTrips,
    RoutePaths.driverCalendar,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final featured =
        items.where((item) => _featuredRoutes.contains(item.route)).toList();
    final apps = items.where((item) => !featured.contains(item)).toList();
    final scroll = CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          sliver: SliverToBoxAdapter(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (MediaQuery.textScalerOf(context).scale(1) > 1.5
                          ? OpenVtsTypography.titleSmall
                          : OpenVtsTypography.titleMedium)
                      .copyWith(
                          fontWeight: FontWeight.w700, letterSpacing: -.4)),
              const SizedBox(height: 2),
              Text(l.homeWorkspace(roleLabel),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: scheme.onSurfaceVariant)),
              if (checkingAccess) ...[
                const SizedBox(height: 12),
                LinearProgressIndicator(
                    minHeight: 2, semanticsLabel: l.loading),
                if (!items.any((item) => !item.enabled)) ...[
                  const SizedBox(height: 12),
                  // A first login has no safe tile labels to preview yet.
                  ExcludeSemantics(
                    child: Row(
                      key: const ValueKey('home-pending-navigation'),
                      spacing: 12,
                      children: List.generate(
                          2,
                          (_) => Expanded(
                                child: Container(
                                  height: 64,
                                  decoration: BoxDecoration(
                                    color: scheme.surfaceContainerHigh,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              )),
                    ),
                  ),
                ],
              ] else if (!accessAvailable) ...[
                const SizedBox(height: 16),
                Semantics(
                    liveRegion: true,
                    child: Text(l.homeAccessUnavailable,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: scheme.error))),
                if (onRefresh != null)
                  TextButton.icon(
                    key: const ValueKey('home-retry-access'),
                    onPressed: onRefresh,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l.retry),
                  ),
              ],
              if (featured.isNotEmpty) ...[
                const SizedBox(height: 12),
                LayoutBuilder(builder: (context, box) {
                  final stack =
                      MediaQuery.textScalerOf(context).scale(17) > 28 ||
                          box.maxWidth < 270;
                  return Wrap(spacing: 12, runSpacing: 12, children: [
                    for (final (index, item) in featured.indexed)
                      SizedBox(
                          width: stack || featured.length == 1
                              ? box.maxWidth
                              : (box.maxWidth - 12) / 2,
                          child:
                              _QuickAction(item: item, emphasized: index == 0)),
                  ]);
                }),
              ],
            ],
          )),
        ),
        _AppGrid(items: apps),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: FutureBuilder<PackageInfo>(
                    future: _packageInfo ??= PackageInfo.fromPlatform(),
                    builder: (context, snapshot) =>
                        Column(mainAxisSize: MainAxisSize.min, children: [
                          Text(l.homeCopyright,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant)),
                          if (snapshot.hasData)
                            Text('${l.homeVersion} ${snapshot.data!.version}',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.labelMedium
                                    ?.copyWith(color: scheme.onSurfaceVariant)),
                        ])),
              )),
        ),
      ],
    );
    return Scaffold(
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 980),
        child: Column(children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 3, 8, 3),
            child: Row(children: [
              Expanded(
                  child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: OpenVtsMonochromeImage(
                    child: Image.asset(
                  isDark
                      ? 'assets/brand/dark-logo.png'
                      : 'assets/brand/logo.png',
                  height: 34,
                  fit: BoxFit.contain,
                  semanticLabel: l.appTitle,
                  errorBuilder: (_, __, ___) => Text(l.appTitle,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                )),
              )),
              IconButton(
                  key: const ValueKey('home-language'),
                  tooltip: l.language,
                  icon: const Icon(Icons.language_rounded, size: 21),
                  onPressed: onLanguagePressed ??
                      () => showOpenVtsLanguagePicker(context)),
              IconButton(
                  key: const ValueKey('home-theme'),
                  tooltip: isDark ? l.lightMode : l.darkMode,
                  icon: Icon(
                      isDark
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                      size: 21),
                  onPressed: onToggleTheme),
              if (onNotificationsPressed != null)
                IconButton(
                    key: const ValueKey('home-notifications'),
                    tooltip: l.notifications,
                    onPressed: onNotificationsPressed,
                    icon: Badge.count(
                        maxCount: 99,
                        offset: const Offset(0, -4),
                        count: notificationBadgeCount,
                        isLabelVisible: notificationBadgeCount > 0,
                        backgroundColor: scheme.primary,
                        textColor: scheme.onPrimary,
                        child: const Icon(Icons.notifications_none_rounded))),
              IconButton(
                  key: const ValueKey('home-profile'),
                  tooltip: l.profile,
                  onPressed: onProfilePressed,
                  padding: const EdgeInsets.all(6),
                  icon: CircleAvatar(
                    radius: 18,
                    backgroundColor: scheme.primary,
                    foregroundColor: scheme.onPrimary,
                    child: profileImageUrl == null
                        ? Padding(
                            padding: const EdgeInsets.all(5),
                            child: FittedBox(
                                child: Text(_initialsFromName(displayName),
                                    style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700))))
                        : ClipOval(
                            child: OpenVtsMonochromeImage(
                                child: Image.network(profileImageUrl!,
                                    cacheWidth: 120,
                                    width: 36,
                                    height: 36,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(
                                        Icons.person_outline_rounded,
                                        size: 18)))),
                  )),
            ]),
          ),
          const Divider(height: 1),
          Expanded(
              child: onRefresh == null
                  ? scroll
                  : RefreshIndicator(onRefresh: onRefresh!, child: scroll)),
        ]),
      ))),
    );
  }

  static String _initialsFromName(String value) {
    final parts = value
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();

    if (parts.isEmpty) {
      return 'OV';
    }

    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }

    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }
}

class _AppGrid extends StatefulWidget {
  const _AppGrid({required this.items});
  final List<OpenVtsRoleHomeItem> items;
  @override
  State<_AppGrid> createState() => _AppGridState();
}

class _AppGridState extends State<_AppGrid> {
  bool _searching = false;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final base = width >= 980
        ? 6
        : width >= 760
            ? 5
            : width >= 520
                ? 4
                : 3;
    final columns = scale > 2
        ? math.max(1, base - 2)
        : scale > 1.3
            ? math.max(2, base - 1)
            : base;
    final iconBox = width < 520 ? 44.0 : 50.0;
    final extent = iconBox + 17 + scale * 34;
    final theme = Theme.of(context);
    final visible = widget.items
        .where((item) => item.label.toLowerCase().contains(_query))
        .toList();
    return SliverMainAxisGroup(slivers: [
      SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 8, 2),
          sliver: SliverToBoxAdapter(
              child: Row(children: [
            Expanded(
                child: _searching
                    ? OpenVtsSearchField(
                        hintText: l.search,
                        autofocus: true,
                        onChanged: (s) =>
                            setState(() => _query = s.trim().toLowerCase()))
                    : Text(l.fleetAllApps,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700))),
            if (widget.items.length > 6)
              IconButton(
                  tooltip: _searching ? l.close : l.search,
                  onPressed: () => setState(() {
                        _searching = !_searching;
                        _query = '';
                      }),
                  icon: Icon(
                      _searching ? Icons.close_rounded : Icons.search_rounded)),
          ]))),
      if (visible.isEmpty && _query.isNotEmpty)
        SliverToBoxAdapter(child: Center(child: Text(l.noData))),
      SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisExtent: extent,
                crossAxisSpacing: 6),
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final item = visible[i];
              return Semantics(
                  button: true,
                  child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: item.enabled
                            ? () => context.push(item.route)
                            : null,
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AnimatedContainer(
                                  duration: const Duration(milliseconds: 140),
                                  width: iconBox,
                                  height: iconBox,
                                  decoration: BoxDecoration(
                                      color: theme.colorScheme.surface,
                                      border: Border.all(
                                          color:
                                              theme.colorScheme.outlineVariant),
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Icon(item.icon,
                                      size: 22,
                                      color: item.enabled
                                          ? null
                                          : theme.disabledColor)),
                              const SizedBox(height: 5),
                              Text(item.label,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: OpenVtsTypography.label.copyWith(
                                      fontSize: 13,
                                      height: 1.25,
                                      fontWeight: FontWeight.w600)),
                            ]),
                      )));
            },
          )),
    ]);
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.item, required this.emphasized});
  final OpenVtsRoleHomeItem item;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = emphasized ? scheme.onPrimary : scheme.onSurface;
    final surface = emphasized ? scheme.primary : scheme.surface;
    return Semantics(
        button: true,
        child: Material(
          color: surface,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                  color: emphasized ? surface : scheme.outlineVariant)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
              onTap: item.enabled ? () => context.push(item.route) : null,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 38),
                  child: Row(children: [
                    Icon(item.icon, size: 22, color: ink),
                    const SizedBox(width: 10),
                    Expanded(
                        child: Text(item.label,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                    color: ink, fontWeight: FontWeight.w600))),
                    const SizedBox(width: 4),
                    Icon(
                        item.enabled
                            ? Icons.arrow_forward_rounded
                            : Icons.cloud_off_outlined,
                        size: 17,
                        color: ink),
                  ]),
                ),
              )),
        ));
  }
}
