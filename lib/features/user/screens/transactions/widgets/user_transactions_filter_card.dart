import 'package:flutter/material.dart';

import '../../../../../core/theme/open_vts_colors.dart';
import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_spacing.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/widgets/open_vts_card.dart';
import '../../../../../shared/widgets/open_vts_date_time_range_selector.dart';
import '../../../../../shared/widgets/open_vts_search_field.dart';
import '../../../models/user_transactions_model.dart';
import '../../../models/user_transactions_state.dart';

class UserTransactionsFilterCard extends StatefulWidget {
  const UserTransactionsFilterCard({
    required this.searchQuery,
    required this.rangePreset,
    required this.customFrom,
    required this.customTo,
    required this.selectedStatus,
    required this.selectedPaymentMode,
    required this.selectedDirection,
    required this.hasActiveFilters,
    required this.onSearchChanged,
    required this.onRangePresetChanged,
    required this.onCustomRangeChanged,
    required this.onStatusChanged,
    required this.onPaymentModeChanged,
    required this.onDirectionChanged,
    required this.onClearFilters,
    super.key,
  });

  final String searchQuery;
  final UserTransactionsRangePreset rangePreset;
  final DateTime? customFrom;
  final DateTime? customTo;
  final UserTransactionStatus? selectedStatus;
  final UserPaymentMode? selectedPaymentMode;
  final UserTransactionDirection? selectedDirection;
  final bool hasActiveFilters;

  final ValueChanged<String> onSearchChanged;
  final ValueChanged<UserTransactionsRangePreset> onRangePresetChanged;
  final void Function(DateTime? from, DateTime? to) onCustomRangeChanged;
  final ValueChanged<UserTransactionStatus?> onStatusChanged;
  final ValueChanged<UserPaymentMode?> onPaymentModeChanged;
  final ValueChanged<UserTransactionDirection?> onDirectionChanged;
  final VoidCallback onClearFilters;

  @override
  State<UserTransactionsFilterCard> createState() =>
      _UserTransactionsFilterCardState();
}

