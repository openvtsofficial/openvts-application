import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/route_paths.dart';
import '../../../core/theme/open_vts_colors.dart';
import '../../../core/theme/open_vts_radius.dart';
import '../../../core/theme/open_vts_spacing.dart';
import '../../../core/theme/open_vts_typography.dart';
import '../../../core/utils/date_time_formatter.dart';
import '../../../core/utils/permission_helper.dart';
import '../../../core/utils/unit_formatter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/helpers/mobile_text.dart';
import '../../../shared/widgets/open_vts_empty_state.dart';
import '../../../shared/widgets/open_vts_error_view.dart';
import '../../../shared/widgets/open_vts_loader.dart';
import '../../auth/controllers/auth_controller.dart';
import '../models/app_notification.dart';
import '../models/notification_center_state.dart';

class NotificationCenterView extends StatelessWidget {
  const NotificationCenterView({
    required this.state,
    required this.onRefresh,
    required this.onRetry,
    required this.onLoadMore,
    required this.onUnreadOnlyChanged,
    required this.onMarkAllAsRead,
    required this.onMarkAsRead,
    super.key,
  });

  final NotificationCenterState state;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onRetry;
  final Future<void> Function() onLoadMore;
  final ValueChanged<bool> onUnreadOnlyChanged;
  final Future<void> Function() onMarkAllAsRead;
  final Future<void> Function(int id) onMarkAsRead;

  static const _formatter = DateTimeFormatter();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (state.isInitialLoading && !state.hasItems) {
      return const OpenVtsLoader();
    }

    if (state.errorMessage != null && !state.hasItems) {
      return OpenVtsErrorView(
        message: state.errorMessage!,
        onRetry: () {
          onRetry();
        },
      );
    }

    final children = <Widget>[
      Padding(
        padding: const EdgeInsets.only(bottom: OpenVtsSpacing.sm),
        child: _InboxSummaryCard(
          unreadCount: state.unreadCount,
          unreadOnly: state.unreadOnly,
          isMarkingAllRead: state.isMarkingAllRead,
          onUnreadOnlyChanged: onUnreadOnlyChanged,
          onMarkAllAsRead: onMarkAllAsRead,
        ),
      ),
      if (state.errorMessage != null)
        Padding(
          padding: const EdgeInsets.only(bottom: OpenVtsSpacing.sm),
          child: Text(
            state.errorMessage!,
            style: OpenVtsTypography.meta.copyWith(
              color: isDark ? OpenVtsColors.white : theme.colorScheme.error,
            ),
          ),
        ),
      if (!state.hasItems)
        Padding(
          padding: const EdgeInsets.only(top: OpenVtsSpacing.xl),
          child: OpenVtsEmptyState(
            title: state.unreadOnly
                ? context.mobileText('No unread notifications')
                : context.mobileText('No notifications yet'),
            message: state.unreadOnly
                ? context.mobileText(
                    'Everything is marked as read. New alerts will appear here as they arrive.',
                  )
                : context.mobileText(
                    'Vehicle alerts, system events, and operational updates will appear here.',
                  ),
          ),
        ),
    ];
    final footer = <Widget>[
      if (state.hasMore && !state.isLoadingMore)
        TextButton(
          onPressed: state.isRefreshing ? null : onLoadMore,
          child: Text(context.mobileText('Load more')),
        ),
      if (state.isLoadingMore)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: OpenVtsSpacing.md),
          child: OpenVtsLoader(),
        ),
      const SizedBox(height: OpenVtsSpacing.lg),
    ];

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 240 &&
            state.hasMore &&
            !state.isLoadingMore &&
            !state.isInitialLoading) {
          onLoadMore();
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: onRefresh,
        child: Container(
          color: isDark ? Colors.black : theme.colorScheme.surface,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: children.length + state.items.length + footer.length,
            itemBuilder: (context, index) {
              if (index < children.length) return children[index];
              final itemIndex = index - children.length;
              if (itemIndex >= state.items.length) {
                return footer[itemIndex - state.items.length];
              }
              final item = state.items[itemIndex];
              return Padding(
                padding: const EdgeInsets.only(bottom: OpenVtsSpacing.sm),
                child: InkWell(
                    key: ValueKey('notification-${item.id}'),
                    borderRadius: BorderRadius.circular(OpenVtsRadius.lg),
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        useSafeArea: true,
                        isScrollControlled: true,
                        showDragHandle: true,
                        builder: (_) => _NotificationDetail(item),
                      );
                      if (!item.isRead && item.id > 0) onMarkAsRead(item.id);
                    },
                    child: _NotificationListItem(
                      notification: item,
                      formatter: _formatter,
                      onMarkAsRead:
                          item.isRead ? null : () => onMarkAsRead(item.id),
                    )),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NotificationDetail extends ConsumerWidget {
  const _NotificationDetail(this.item);
  final AppNotification item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final dates = ref.watch(appDateFormatterProvider);
    final units = ref.watch(unitFormatterProvider);
    final user = ref.watch(authControllerProvider.select((s) => s.user));
    final id = item.vehicleId;
    final route =
        id != null && id > 0 ? RoutePaths.userVehicleTrackingPath('$id') : null;
    final meta = item.metadata;
    final vehicle =
        {item.contextLabel, item.plateNumber}.whereType<String>().join(' · ');
    final labels = [
      if (vehicle.isNotEmpty) vehicle,
      if (item.vehicleImei != null) 'IMEI · ${item.vehicleImei}',
      if (item.createdAt != null)
        dates.formatDateTimeWithSeconds(item.createdAt),
      {item.category, item.severity}.whereType<String>().join(' · '),
    ];
    final extras = <String>[
      for (final key in ['address', 'location', 'geofenceName', 'routeName'])
        if (meta[key] case final String value when value.trim().isNotEmpty)
          value,
      if (meta['latitude'] is num && meta['longitude'] is num)
        "${meta['latitude']}, ${meta['longitude']}",
      if (meta['speedKph'] case final num speed)
        '${l.fleetSpeed} · ${units.speed(speed.toDouble())}',
      if (meta['durationMinutes'] case final num minutes)
        '$minutes ${l.routeBuilderMinutes}',
    ];
    final text = Theme.of(context).textTheme;
    return SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(
                  child: Text(l.fleetEventDetails, style: text.labelLarge)),
              const CloseButton(),
            ]),
            Text(item.title, style: text.titleLarge),
            const SizedBox(height: 10),
            for (final label in labels)
              if (label.isNotEmpty)
                Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(label, style: text.bodyMedium)),
            const Divider(height: 28),
            SelectableText(item.message, style: text.bodyLarge),
            for (final value in extras)
              Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: SelectableText(value)),
            if (route != null &&
                PermissionHelper.canAccessUserPath(user, route)) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                  onPressed: () {
                    final router = GoRouter.of(context);
                    Navigator.pop(context);
                    router.push(route);
                  },
                  icon: const Icon(Icons.map_outlined),
                  label: Text(l.map)),
            ],
          ]),
        ));
  }
}

