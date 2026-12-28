import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/open_vts_colors.dart';
import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_spacing.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/widgets/open_vts_bottom_sheet.dart';
import '../../../../../shared/widgets/open_vts_button.dart';
import '../../../../../shared/widgets/open_vts_card.dart';
import '../../../../../shared/widgets/open_vts_date_time_range_selector.dart';
import '../../../controllers/admin_providers.dart';
import '../../../models/admin_user_details_model.dart';

const DateTimeFormatter _dateFormatter = DateTimeFormatter();
const List<_ActionGroup> _actionGroups = <_ActionGroup>[
  _ActionGroup('All', ''),
  _ActionGroup('Security', 'AUTH'),
  _ActionGroup('Settings', 'SETTINGS'),
  _ActionGroup('Billing', 'PAYMENT'),
  _ActionGroup('Vehicles', 'VEHICLE'),
  _ActionGroup('Drivers', 'DRIVER'),
];

class AdminUserLogsTab extends ConsumerStatefulWidget {
  const AdminUserLogsTab({super.key, required this.userId});

  final String userId;

  @override
  ConsumerState<AdminUserLogsTab> createState() => _AdminUserLogsTabState();
}

class _AdminUserLogsTabState extends ConsumerState<AdminUserLogsTab> {
  late final TextEditingController _searchController;
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    final state = ref.read(adminUserDetailsControllerProvider(widget.userId));
    _searchController = TextEditingController(text: state.logSearch);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = adminUserDetailsControllerProvider(widget.userId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final hasDateRange = state.logFrom != null || state.logTo != null;
    final hasFilters = state.logSearch.trim().isNotEmpty ||
        state.logActionPrefix.trim().isNotEmpty ||
        hasDateRange;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SearchField(
          controller: _searchController,
          onChanged: _onSearchChanged,
        ),
        const SizedBox(height: OpenVtsSpacing.sm),
        _ActionGroupChips(
          selected: state.logActionPrefix,
          onChanged: _onActionGroupChanged,
        ),
        const SizedBox(height: OpenVtsSpacing.sm),
        OpenVtsDateTimeRangeField(
          label: context.mobileText('Date range'),
          title: context.mobileText('Activity date range'),
          hintText: context.mobileText('Select date range'),
          dateTimeEnabled: true,
          value: OpenVtsDateTimeRange(start: state.logFrom, end: state.logTo),
          onChanged: _onDateRangeChanged,
        ),
        if (hasFilters) ...[
          const SizedBox(height: OpenVtsSpacing.xs),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: _resetFilters,
              icon: const Icon(Icons.refresh_rounded, size: 14),
              label: Text(context.mobileText('Reset filters')),
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.onSurfaceVariant,
                minimumSize: const Size(0, 30),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ),
        ],
        const SizedBox(height: OpenVtsSpacing.sm),
        if (state.isLoadingLogs && state.logs.isEmpty)
          _SectionLoader(title: context.mobileText('Logs'))
        else if (state.sectionErrorMessage != null && state.logs.isEmpty)
          _SectionErrorCard(
            message: state.sectionErrorMessage!,
            onRetry: controller.loadLogs,
          )
        else if (state.logs.isEmpty)
          _EmptyCard(label: context.mobileText('No logs found'))
        else ...[
          if (state.sectionErrorMessage != null) ...[
            _InlineError(message: state.sectionErrorMessage!),
            const SizedBox(height: OpenVtsSpacing.sm),
          ],
          for (final log in state.logs) ...[
            _LogCard(log: log, onTap: () => _showLogDetails(log)),
            if (log != state.logs.last)
              const SizedBox(height: OpenVtsSpacing.sm),
          ],
          if (state.logsHasMore) ...[
            const SizedBox(height: OpenVtsSpacing.sm),
            OpenVtsButton(
              label: context.mobileText('Load More'),
              height: 38,
              variant: OpenVtsButtonVariant.secondary,
              isLoading: state.isLoadingMoreLogs,
              onPressed: state.isLoadingMoreLogs
                  ? null
                  : () => controller.loadMoreLogs(),
            ),
          ],
        ],
      ],
    );
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    final controller = ref.read(
      adminUserDetailsControllerProvider(widget.userId).notifier,
    );
    // The backend has one contains-search parameter. Keep the visible chip in
    // sync when switching between manual search and a category keyword.
    controller.setLogFilters(q: value, actionPrefix: '');
    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      if (mounted) controller.loadLogs();
    });
  }

  void _onActionGroupChanged(String prefix) {
    _searchDebounce?.cancel();
    _searchController.clear();
    final controller = ref.read(
      adminUserDetailsControllerProvider(widget.userId).notifier,
    );
    controller.setLogFilters(q: '', actionPrefix: prefix);
    controller.loadLogs();
  }

  void _onDateRangeChanged(OpenVtsDateTimeRange range) {
    final controller = ref.read(
      adminUserDetailsControllerProvider(widget.userId).notifier,
    );
    controller.setLogFilters(
      from: range.start,
      to: range.end,
      clearFrom: range.start == null,
      clearTo: range.end == null,
    );
    controller.loadLogs();
  }

  void _resetFilters() {
    _searchDebounce?.cancel();
    _searchController.clear();
    final controller = ref.read(
      adminUserDetailsControllerProvider(widget.userId).notifier,
    );
    controller.setLogFilters(
      q: '',
      actionPrefix: '',
      clearFrom: true,
      clearTo: true,
    );
    controller.loadLogs();
  }

  Future<void> _showLogDetails(AdminUserActivityLog log) {
    return OpenVtsBottomSheet.show<void>(
      context: context,
      title: context.mobileText('Activity Detail'),
      initialChildSize: 0.74,
      minChildSize: 0.46,
      maxChildSize: 0.94,
      child: _LogDetailSheet(log: log),
    );
  }
}

