import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/app_error.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/theme/open_vts_spacing.dart';
import '../../../../core/theme/open_vts_typography.dart';
import '../../../../core/utils/permission_helper.dart';
import '../../../../shared/helpers/mobile_text.dart';
import '../../../../shared/widgets/open_vts_empty_state.dart';
import '../../../../shared/widgets/open_vts_error_view.dart';
import '../../../../shared/widgets/open_vts_loader.dart';
import '../../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../../auth/controllers/auth_controller.dart';
import '../../../fleet_list/screens/fleet_list_action.dart';
import '../../controllers/user_providers.dart';
import '../../models/user_dashboard_model.dart';
import '../../models/user_dashboard_state.dart';
import 'widgets/user_dashboard_widget_card.dart';
import 'widgets/user_dashboard_widget_registry.dart';

const double _dashboardMaxWidth = 1080;

class UserDashboardScreen extends ConsumerStatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  ConsumerState<UserDashboardScreen> createState() =>
      _UserDashboardScreenState();
}

class _UserDashboardScreenState extends ConsumerState<UserDashboardScreen>
    with WidgetsBindingObserver {
  int _refreshTick = 0;
  bool _resumeRefreshPending = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _triggerResumeRefresh();
    }
  }

  void _triggerResumeRefresh() {
    final controller = ref.read(userDashboardControllerProvider.notifier);
    final current = ref.read(userDashboardControllerProvider);
    if (current.isRefreshing ||
        current.isLoadingDashboards ||
        current.isLoadingSelectedDashboard ||
        _resumeRefreshPending) {
      return;
    }
    _resumeRefreshPending = true;
    controller.refresh().whenComplete(() {
      if (!mounted) return;
      setState(() {
        _resumeRefreshPending = false;
        _refreshTick++;
      });
    });
  }

  Future<void> _refresh() async {
    final current = ref.read(userDashboardControllerProvider);
    if (current.isRefreshing ||
        current.isLoadingDashboards ||
        current.isLoadingSelectedDashboard) {
      return;
    }
    await ref.read(userDashboardControllerProvider.notifier).refresh();
    if (!mounted) return;
    setState(() => _refreshTick++);
  }

  Future<void> _selectDashboard(String id) async {
    await ref
        .read(userDashboardControllerProvider.notifier)
        .selectDashboard(id);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(userDashboardControllerProvider);
    final controller = ref.read(userDashboardControllerProvider.notifier);

    final user =
        ref.watch(authControllerProvider.select((state) => state.user));
    final mapAllowed =
        PermissionHelper.canAccessUserPath(user, RoutePaths.userMap);
    final selected = state.dashboards.firstOrNull?.name.trim() ?? '';
    final useName = state.dashboards.length == 1 &&
        selected.isNotEmpty &&
        !const {'main dashboard', 'dashboard', 'default'}
            .contains(selected.toLowerCase());
    final busy = state.isRefreshing ||
        state.isLoadingDashboards ||
        state.isLoadingSelectedDashboard;
    return OpenVtsPageScaffold(
      title: useName ? selected : context.mobileText('Dashboard'),
      headerMode: OpenVtsPageHeaderMode.closeable,
      actions: [
        IconButton(
            tooltip: context.mobileText('Refresh dashboard'),
            onPressed: busy ? null : _refresh,
            icon: const Icon(Icons.refresh_rounded, size: 21)),
        const FleetListAction(),
      ],
      padding: EdgeInsets.zero,
      body: RefreshIndicator(
        color: Theme.of(context).colorScheme.primary,
        onRefresh: _refresh,
        child: ListView(
          key: const PageStorageKey("user-dashboard"),
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(
            OpenVtsSpacing.sm,
            OpenVtsSpacing.sm,
            OpenVtsSpacing.sm,
            OpenVtsSpacing.lg,
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _dashboardMaxWidth),
                child: DashboardLinks(
                    openMap: mapAllowed
                        ? () => context.push(RoutePaths.userMap)
                        : null,
                    track: mapAllowed
                        ? (id) =>
                            context.push(RoutePaths.userVehicleTrackingPath(id))
                        : null,
                    child: _DashboardBody(
                      state: state,
                      refreshTick: _refreshTick,
                      onRefresh: _refresh,
                      onSelectDashboard: _selectDashboard,
                      onRetryInitial: controller.loadInitial,
                      onRetrySelected: controller.reloadSelectedDashboard,
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({
    required this.state,
    required this.refreshTick,
    required this.onRefresh,
    required this.onSelectDashboard,
    required this.onRetryInitial,
    required this.onRetrySelected,
  });

  final UserDashboardState state;
  final int refreshTick;
  final Future<void> Function() onRefresh;
  final Future<void> Function(String id) onSelectDashboard;
  final VoidCallback onRetryInitial;
  final VoidCallback onRetrySelected;

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingDashboards && !state.hasDashboards) {
      return SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.62,
        child: const OpenVtsLoader(),
      );
    }

    if (state.errorMessage != null && !state.hasDashboards) {
      return SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.62,
        child: OpenVtsErrorView(
          message: context.mobileText(state.errorMessage!),
          onRetry: onRetryInitial,
        ),
      );
    }

    if (!state.hasDashboards) {
      return SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.62,
        child: OpenVtsEmptyState(
          title: context.mobileText('No dashboard configured'),
          message: context.mobileText(
            'Create a dashboard from the web application to view it here.',
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.isRefreshing)
          const Padding(
            padding: EdgeInsets.only(bottom: OpenVtsSpacing.sm),
            child: LinearProgressIndicator(minHeight: 2),
          ),
        if (state.errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(bottom: OpenVtsSpacing.sm),
            child: _DashboardInlineError(
              message: context.mobileText(state.errorMessage!),
              onRetry: onRefresh,
            ),
          ),
        if (state.dashboards.length > 1) ...[
          _DashboardSelectorButton(
              dashboards: state.dashboards,
              selectedDashboardId: state.selectedDashboardId,
              onSelectDashboard:
                  state.isLoadingSelectedDashboard || state.isRefreshing
                      ? null
                      : onSelectDashboard),
          const SizedBox(height: OpenVtsSpacing.sm),
        ],
        if (state.isLoadingSelectedDashboard && !state.hasSelectedDashboard)
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.46,
            child: const OpenVtsLoader(),
          )
        else if (state.selectedDashboardError != null)
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.46,
            child: OpenVtsErrorView(
              message: context.mobileText(state.selectedDashboardError!),
              onRetry: onRetrySelected,
            ),
          )
        else if (!state.hasOrderedWidgets)
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.46,
            child: OpenVtsEmptyState(
              title: context.mobileText('No widgets configured'),
              message: context.mobileText(
                'This saved dashboard has no widgets yet.',
              ),
            ),
          )
        else
          _DashboardWidgetList(
            key: ValueKey(state.selectedDashboardId),
            widgets: state.orderedWidgets,
            refreshTick: refreshTick,
          ),
      ],
    );
  }
}