class _InboxSummaryCard extends StatelessWidget {
  const _InboxSummaryCard({
    required this.unreadCount,
    required this.unreadOnly,
    required this.isMarkingAllRead,
    required this.onUnreadOnlyChanged,
    required this.onMarkAllAsRead,
  });

  final int unreadCount;
  final bool unreadOnly;
  final bool isMarkingAllRead;
  final ValueChanged<bool> onUnreadOnlyChanged;
  final Future<void> Function() onMarkAllAsRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final headingColor =
        isDark ? OpenVtsColors.white : theme.colorScheme.onSurface;
    final secondaryColor = isDark
        ? OpenVtsColors.white.withValues(alpha: 0.7)
        : theme.colorScheme.onSurface.withValues(alpha: 0.62);
    final borderColor = isDark
        ? OpenVtsColors.white
        : theme.colorScheme.onSurface.withValues(alpha: 0.10);
    final accentColor = theme.colorScheme.primary;
    final unreadLabel = unreadCount == 1
        ? '1 unread notification needs attention.'
        : '$unreadCount unread notifications need attention.';

    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.black : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.lg),
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.mobileText('Inbox'),
                      style: OpenVtsTypography.titleSmall.copyWith(
                        color: headingColor,
                      ),
                    ),
                    const SizedBox(height: OpenVtsSpacing.xxs),
                    Text(
                      unreadLabel,
                      style: OpenVtsTypography.meta.copyWith(
                        color: secondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox.shrink(),
              Flexible(
                  child: _NotificationStatusPill(
                label: unreadCount == 0
                    ? context.mobileText('All read')
                    : '$unreadCount unread',
                textColor: unreadCount == 0 ? secondaryColor : accentColor,
                borderColor: unreadCount == 0
                    ? borderColor
                    : accentColor.withValues(alpha: 0.20),
                backgroundColor: unreadCount == 0
                    ? Colors.transparent
                    : accentColor.withValues(alpha: 0.08),
              )),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Wrap(
            spacing: OpenVtsSpacing.xs,
            runSpacing: OpenVtsSpacing.xs,
            children: [
              _NotificationFilterPill(
                label: context.mobileText('All'),
                selected: !unreadOnly,
                onTap: () => onUnreadOnlyChanged(false),
              ),
              _NotificationFilterPill(
                label: context.mobileText('Unread'),
                selected: unreadOnly,
                onTap: () => onUnreadOnlyChanged(true),
              ),
              _NotificationFilterPill(
                label: isMarkingAllRead
                    ? context.mobileText('Marking…')
                    : context.mobileText('Mark all read'),
                busy: isMarkingAllRead,
                onTap: isMarkingAllRead || unreadCount == 0
                    ? null
                    : () {
                        onMarkAllAsRead();
                      },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NotificationFilterPill extends StatelessWidget {
  const _NotificationFilterPill({
    required this.label,
    this.selected = false,
    this.busy = false,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor =
        selected ? theme.colorScheme.primary : Colors.transparent;
    final textColor = selected
        ? theme.colorScheme.onPrimary
        : onTap == null
            ? theme.colorScheme.onSurface.withValues(alpha: .45)
            : theme.colorScheme.onSurface;
    final borderColor =
        selected ? theme.colorScheme.primary : theme.colorScheme.outlineVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(
            horizontal: OpenVtsSpacing.sm,
            vertical: OpenVtsSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (busy) ...[
                SizedBox.square(
                    dimension: 14,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: textColor)),
                const SizedBox(width: 8),
              ],
              Flexible(
                  child: Text(
                label,
                style: OpenVtsTypography.meta.copyWith(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: textColor,
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationListItem extends StatelessWidget {
  const _NotificationListItem({
    required this.notification,
    required this.formatter,
    this.onMarkAsRead,
  });

  final AppNotification notification;
  final DateTimeFormatter formatter;
  final VoidCallback? onMarkAsRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final headingColor =
        isDark ? OpenVtsColors.white : theme.colorScheme.onSurface;
    final secondaryColor = isDark
        ? OpenVtsColors.white.withValues(alpha: 0.7)
        : theme.colorScheme.onSurface.withValues(alpha: 0.62);
    final borderColor = isDark
        ? OpenVtsColors.white
        : theme.colorScheme.onSurface.withValues(alpha: 0.10);
    final accentColor = theme.colorScheme.primary;
    final metaParts = <String>[
      if (notification.contextLabel != null &&
          notification.contextLabel!.isNotEmpty)
        notification.contextLabel!,
      if (notification.createdAt != null)
        formatter.formatDateTime(notification.createdAt!.toLocal()),
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.black : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.lg),
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.black
                      : theme.colorScheme.onSurface.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
                  border: Border.all(
                    color: isDark
                        ? OpenVtsColors.white
                        : (isDark ? OpenVtsColors.white : OpenVtsColors.border),
                  ),
                ),
                child: Icon(
                  _notificationIcon(notification),
                  size: 16,
                  color: isDark
                      ? OpenVtsColors.white
                      : theme.colorScheme.onSurface.withValues(alpha: 0.82),
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (!notification.isRead)
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(
                              right: OpenVtsSpacing.xs,
                            ),
                            decoration: BoxDecoration(
                              color: accentColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        Expanded(
                          child: Text(
                            notification.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: OpenVtsTypography.label.copyWith(
                              fontWeight: notification.isRead
                                  ? FontWeight.w500
                                  : FontWeight.w700,
                              color: headingColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: OpenVtsSpacing.xxs),
                    Text(
                      notification.message,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: OpenVtsTypography.body.copyWith(
                        color: secondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              const Icon(Icons.chevron_right_rounded, size: 18),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          Wrap(
            spacing: OpenVtsSpacing.xs,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              onMarkAsRead != null
                  ? _NotificationFilterPill(
                      label: context.mobileText('Mark read'),
                      onTap: onMarkAsRead!,
                    )
                  : _NotificationStatusPill(
                      label: context.mobileText('Read'),
                      textColor: secondaryColor,
                      borderColor: borderColor,
                      backgroundColor: Colors.transparent,
                    ),
              if (notification.category != null &&
                  notification.category!.isNotEmpty)
                _NotificationStatusPill(
                  label: notification.category!,
                  textColor: secondaryColor,
                  borderColor: borderColor,
                  backgroundColor: isDark
                      ? Colors.black
                      : theme.colorScheme.onSurface.withValues(alpha: 0.03),
                ),
              if (metaParts.isNotEmpty)
                Text(
                  metaParts.join(' • '),
                  style: OpenVtsTypography.meta.copyWith(
                    color: secondaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NotificationStatusPill extends StatelessWidget {
  const _NotificationStatusPill({
    required this.label,
    required this.textColor,
    required this.borderColor,
    required this.backgroundColor,
  });

  final String label;
  final Color textColor;
  final Color borderColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: OpenVtsSpacing.sm,
        vertical: OpenVtsSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: OpenVtsTypography.meta.copyWith(
          color: textColor,
          fontWeight: FontWeight.w600,
          height: 1,
        ),
      ),
    );
  }
}

IconData _notificationIcon(AppNotification notification) {
  final key = [
    notification.severity,
    notification.category,
  ].whereType<String>().join(' ').toLowerCase();

  if (key.contains('security') || key.contains('login')) {
    return Icons.shield_outlined;
  }

  if (key.contains('vehicle') ||
      key.contains('speed') ||
      key.contains('idle')) {
    return Icons.directions_car_outlined;
  }

  if (key.contains('maintenance')) {
    return Icons.build_outlined;
  }

  if (key.contains('connect') ||
      key.contains('telemetry') ||
      key.contains('network')) {
    return Icons.wifi_tethering_off_rounded;
  }

  return Icons.notifications_none_rounded;
}