class _ActionGroup {
  const _ActionGroup(this.label, this.prefix);

  final String label;
  final String prefix;
  String localizedLabel(BuildContext context) => switch (label) {
        'Security' => context.mobileText('Security'),
        'Settings' => context.mobileText('Settings'),
        'Billing' => context.mobileText('Billing'),
        'Vehicles' => context.mobileText('Vehicles'),
        'Drivers' => context.mobileText('Drivers'),
        _ => context.mobileText('All'),
      };
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      cursorColor: Theme.of(context).colorScheme.primary,
      style: OpenVtsTypography.body.copyWith(
        fontSize: 13,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        hintText: context.mobileText('Search logs'),
        hintStyle: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        prefixIcon: Icon(
          Icons.search_rounded,
          size: 18,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: context.mobileText('Clear search'),
                onPressed: () {
                  controller.clear();
                  onChanged('');
                },
                icon: Icon(
                  Icons.close_rounded,
                  size: 17,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
      ),
    );
  }
}

class _ActionGroupChips extends StatelessWidget {
  const _ActionGroupChips({required this.selected, required this.onChanged});

  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
        spacing: OpenVtsSpacing.xs,
        runSpacing: OpenVtsSpacing.xs,
        children: _actionGroups.map((group) {
          final isSelected = group.prefix == selected;
          return Semantics(
              selected: isSelected,
              button: true,
              child: Material(
                  color:
                      isSelected ? scheme.primary : scheme.surfaceContainerHigh,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
                      side: BorderSide(
                          color: isSelected
                              ? scheme.primary
                              : scheme.outlineVariant)),
                  child: InkWell(
                      borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
                      onTap: () => onChanged(group.prefix),
                      child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 48),
                          child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 12),
                              child: Text(group.localizedLabel(context),
                                  style: OpenVtsTypography.meta.copyWith(
                                      color: isSelected
                                          ? scheme.onPrimary
                                          : scheme.onSurface,
                                      fontWeight: FontWeight.w700)))))));
        }).toList(growable: false));
  }
}

class _LogCard extends ConsumerWidget {
  const _LogCard({required this.log, required this.onTap});

