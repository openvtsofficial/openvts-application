import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/router/route_paths.dart';
import '../../../core/utils/date_time_formatter.dart';
import '../../../core/utils/unit_formatter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/helpers/mobile_text.dart';
import '../../../shared/models/user_role.dart';
import '../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../../shared/widgets/open_vts_search_field.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/fleet_list_controller.dart';
import '../models/fleet_entry.dart';
import 'fleet_history_sheet.dart';
import 'fleet_vehicle_avatar.dart';

part 'fleet_entry_tile.dart';

class FleetListScreen extends ConsumerWidget {
  const FleetListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = ref.watch(workspaceDataScopeProvider);
    final actor =
        ref.watch(authControllerProvider.select((value) => value.user));
    final path = actor?.role.fleetListPath;
    if (actor == null ||
        path == null ||
        !actor.access.canAccessPath(actor.role, path)) {
      return const SizedBox.shrink();
    }
    return _Directory(key: ValueKey(scope), role: actor.role);
  }
}

class _Directory extends ConsumerStatefulWidget {
  const _Directory({required this.role, super.key});
  final UserRole role;
  @override
  ConsumerState<_Directory> createState() => _DirectoryState();
}

class _DirectoryState extends ConsumerState<_Directory>
    with WidgetsBindingObserver {
  final _search = TextEditingController();
  final _controlsKey = GlobalKey();
  final _scroll = ScrollController();
  final _filters = ScrollController();
  Timer? _timer;
  String? _expanded;
  bool _visible = false;
  bool _foreground = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = ModalRoute.isCurrentOf(context) ?? true;
    if (visible != _visible) {
      _visible = visible;
      _scheduleRefresh();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _scheduleRefresh();
    if (_foreground && _visible) _refreshIfIdle();
  }

  void _scheduleRefresh() {
    _timer?.cancel();
    if (_visible && _foreground) {
      _timer =
          Timer.periodic(const Duration(seconds: 30), (_) => _refreshIfIdle());
    }
  }

  void _refreshIfIdle() {
    if (!mounted || ref.read(fleetListProvider).loading) return;
    if (_scroll.hasClients && _scroll.position.isScrollingNotifier.value) {
      return;
    }
    unawaited(ref.read(fleetListProvider.notifier).refresh());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _scroll.dispose();
    _filters.dispose();
    _search.dispose();
    super.dispose();
  }

  void _filter({String? search, FleetStatus? status}) {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    _expanded = null;
    ref.read(fleetListProvider.notifier).filter(search: search, status: status);
  }

  void _reset() {
    _search.clear();
    if (_filters.hasClients) _filters.jumpTo(0);
    _filter(search: '', status: FleetStatus.all);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(fleetListProvider);
    final controller = ref.read(fleetListProvider.notifier);
    final results = state.results;
    final rows = results?.entries ?? const <FleetEntry>[];
    final scheme = Theme.of(context).colorScheme;
    final fmt = ref.watch(appDateFormatterProvider);
    final units = ref.watch(unitFormatterProvider);
    final total = results == null
        ? null
        : NumberFormat.decimalPattern(AppLanguage.formatLocale(l.localeName))
            .format(results.total);
    final mapPath = switch (widget.role) {
      UserRole.superadmin => RoutePaths.superadminMap,
      UserRole.admin || UserRole.team => RoutePaths.adminMap,
      _ => RoutePaths.userMap,
    };
    ref.listen(fleetListProvider.select((s) => s.results?.start),
        (previous, next) {
      if (previous != null && previous != next) {
        _expanded = null;
        if (_scroll.hasClients) _scroll.jumpTo(0);
      }
    });
    final controls = Padding(
      key: _controlsKey,
      padding: const EdgeInsets.only(top: 12),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: OpenVtsSearchField(
              controller: _search,
              maxLength: 120,
              hintText: l.fleetSearch,
              onChanged: (value) => _filter(search: value)),
        ),
        const SizedBox(height: 5),
        _FleetFilters(
          selected: state.status,
          counts: state.counts,
          controller: _filters,
          onSelected: (status) {
            FocusScope.of(context).unfocus();
            _filter(status: status);
          },
        ),
        SizedBox(
            height: 1,
            child: state.loading
                ? const LinearProgressIndicator()
                : ColoredBox(
                    color: scheme.outlineVariant,
                    child: const SizedBox.expand())),
      ]),
    );
    final pager =
        results != null && (results.previous != null || results.next != null)
            ? Material(
                color: scheme.surface,
                child: Row(children: [
                  IconButton(
                      tooltip: l.prev,
                      icon: const Icon(Icons.chevron_left_rounded),
                      onPressed: state.loading || results.previous == null
                          ? null
                          : () => controller.page(previous: true)),
                  Expanded(
                      child: Text(
                          '${results.start + 1}–${results.start + rows.length} / $total',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelLarge)),
                  IconButton(
                      tooltip: l.next,
                      icon: const Icon(Icons.chevron_right_rounded),
                      onPressed: state.loading || results.next == null
                          ? null
                          : () => controller.page(previous: false)),
                ]))
            : null;
    return OpenVtsPageScaffold(
      title: l.fleetList,
      headerMode: OpenVtsPageHeaderMode.closeable,
      padding: EdgeInsets.zero,
      actions: [
        IconButton(
            tooltip: l.refresh,
            onPressed: state.loading ? null : controller.refresh,
            icon: const Icon(Icons.refresh_rounded)),
        IconButton(
            tooltip: l.fleetOpenMap,
            onPressed: () => context.push(mapPath),
            icon: const Icon(Icons.map_outlined)),
      ],
      body: ColoredBox(
          color: scheme.surface,
          child: Center(
              child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: LayoutBuilder(builder: (context, box) {
                    final compact = box.maxHeight <
                        260 + MediaQuery.textScalerOf(context).scale(48);
                    return Column(children: [
                      if (!compact) controls,
                      Expanded(
                          child: RefreshIndicator(
                        onRefresh: controller.refresh,
                        child: CustomScrollView(
                          key: const ValueKey('fleet-list-scroll'),
                          controller: _scroll,
                          physics: const AlwaysScrollableScrollPhysics(),
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          slivers: [
                            if (compact) SliverToBoxAdapter(child: controls),
                            if (state.failed)
                              SliverToBoxAdapter(
                                  child: TextButton.icon(
                                      icon: const Icon(Icons.refresh_rounded),
                                      onPressed: controller.refresh,
                                      label: Text(context.mobileText(
                                          'Unable to load vehicles. Retry.')))),
                            if (results != null &&
                                rows.isEmpty &&
                                !state.failed)
                              SliverToBoxAdapter(
                                  child: Padding(
                                      padding: const EdgeInsets.all(24),
                                      child: Column(children: [
                                        Icon(Icons.search_off_rounded,
                                            size: 38,
                                            color: scheme.onSurfaceVariant),
                                        const SizedBox(height: 12),
                                        Text(
                                            context.mobileText(
                                                'No vehicles found'),
                                            textAlign: TextAlign.center,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium),
                                        if (state.filtered)
                                          TextButton(
                                              onPressed: _reset,
                                              child: Text(l.fleetResetFilters)),
                                      ]))),
                            SliverList.builder(
                              itemCount: rows.length,
                              itemBuilder: (context, index) {
                                final entry = rows[index];
                                return _FleetEntryTile(
                                  key: ValueKey(entry.id),
                                  entry: entry,
                                  role: widget.role,
                                  formatter: fmt,
                                  units: units,
                                  expanded: _expanded == entry.id,
                                  toggle: () => setState(() => _expanded =
                                      _expanded == entry.id ? null : entry.id),
                                );
                              },
                            ),
                            if (compact && pager != null)
                              SliverToBoxAdapter(child: pager),
                            const SliverToBoxAdapter(
                                child: SizedBox(height: 12)),
                          ],
                        ),
                      )),
                      if (!compact && pager != null) pager,
                    ]);
                  })))),
    );
  }
}