class _UserTransactionsFilterCardState
    extends State<UserTransactionsFilterCard> {
  int _searchFieldVersion = 0;
  bool _showAdvancedFilters = false;

  @override
  void didUpdateWidget(covariant UserTransactionsFilterCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.searchQuery.trim().isNotEmpty &&
        widget.searchQuery.trim().isEmpty) {
      _searchFieldVersion += 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasAdvancedSelection =
        widget.selectedPaymentMode != null || widget.selectedDirection != null;
    final showAdvancedFilters = _showAdvancedFilters || hasAdvancedSelection;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headingColor = isDark ? Colors.white : OpenVtsColors.textPrimary;

    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            runSpacing: 4,
            children: [
              Text(
                context.mobileText('Filters'),
                style: OpenVtsTypography.label.copyWith(
                  fontWeight: FontWeight.w700,
                  color: headingColor,
                ),
              ),
              if (widget.hasActiveFilters)
                TextButton.icon(
                  onPressed: _handleClear,
                  style: TextButton.styleFrom(
                    foregroundColor:
                        Theme.of(context).colorScheme.onSurfaceVariant,
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: OpenVtsSpacing.xs,
                    ),
                    minimumSize: const Size(44, 44),
                  ),
                  icon: const Icon(Icons.filter_alt_off_outlined, size: 14),
                  label: Text(
                    context.mobileText('Clear'),
                    style: OpenVtsTypography.meta.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          OpenVtsSearchField(
            key: ValueKey<int>(_searchFieldVersion),
            hintText: context.mobileText(
              'Search reference, provider, user, vehicle',
            ),
            onChanged: widget.onSearchChanged,
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          _SectionLabel(text: context.mobileText('Date Range')),
          const SizedBox(height: OpenVtsSpacing.xs),
          Wrap(
            spacing: OpenVtsSpacing.xs,
            runSpacing: OpenVtsSpacing.xs,
            children: [
              _CompactChoiceChip(
                label: context.mobileText('This Month'),
                selected:
                    widget.rangePreset == UserTransactionsRangePreset.thisMonth,
                onTap: () => widget.onRangePresetChanged(
                  UserTransactionsRangePreset.thisMonth,
                ),
              ),
              _CompactChoiceChip(
                label: context.mobileText('Last 30 Days'),
                selected: widget.rangePreset ==
                    UserTransactionsRangePreset.last30Days,
                onTap: () => widget.onRangePresetChanged(
                  UserTransactionsRangePreset.last30Days,
                ),
              ),
              _CompactChoiceChip(
                label: context.mobileText('This Year'),
                selected:
                    widget.rangePreset == UserTransactionsRangePreset.thisYear,
                onTap: () => widget.onRangePresetChanged(
                  UserTransactionsRangePreset.thisYear,
                ),
              ),
              _CompactChoiceChip(
                label: context.mobileText('All Time'),
                selected:
                    widget.rangePreset == UserTransactionsRangePreset.allTime,
                onTap: () => widget.onRangePresetChanged(
                  UserTransactionsRangePreset.allTime,
                ),
              ),
              _CompactChoiceChip(
                label: context.mobileText('Custom'),
                selected:
                    widget.rangePreset == UserTransactionsRangePreset.custom,
                onTap: () => widget.onRangePresetChanged(
                  UserTransactionsRangePreset.custom,
                ),
              ),
            ],
          ),
          if (widget.rangePreset == UserTransactionsRangePreset.custom) ...[
            const SizedBox(height: OpenVtsSpacing.sm),
            OpenVtsDateTimeRangeField(
              label: context.mobileText('Custom Range'),
              value: OpenVtsDateTimeRange(
                start: widget.customFrom,
                end: widget.customTo,
              ),
              onChanged: (range) =>
                  widget.onCustomRangeChanged(range.start, range.end),
              title: context.mobileText('Choose Date Range'),
            ),
          ],
          const SizedBox(height: OpenVtsSpacing.sm),
          _SectionLabel(text: context.mobileText('Status')),
          const SizedBox(height: OpenVtsSpacing.xs),
          Wrap(
            spacing: OpenVtsSpacing.xs,
            runSpacing: OpenVtsSpacing.xs,
            children: [
              _CompactChoiceChip(
                label: context.mobileText('All'),
                selected: widget.selectedStatus == null,
                onTap: () => widget.onStatusChanged(null),
              ),
              _CompactChoiceChip(
                label: context.mobileText('Success'),
                selected:
                    widget.selectedStatus == UserTransactionStatus.success,
                onTap: () =>
                    widget.onStatusChanged(UserTransactionStatus.success),
              ),
              _CompactChoiceChip(
                label: context.mobileText('Pending'),
                selected:
                    widget.selectedStatus == UserTransactionStatus.pending,
                onTap: () =>
                    widget.onStatusChanged(UserTransactionStatus.pending),
              ),
              _CompactChoiceChip(
                label: context.mobileText('Failed'),
                selected: widget.selectedStatus == UserTransactionStatus.failed,
                onTap: () =>
                    widget.onStatusChanged(UserTransactionStatus.failed),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          TextButton.icon(
            onPressed: () {
              setState(() {
                _showAdvancedFilters = !showAdvancedFilters;
              });
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.onSurfaceVariant,
              minimumSize: const Size(44, 44),
              padding: const EdgeInsets.symmetric(
                horizontal: OpenVtsSpacing.xs,
              ),
            ),
            icon: Icon(
              showAdvancedFilters
                  ? Icons.expand_less_rounded
                  : Icons.tune_rounded,
              size: 16,
            ),
            label: Text(
              showAdvancedFilters
                  ? context.mobileText('Hide payment filters')
                  : context.mobileText('Show payment filters'),
              style: OpenVtsTypography.meta.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (showAdvancedFilters) ...[
            const SizedBox(height: OpenVtsSpacing.xs),
            _SectionLabel(text: context.mobileText('Payment Mode')),
            const SizedBox(height: OpenVtsSpacing.xs),
            Wrap(
              spacing: OpenVtsSpacing.xs,
              runSpacing: OpenVtsSpacing.xs,
              children: [
                _CompactChoiceChip(
                  label: context.mobileText('All'),
                  selected: widget.selectedPaymentMode == null,
                  onTap: () => widget.onPaymentModeChanged(null),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Cash'),
                  selected: widget.selectedPaymentMode == UserPaymentMode.cash,
                  onTap: () =>
                      widget.onPaymentModeChanged(UserPaymentMode.cash),
                ),
                _CompactChoiceChip(
                  label: 'UPI',
                  selected: widget.selectedPaymentMode == UserPaymentMode.upi,
                  onTap: () => widget.onPaymentModeChanged(UserPaymentMode.upi),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Bank Transfer'),
                  selected: widget.selectedPaymentMode ==
                      UserPaymentMode.bankTransfer,
                  onTap: () =>
                      widget.onPaymentModeChanged(UserPaymentMode.bankTransfer),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Card'),
                  selected: widget.selectedPaymentMode == UserPaymentMode.card,
                  onTap: () =>
                      widget.onPaymentModeChanged(UserPaymentMode.card),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Wallet'),
                  selected:
                      widget.selectedPaymentMode == UserPaymentMode.wallet,
                  onTap: () =>
                      widget.onPaymentModeChanged(UserPaymentMode.wallet),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Razorpay'),
                  selected:
                      widget.selectedPaymentMode == UserPaymentMode.razorpay,
                  onTap: () =>
                      widget.onPaymentModeChanged(UserPaymentMode.razorpay),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Stripe'),
                  selected:
                      widget.selectedPaymentMode == UserPaymentMode.stripe,
                  onTap: () =>
                      widget.onPaymentModeChanged(UserPaymentMode.stripe),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Other'),
                  selected: widget.selectedPaymentMode == UserPaymentMode.other,
                  onTap: () =>
                      widget.onPaymentModeChanged(UserPaymentMode.other),
                ),
              ],
            ),
            const SizedBox(height: OpenVtsSpacing.sm),
            _SectionLabel(text: context.mobileText('Payment Type')),
            const SizedBox(height: OpenVtsSpacing.xs),
            Wrap(
              spacing: OpenVtsSpacing.xs,
              runSpacing: OpenVtsSpacing.xs,
              children: [
                _CompactChoiceChip(
                  label: context.mobileText('All'),
                  selected: widget.selectedDirection == null,
                  onTap: () => widget.onDirectionChanged(null),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Credit'),
                  selected: widget.selectedDirection ==
                      UserTransactionDirection.credit,
                  onTap: () => widget.onDirectionChanged(
                    UserTransactionDirection.credit,
                  ),
                ),
                _CompactChoiceChip(
                  label: context.mobileText('Debit'),
                  selected: widget.selectedDirection ==
                      UserTransactionDirection.debit,
                  onTap: () =>
                      widget.onDirectionChanged(UserTransactionDirection.debit),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void _handleClear() {
    widget.onClearFilters();
    setState(() {
      _searchFieldVersion += 1;
      _showAdvancedFilters = false;
    });
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.grey[300] : OpenVtsColors.textSecondary;

    return Text(
      text,
      style: OpenVtsTypography.meta.copyWith(
        color: textColor,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _CompactChoiceChip extends StatelessWidget {
  const _CompactChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final backgroundColor = selected ? colors.primary : colors.surface;
    final textColor = selected ? colors.onPrimary : colors.onSurface;
    final borderColor = selected ? colors.primary : colors.outlineVariant;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 34),
          padding: const EdgeInsets.symmetric(
            horizontal: OpenVtsSpacing.sm,
            vertical: OpenVtsSpacing.xs,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
            border: Border.all(color: borderColor),
          ),
          child: Text(
            label,
            style: OpenVtsTypography.meta.copyWith(
              color: textColor,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