  final AdminUserActivityLog log;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final formatter = ref.watch(appDateFormatterProvider);
    final entity = _entityLabel(log.entity, log.entityId);
    final platform = _platformLine(log);
    return OpenVtsCard(
      onTap: onTap,
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: Icon(
              _iconForAction(log.action),
              size: 16,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: OpenVtsSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        _humanizeAction(log.action),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: OpenVtsTypography.label.copyWith(
                          color: colorScheme.onSurface,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: OpenVtsSpacing.xs),
                    Text(
                      _relativeTime(log.createdAt, formatter: formatter),
                      style: OpenVtsTypography.meta.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                if (entity.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    entity,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: OpenVtsTypography.meta.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if (platform.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    platform,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: OpenVtsTypography.meta.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LogDetailSheet extends StatelessWidget {
  const _LogDetailSheet({required this.log});

  final AdminUserActivityLog log;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final userLabel = _userLabel(log.user);
    final metaJson = log.meta.isEmpty
        ? '-'
        : const JsonEncoder.withIndent('  ').convert(log.meta);
    return ListView(
      controller: PrimaryScrollController.maybeOf(context),
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      children: [
        OpenVtsCard(
          padding: const EdgeInsets.all(OpenVtsSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: Icon(
                  _iconForAction(log.action),
                  size: 18,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _humanizeAction(log.action),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: OpenVtsTypography.label.copyWith(
                        color: colorScheme.onSurface,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _dateTimeText(log.createdAt),
                      style: OpenVtsTypography.meta.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: OpenVtsSpacing.sm),
        _DetailsCard(
          title: context.mobileText('Details'),
          rows: [
            _DetailRowData('Action', _displayValue(log.action)),
            _DetailRowData('Created At', _dateTimeText(log.createdAt)),
            _DetailRowData('Entity', _displayValue(log.entity)),
            _DetailRowData('Entity ID', _displayValue(log.entityId)),
            _DetailRowData('IP', _displayValue(log.ip)),
            _DetailRowData('Browser', _displayValue(log.browser)),
            _DetailRowData('Platform', _displayValue(log.platform)),
            _DetailRowData('User', userLabel),
          ],
        ),
        const SizedBox(height: OpenVtsSpacing.sm),
        OpenVtsCard(
          padding: const EdgeInsets.all(OpenVtsSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.mobileText('Meta'),
                style: OpenVtsTypography.label.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: OpenVtsSpacing.sm),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(OpenVtsSpacing.sm),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: SelectableText(
                  metaJson,
                  style: OpenVtsTypography.meta.copyWith(
                    color: colorScheme.onSurface,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.title, required this.rows});

  final String title;
  final List<_DetailRowData> rows;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: OpenVtsTypography.label.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          for (final row in rows) _DetailRow(row: row),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.row});

  final _DetailRowData row;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: OpenVtsSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 94,
            child: Text(
              row.label,
              style: OpenVtsTypography.meta.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              row.value,
              style: OpenVtsTypography.meta.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRowData {
  const _DetailRowData(this.label, this.value);

  final String label;
  final String value;
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      decoration: BoxDecoration(
        color: OpenVtsColors.error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
        border: Border.all(color: OpenVtsColors.error.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 16,
            color: OpenVtsColors.error,
          ),
          const SizedBox(width: OpenVtsSpacing.xs),
          Expanded(
            child: Text(
              message,
              style: OpenVtsTypography.meta.copyWith(
                color: OpenVtsColors.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLoader extends StatelessWidget {
  const _SectionLoader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Row(
        children: [
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: OpenVtsSpacing.sm),
          Text(
            context.mobileText("Loading {value1}", {
              'value1': (title).toString(),
            }),
            style: OpenVtsTypography.label.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionErrorCard extends StatelessWidget {
  const _SectionErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.error_outline_rounded,
                size: 17,
                color: OpenVtsColors.error,
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              Expanded(
                child: Text(
                  context.mobileText('Unable to load logs'),
                  style: OpenVtsTypography.label.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          Text(
            message,
            style: OpenVtsTypography.meta.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          OpenVtsButton(
            label: context.mobileText('Retry'),
            height: 34,
            variant: OpenVtsButtonVariant.secondary,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Text(
        label,
        style: OpenVtsTypography.meta.copyWith(
          color: colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

String _humanizeAction(String action) {
  final parts = action
      .trim()
      .split(RegExp(r'[._:/]'))
      .map((part) => part.trim())
      .where((part) => part.isNotEmpty)
      .toList(growable: true);
  if (parts.isEmpty) {
    return 'Activity';
  }
  if (parts.length > 2 && parts.first.toUpperCase() == 'USER') {
    parts.removeAt(0);
  }
  return parts.map(_titleCase).join(' · ');
}

String _titleCase(String value) {
  final normalized = value.trim().replaceAll('_', ' ').replaceAll('-', ' ');
  if (normalized.isEmpty) {
    return normalized;
  }
  return normalized
      .split(RegExp(r'\s+'))
      .map(
        (word) => word.isEmpty
            ? word
            : '${word.substring(0, 1).toUpperCase()}${word.substring(1).toLowerCase()}',
      )
      .join(' ');
}

IconData _iconForAction(String action) {
  final upper = action.toUpperCase();
  if (upper.contains('AUTH') || upper.contains('LOGIN')) {
    return Icons.login_rounded;
  }
  if (upper.contains('PAYMENT') || upper.contains('BILLING')) {
    return Icons.payments_outlined;
  }
  if (upper.contains('VEHICLE')) {
    return Icons.directions_car_filled_outlined;
  }
  if (upper.contains('DRIVER')) {
    return Icons.badge_outlined;
  }
  if (upper.contains('SETTING') || upper.contains('CONFIG')) {
    return Icons.settings_outlined;
  }
  if (upper.contains('DELETE') || upper.contains('REMOVE')) {
    return Icons.delete_outline_rounded;
  }
  if (upper.contains('CREATE') || upper.contains('ADD')) {
    return Icons.add_circle_outline_rounded;
  }
  if (upper.contains('UPDATE') || upper.contains('EDIT')) {
    return Icons.edit_outlined;
  }
  return Icons.history_rounded;
}

String _entityLabel(String entity, String entityId) {
  final normalizedEntity = entity.trim();
  final normalizedId = entityId.trim();
  if (normalizedEntity.isEmpty && normalizedId.isEmpty) {
    return '';
  }
  if (normalizedEntity.isEmpty) {
    return normalizedId;
  }
  if (normalizedId.isEmpty) {
    return _titleCase(normalizedEntity);
  }
  return '${_titleCase(normalizedEntity)} - $normalizedId';
}

String _platformLine(AdminUserActivityLog log) {
  return _joinParts([log.platform, _shortText(log.browser, 46), log.ip]);
}

String _shortText(String value, int maxLength) {
  final normalized = value.trim();
  if (normalized.length <= maxLength) {
    return normalized;
  }
  return '${normalized.substring(0, maxLength - 3)}...';
}

String _relativeTime(DateTime? value, {AppDateFormatter? formatter}) {
  if (value == null) {
    return '-';
  }
  final now = DateTime.now();
  final diff = now.difference(value.toLocal());
  if (diff.inSeconds >= 0 && diff.inSeconds < 60) {
    return 'just now';
  }
  if (diff.inMinutes >= 0 && diff.inMinutes < 60) {
    return '${diff.inMinutes}m ago';
  }
  if (diff.inHours >= 0 && diff.inHours < 24) {
    return '${diff.inHours}h ago';
  }
  if (diff.inDays >= 0 && diff.inDays < 7) {
    return '${diff.inDays}d ago';
  }

  if (formatter != null) {
    return formatter.formatDate(value.toLocal());
  }
  return const DateTimeFormatter().formatDate(value);
}

String _dateTimeText(DateTime? value) {
  if (value == null) {
    return '-';
  }
  return _dateFormatter.formatDateTime(value.toLocal());
}

String _userLabel(AdminUserReference? user) {
  if (user == null) {
    return '-';
  }
  final label = _joinParts([user.name, user.username, user.email]);
  if (label.isNotEmpty) {
    return label;
  }
  return _displayValue(user.id);
}

String _displayValue(String value) {
  final normalized = value.trim();
  if (normalized.isEmpty || normalized == '-') {
    return '-';
  }
  return normalized;
}

String _joinParts(List<String> parts) {
  final normalized = parts
      .map((part) => part.trim())
      .where((part) => part.isNotEmpty && part != '-')
      .toList(growable: false);
  return normalized.join(' - ');
}