class _FleetFilters extends StatelessWidget {
  const _FleetFilters(
      {required this.selected,
      required this.counts,
      required this.controller,
      required this.onSelected});

  final FleetStatus selected;
  final Map<FleetStatus, int> counts;
  final ScrollController controller;
  final ValueChanged<FleetStatus> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final number = NumberFormat.decimalPattern(
        AppLanguage.formatLocale(AppLocalizations.of(context).localeName));
    return Stack(children: [
      SingleChildScrollView(
        controller: controller,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.only(start: 8, end: 18),
        child: Row(children: [
          for (final status in FleetStatus.values.where((s) => s.query != null))
            Builder(builder: (tabContext) {
              final active = status == selected;
              return Semantics(
                selected: active,
                button: true,
                child: InkWell(
                  onTap: () {
                    if (active) return;
                    onSelected(status);
                    Scrollable.ensureVisible(tabContext,
                        alignment: .5,
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutCubic);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    constraints: const BoxConstraints(minHeight: 48),
                    decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                                width: 2.5,
                                color: active
                                    ? colors.onSurface
                                    : Colors.transparent))),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      if (status != FleetStatus.all) ...[
                        DecoratedBox(
                            decoration: BoxDecoration(
                                color: status.tone(context),
                                shape: BoxShape.circle),
                            child: const SizedBox.square(dimension: 7)),
                        const SizedBox(width: 6),
                      ],
                      Text(status.label(context),
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(
                                  fontWeight: active
                                      ? FontWeight.w800
                                      : FontWeight.w500,
                                  color: active
                                      ? colors.onSurface
                                      : colors.onSurfaceVariant)),
                      if (counts[status] case final count?) ...[
                        const SizedBox(width: 6),
                        DecoratedBox(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7),
                                color: active
                                    ? colors.onSurface
                                    : colors.surfaceContainerHighest),
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 6),
                                child: Text(number.format(count),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: active
                                                ? colors.surface
                                                : colors.onSurfaceVariant)))),
                      ],
                    ]),
                  ),
                ),
              );
            }),
        ]),
      ),
      PositionedDirectional(
          top: 0,
          bottom: 0,
          end: 0,
          width: 20,
          child: IgnorePointer(
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: AlignmentDirectional.centerStart,
                          end: AlignmentDirectional.centerEnd,
                          colors: [
                colors.surface.withValues(alpha: 0),
                colors.surface
              ]))))),
    ]);
  }
}