class _DashboardSelectorButton extends StatelessWidget {
  const _DashboardSelectorButton(
      {required this.dashboards,
      required this.selectedDashboardId,
      required this.onSelectDashboard});
  final List<UserDashboardListItem> dashboards;
  final String? selectedDashboardId;
  final Future<void> Function(String)? onSelectDashboard;

  @override
  Widget build(BuildContext context) {
    final current =
        dashboards.where((d) => d.id == selectedDashboardId).firstOrNull;
    final colors = Theme.of(context).colorScheme;
    return TextButton(
        onPressed: onSelectDashboard == null ? null : () => _open(context),
        style: TextButton.styleFrom(
            backgroundColor: colors.surface,
            foregroundColor: colors.onSurface,
            minimumSize: const Size.fromHeight(48),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10)),
        child: Row(spacing: 12, children: [
          const Icon(Icons.dashboard_outlined, size: 19),
          Expanded(
              child: Text(
                  current?.name ?? context.mobileText('Select dashboard'),
                  style: OpenVtsTypography.body
                      .copyWith(fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis)),
          const Icon(Icons.expand_more_rounded, size: 20)
        ]));
  }

  Future<void> _open(BuildContext context) async {
    final id = await showModalBottomSheet<String>(
        context: context,
        showDragHandle: true,
        useSafeArea: true,
        builder: (context) => SafeArea(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
              Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(context.mobileText('Select dashboard'),
                      style: OpenVtsTypography.titleSmall)),
              Flexible(
                  child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: dashboards.length,
                      itemBuilder: (context, i) {
                        final item = dashboards[i];
                        return ListTile(
                            title: Text(item.name),
                            selected: item.id == selectedDashboardId,
                            trailing: item.id == selectedDashboardId
                                ? const Icon(Icons.check_rounded)
                                : null,
                            onTap: () => Navigator.pop(context, item.id));
                      })),
            ])));
    if (context.mounted && id != null && id != selectedDashboardId) {
      await onSelectDashboard?.call(id);
    }
  }
}

class _DashboardWidgetList extends StatelessWidget {
  const _DashboardWidgetList({
    super.key,
    required this.widgets,
    required this.refreshTick,
  });

  final List<UserDashboardWidgetConfig> widgets;
  final int refreshTick;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, box) {
      const gap = OpenVtsSpacing.sm;
      final two = box.maxWidth >= 696 &&
          MediaQuery.textScalerOf(context).scale(14) <= 18;
      final width = two ? (box.maxWidth - gap) / 2 : box.maxWidth;
      // Keep widget identity, filters and the saved reading order across rotation.
      return Wrap(spacing: gap, runSpacing: gap, children: [
        for (final entry in widgets.indexed)
          SizedBox(
              key: ValueKey(entry.$2.id),
              width:
                  two && widgets.length.isOdd && entry.$1 == widgets.length - 1
                      ? box.maxWidth
                      : width,
              child: RepaintBoundary(
                  child: buildUserDashboardWidget(
                      config: entry.$2, refreshTick: refreshTick))),
      ]);
    });
  }
}

class _DashboardInlineError extends StatelessWidget {
  const _DashboardInlineError({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return UserDashboardWidgetError(
      error: AppError(message: message),
      onRetry: () => onRetry(),
    );
  }
}
