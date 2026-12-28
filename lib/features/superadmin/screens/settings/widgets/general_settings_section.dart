import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/open_vts_colors.dart';
import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_spacing.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/date_time_formatter.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/helpers/toast_helper.dart';
import '../../../../../shared/widgets/open_vts_button.dart';
import '../../../../../shared/widgets/open_vts_card.dart';
import '../../../../../shared/widgets/open_vts_loader.dart';
import '../../../../../shared/widgets/open_vts_text_field.dart';
import '../../../controllers/superadmin_providers.dart';
import '../../../controllers/superadmin_settings_controller.dart';
import '../../../models/superadmin_settings_model.dart';
import '../../../models/superadmin_settings_state.dart';

// =====================================================================
// General settings (software config + data retention)
// =====================================================================

class GeneralSettingsSection extends ConsumerStatefulWidget {
  const GeneralSettingsSection({super.key, required this.state});

  final SuperadminSettingsState state;

  @override
  ConsumerState<GeneralSettingsSection> createState() =>
      _GeneralSettingsSectionState();
}

class _GeneralSettingsSectionState
    extends ConsumerState<GeneralSettingsSection> {
  final _formKey = GlobalKey<FormState>();
  final _signupCreditsCtrl = TextEditingController();

  bool _allowDemoLogin = true;
  bool _allowSignup = true;
  SuperadminGeocodingPrecision _precision =
      SuperadminGeocodingPrecision.twoDigit;
  int _backupDays = 365;
  bool _hydrated = false;

  @override
  void initState() {
    super.initState();
    _hydrate(widget.state.softwareConfig);
  }

  @override
  void didUpdateWidget(covariant GeneralSettingsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_hydrated && widget.state.softwareConfig != null) {
      _hydrate(widget.state.softwareConfig);
    }
  }

  void _hydrate(SuperadminSoftwareConfig? cfg) {
    if (cfg == null) return;
    _allowDemoLogin = cfg.allowDemoLogin;
    _allowSignup = cfg.allowSignup;
    _precision = cfg.geocodingPrecision;
    _backupDays = cfg.backupDays > 0 ? cfg.backupDays : 365;
    _signupCreditsCtrl.text = cfg.signupCredits.toString();
    _hydrated = true;
  }

  @override
  void dispose() {
    _signupCreditsCtrl.dispose();
    super.dispose();
  }

  SuperadminSettingsController get _controller =>
      ref.read(superadminSettingsControllerProvider.notifier);

  // -----------------------------------------------------------------
  // Save
  // -----------------------------------------------------------------

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;

    final credits = int.tryParse(_signupCreditsCtrl.text.trim()) ?? 0;
    final request = SuperadminSoftwareConfig(
      geocodingPrecision: _precision,
      backupDays: _backupDays,
      allowDemoLogin: _allowDemoLogin,
      allowSignup: _allowSignup,
      signupCredits: credits,
    );

    final ok = await _controller.updateSoftwareConfig(request);
    if (!mounted) return;
    if (ok) {
      ToastHelper.showSuccess(context.mobileText('Settings saved'));
      await _controller.loadSoftwareConfig();
      if (mounted) {
        setState(() => _hydrated = false);
        _hydrate(ref.read(superadminSettingsControllerProvider).softwareConfig);
      }
    } else {
      ToastHelper.showError(
        ref.read(superadminSettingsControllerProvider).sectionErrorMessage ??
            'Failed to save settings',
      );
    }
  }

  // -----------------------------------------------------------------
  // Data retention
  // -----------------------------------------------------------------

  Future<void> _previewRetention() async {
    final ok = await _controller.previewDataRetention();
    if (!mounted) return;
    if (ok) {
      ToastHelper.showInfo(context.mobileText('Preview updated'));
    } else {
      ToastHelper.showError(
        ref.read(superadminSettingsControllerProvider).sectionErrorMessage ??
            'Failed to load preview',
      );
    }
  }

  Future<void> _dryRunRetention() async {
    final ok = await _controller.runDataRetention(dryRun: true);
    if (!mounted) return;
    if (ok) {
      ToastHelper.showInfo(context.mobileText('Dry-run completed'));
    } else {
      ToastHelper.showError(
        ref.read(superadminSettingsControllerProvider).sectionErrorMessage ??
            'Dry-run failed',
      );
    }
  }

  Future<void> _openCleanupSheet() async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(OpenVtsRadius.lg),
        ),
      ),
      builder: (_) => const _CleanupConfirmSheet(),
    );
    if (confirmed != true) return;

    final ok = await _controller.runDataRetention(dryRun: false);
    if (!mounted) return;
    if (ok) {
      ToastHelper.showSuccess(context.mobileText('Cleanup completed'));
      await _controller.previewDataRetention();
    } else {
      ToastHelper.showError(
        ref.read(superadminSettingsControllerProvider).sectionErrorMessage ??
            'Cleanup failed',
      );
    }
  }

  // -----------------------------------------------------------------
  // Build
  // -----------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final state = widget.state;

    if (state.isLoadingSoftwareConfig && state.softwareConfig == null) {
      return const OpenVtsCard(
        padding: EdgeInsets.symmetric(vertical: OpenVtsSpacing.lg),
        child: Center(child: OpenVtsLoader()),
      );
    }

    if (state.softwareConfig == null) {
      return OpenVtsCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              state.sectionErrorMessage ?? 'Could not load settings.',
              style: TextStyle(
                fontFamily: OpenVtsTypography.primaryFontFamily,
                fontSize: 12.5,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: OpenVtsSpacing.sm),
            OpenVtsButton(
              label: context.mobileText('Retry'),
              variant: OpenVtsButtonVariant.secondary,
              height: 40,
              onPressed: _controller.loadSoftwareConfig,
            ),
          ],
        ),
      );
    }

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionHeader(
            title: context.mobileText('Settings'),
            subtitle: context.mobileText(
              'Platform behavior, signup, geocoding, and retention.',
            ),
            icon: Icons.settings_suggest_outlined,
            trailing: IconButton(
              tooltip: context.mobileText('Refresh'),
              onPressed: state.isLoadingSoftwareConfig
                  ? null
                  : _controller.loadSoftwareConfig,
              iconSize: 18,
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          _CurrentConfigCard(
            allowDemoLogin: _allowDemoLogin,
            allowSignup: _allowSignup,
            precision: _precision,
            backupDays: _backupDays,
            signupCredits: int.tryParse(_signupCreditsCtrl.text.trim()) ?? 0,
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          _GroupedCard(
            icon: Icons.science_outlined,
            title: context.mobileText('Demo login'),
            subtitle: context.mobileText(
              'Allow visitors to log in to a demo workspace.',
            ),
            children: [
              _LabeledSwitchRow(
                label: context.mobileText('Enable demo login'),
                value: _allowDemoLogin,
                onChanged: (v) => setState(() => _allowDemoLogin = v),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          _GroupedCard(
            icon: Icons.place_outlined,
            title: context.mobileText('Reverse Geocoding Precision'),
            subtitle: context.mobileText('Higher precision uses more lookups.'),
            children: [
              _SegmentedControl<SuperadminGeocodingPrecision>(
                value: _precision,
                segments: [
                  _Seg(
                    value: SuperadminGeocodingPrecision.twoDigit,
                    label: context.mobileText('2 digits'),
                  ),
                  _Seg(
                    value: SuperadminGeocodingPrecision.threeDigit,
                    label: context.mobileText('3 digits'),
                  ),
                ],
                onChanged: (v) => setState(() => _precision = v),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          _GroupedCard(
            icon: Icons.person_add_alt_1_outlined,
            title: context.mobileText('Signup'),
            subtitle: context.mobileText('Public signup and welcome credits.'),
            children: [
              _LabeledSwitchRow(
                label: context.mobileText('Enable public signup'),
                value: _allowSignup,
                onChanged: (v) => setState(() => _allowSignup = v),
              ),
              const SizedBox(height: OpenVtsSpacing.sm),
              OpenVtsTextField(
                label: context.mobileText('Free signup credits'),
                controller: _signupCreditsCtrl,
                keyboardType: TextInputType.number,
                hintText: '100',
                validator: (v) {
                  final s = (v ?? '').trim();
                  if (s.isEmpty) return 'Required';
                  final n = int.tryParse(s);
                  if (n == null) return 'Invalid number';
                  if (n < 0) return 'Must be ≥ 0';
                  if (n > 5000) return 'Max 5000';
                  return null;
                },
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          _GroupedCard(
            icon: Icons.backup_outlined,
            title: context.mobileText('Backup / Data Retention'),
            subtitle: context.mobileText(
              'How long historical data is kept before cleanup.',
            ),
            children: [
              _BackupDaysDropdown(
                value: _backupDays,
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _backupDays = v);
                },
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.md),
          OpenVtsButton(
            label: context.mobileText('Save Changes'),
            isLoading: state.isSavingSoftwareConfig,
            height: 44,
            onPressed: state.isSavingSoftwareConfig ? null : _save,
          ),
          const SizedBox(height: OpenVtsSpacing.md),
          _AdvancedCleanupCard(
            state: state,
            onPreview:
                state.isPreviewingDataRetention ? null : _previewRetention,
            onDryRun: state.isRunningDataRetention ? null : _dryRunRetention,
            onRun: state.isRunningDataRetention ? null : _openCleanupSheet,
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// Current configuration summary
// =====================================================================

class _CurrentConfigCard extends StatelessWidget {
  const _CurrentConfigCard({
    required this.allowDemoLogin,
    required this.allowSignup,
    required this.precision,
    required this.backupDays,
    required this.signupCredits,
  });

  final bool allowDemoLogin;
  final bool allowSignup;
  final SuperadminGeocodingPrecision precision;
  final int backupDays;
  final int signupCredits;

  @override
  Widget build(BuildContext context) {
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.fact_check_outlined,
                size: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Text(
                'CURRENT CONFIGURATION',
                style: TextStyle(
                  fontFamily: OpenVtsTypography.primaryFontFamily,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          Row(
            children: [
              Expanded(
                child: _ConfigTile(
                  label: context.mobileText('Demo login'),
                  value: allowDemoLogin ? 'On' : 'Off',
                  positive: allowDemoLogin,
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              Expanded(
                child: _ConfigTile(
                  label: context.mobileText('Signup'),
                  value: allowSignup ? 'On' : 'Off',
                  positive: allowSignup,
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          Row(
            children: [
              Expanded(
                child: _ConfigTile(
                  label: context.mobileText('Geocoding'),
                  value: precision == SuperadminGeocodingPrecision.threeDigit
                      ? '3 digits'
                      : '2 digits',
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              Expanded(
                child: _ConfigTile(
                  label: context.mobileText('Backup'),
                  value: _formatBackupDays(backupDays),
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          _ConfigTile(
            label: context.mobileText('Free signup credits'),
            value: signupCredits.toString(),
          ),
        ],
      ),
    );
  }
}

class _ConfigTile extends StatelessWidget {
  const _ConfigTile({required this.label, required this.value, this.positive});

  final String label;
  final String value;
  final bool? positive;

  @override
  Widget build(BuildContext context) {
    final Color valueColor;
    if (positive == null) {
      valueColor = Theme.of(context).colorScheme.onSurface;
    } else if (positive!) {
      valueColor = OpenVtsColors.success;
    } else {
      valueColor = Theme.of(context).colorScheme.onSurfaceVariant;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: OpenVtsTypography.primaryFontFamily,
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: OpenVtsTypography.primaryFontFamily,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// Backup days dropdown
// =====================================================================

class _BackupDaysOption {
  const _BackupDaysOption(this.label, this.days);
  final String label;
  final int days;
}

const List<_BackupDaysOption> _kBackupOptions = [
  _BackupDaysOption('1 Month', 30),
  _BackupDaysOption('3 Months', 90),
  _BackupDaysOption('6 Months', 180),
  _BackupDaysOption('1 Year', 365),
  _BackupDaysOption('2 Years', 730),
  _BackupDaysOption('3 Years', 1095),
  _BackupDaysOption('5 Years', 1825),
  _BackupDaysOption('10 Years', 3650),
];

String _formatBackupDays(int days) {
  for (final o in _kBackupOptions) {
    if (o.days == days) return o.label;
  }
  return '$days days';
}

class _BackupDaysDropdown extends StatelessWidget {
  const _BackupDaysDropdown({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final hasValue = _kBackupOptions.any((o) => o.days == value);
    final items = <DropdownMenuItem<int>>[
      if (!hasValue)
        DropdownMenuItem(
          value: value,
          child: Text(
            context.mobileText("{value1} days", {'value1': (value).toString()}),
          ),
        ),
      for (final o in _kBackupOptions)
        DropdownMenuItem(
          value: o.days,
          child: Text(
            context.mobileText("{value1}  ·  {value2} days", {
              'value1': (o.label).toString(),
              'value2': (o.days).toString(),
            }),
          ),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.mobileText('Retention period'),
          style: OpenVtsTypography.label,
        ),
        const SizedBox(height: OpenVtsSpacing.xs),
        InputDecorator(
          decoration: const InputDecoration(isDense: true),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: value,
              isExpanded: true,
              icon: Icon(
                Icons.expand_more_rounded,
                size: 18,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              style: TextStyle(
                fontFamily: OpenVtsTypography.primaryFontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              items: items,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

// =====================================================================
// Segmented control
// =====================================================================

class _Seg<T> {
  const _Seg({required this.value, required this.label});
  final T value;
  final String label;
}

class _SegmentedControl<T> extends StatelessWidget {
  const _SegmentedControl({
    required this.value,
    required this.segments,
    required this.onChanged,
  });

  final T value;
  final List<_Seg<T>> segments;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          for (final seg in segments)
            Expanded(
              child: _SegBtn(
                label: seg.label,
                selected: seg.value == value,
                onTap: () => onChanged(seg.value),
              ),
            ),
        ],
      ),
    );
  }
}

class _SegBtn extends StatelessWidget {
  const _SegBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(OpenVtsRadius.sm - 2),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? OpenVtsColors.brandInk : Colors.transparent,
          borderRadius: BorderRadius.circular(OpenVtsRadius.sm - 2),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: OpenVtsTypography.primaryFontFamily,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: selected
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}

// =====================================================================
// Labeled switch row
// =====================================================================

class _LabeledSwitchRow extends StatelessWidget {
  const _LabeledSwitchRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontFamily: OpenVtsTypography.primaryFontFamily,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        Switch.adaptive(value: value, onChanged: onChanged),
      ],
    );
  }
}

// =====================================================================
// Advanced cleanup card
// =====================================================================

class _AdvancedCleanupCard extends StatelessWidget {
  const _AdvancedCleanupCard({
    required this.state,
    required this.onPreview,
    required this.onDryRun,
    required this.onRun,
  });

  final SuperadminSettingsState state;
  final VoidCallback? onPreview;
  final VoidCallback? onDryRun;
  final VoidCallback? onRun;

  @override
  Widget build(BuildContext context) {
    final preview = state.dataRetentionPreview;
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.delete_sweep_outlined,
                size: 16,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.mobileText('Advanced Cleanup'),
                      style: TextStyle(
                        fontFamily: OpenVtsTypography.primaryFontFamily,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      context.mobileText(
                        'Permanently remove historical rows older than the retention period.',
                      ),
                      style: TextStyle(
                        fontFamily: OpenVtsTypography.primaryFontFamily,
                        fontSize: 11,
                        height: 1.3,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F7),
              borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
              border: Border.all(color: const Color(0xFFE2E2E2)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  size: 14,
                  color: Color(0xFF767676),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    context.mobileText(
                      'Running cleanup deletes data permanently. Always preview first.',
                    ),
                    style: const TextStyle(
                      fontFamily: OpenVtsTypography.primaryFontFamily,
                      fontSize: 11,
                      height: 1.3,
                      color: Color(0xFF585858),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          Row(
            children: [
              Expanded(
                child: OpenVtsButton(
                  label: context.mobileText('Preview'),
                  variant: OpenVtsButtonVariant.secondary,
                  height: 40,
                  isLoading: state.isPreviewingDataRetention,
                  onPressed: onPreview,
                ),
              ),
              const SizedBox(width: OpenVtsSpacing.xs),
              Expanded(
                child: OpenVtsButton(
                  label: context.mobileText('Dry-run'),
                  variant: OpenVtsButtonVariant.secondary,
                  height: 40,
                  isLoading: state.isRunningDataRetention &&
                      (preview?.dryRun ?? false),
                  onPressed: onDryRun,
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          OpenVtsButton(
            label: context.mobileText('Run cleanup'),
            height: 42,
            isLoading: state.isRunningDataRetention,
            onPressed: onRun,
          ),
          if (preview != null) ...[
            const SizedBox(height: OpenVtsSpacing.sm),
            _RetentionSummaryBlock(summary: preview),
          ],
        ],
      ),
    );
  }
}

// =====================================================================
// Retention summary block + expandable tables
// =====================================================================

class _RetentionSummaryBlock extends StatelessWidget {
  const _RetentionSummaryBlock({required this.summary});
  final SuperadminDataRetentionSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(OpenVtsRadius.md),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                summary.dryRun
                    ? Icons.preview_rounded
                    : Icons.history_toggle_off_rounded,
                size: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Text(
                summary.dryRun
                    ? context.mobileText('Dry-run summary')
                    : context.mobileText('Last cleanup'),
                style: TextStyle(
                  fontFamily: OpenVtsTypography.primaryFontFamily,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _SummaryRow(
            label: context.mobileText('Retention'),
            value: summary.retentionDays != null
                ? '${summary.retentionDays} days'
                : '—',
          ),
          _SummaryRow(
            label: context.mobileText('Cutoff'),
            value: summary.cutoff != null
                ? const DateTimeFormatter().formatDate(summary.cutoff!)
                : '—',
          ),
          _SummaryRow(
            label: context.mobileText('Older rows'),
            value: _formatNumber(summary.totalOlderRows),
          ),
          _SummaryRow(
            label: context.mobileText('Deleted rows'),
            value: _formatNumber(summary.totalDeletedRows),
          ),
          _SummaryRow(
            label: context.mobileText('Failed tables'),
            value: summary.failedTables.toString(),
            warn: summary.failedTables > 0,
          ),
          if (summary.tables.isNotEmpty) ...[
            const SizedBox(height: 6),
            Theme(
              data: Theme.of(context).copyWith(
                dividerColor: Colors.transparent,
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: EdgeInsets.zero,
                title: Text(
                  context.mobileText("Tables ({value1})", {
                    'value1': (summary.tables.length).toString(),
                  }),
                  style: TextStyle(
                    fontFamily: OpenVtsTypography.primaryFontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                children: [for (final t in summary.tables) _TableRow(table: t)],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.warn = false,
  });

  final String label;
  final String value;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: OpenVtsTypography.primaryFontFamily,
                fontSize: 11.5,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: OpenVtsTypography.primaryFontFamily,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: warn
                  ? const Color(0xFF767676)
                  : Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  const _TableRow({required this.table});
  final SuperadminDataRetentionTableResult table;

  @override
  Widget build(BuildContext context) {
    final tableLabel = table.tableName ?? '—';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  tableLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: OpenVtsTypography.primaryFontFamily,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              if (table.failed)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFEFEF),
                    borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
                    border: Border.all(color: const Color(0xFFCFCFCF)),
                  ),
                  child: Text(
                    context.mobileText('Failed'),
                    style: const TextStyle(
                      fontFamily: OpenVtsTypography.primaryFontFamily,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Color(0xFF414141),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              _MiniMetric(
                label: context.mobileText('Older'),
                value: _formatNumber(table.olderRows),
              ),
              const SizedBox(width: 10),
              _MiniMetric(
                label: context.mobileText('Deleted'),
                value: _formatNumber(table.deletedRows),
              ),
            ],
          ),
          if (table.failed && (table.errorMessage?.isNotEmpty ?? false)) ...[
            const SizedBox(height: 2),
            Text(
              table.errorMessage!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: OpenVtsTypography.primaryFontFamily,
                fontSize: 10.5,
                color: Color(0xFF414141),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
            child: Text(
          '$label:',
          style: TextStyle(
            fontFamily: OpenVtsTypography.primaryFontFamily,
            fontSize: 10.5,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        )),
        const SizedBox(width: 3),
        Flexible(
            child: Text(
          value,
          style: TextStyle(
            fontFamily: OpenVtsTypography.primaryFontFamily,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        )),
      ],
    );
  }
}

// =====================================================================
// Cleanup confirm sheet
// =====================================================================

const String _kCleanupPhrase = 'DELETE OLD LOGS';

class _CleanupConfirmSheet extends StatefulWidget {
  const _CleanupConfirmSheet();

  @override
  State<_CleanupConfirmSheet> createState() => _CleanupConfirmSheetState();
}

class _CleanupConfirmSheetState extends State<_CleanupConfirmSheet> {
  final _ctrl = TextEditingController();
  bool _matches = false;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() {
      final next = _ctrl.text.trim() == _kCleanupPhrase;
      if (next != _matches) setState(() => _matches = next);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            OpenVtsSpacing.md,
            OpenVtsSpacing.sm,
            OpenVtsSpacing.md,
            OpenVtsSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: OpenVtsSpacing.sm),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(OpenVtsRadius.pill),
                  ),
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFEFEF),
                      borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
                      border: Border.all(color: const Color(0xFFCFCFCF)),
                    ),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      size: 16,
                      color: Color(0xFF414141),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.mobileText('Confirm cleanup'),
                      style: TextStyle(
                        fontFamily: OpenVtsTypography.primaryFontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                context.mobileText(
                  'This permanently deletes data older than the retention period. '
                  'It cannot be undone.',
                ),
                style: TextStyle(
                  fontFamily: OpenVtsTypography.primaryFontFamily,
                  fontSize: 11.5,
                  height: 1.4,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: OpenVtsSpacing.sm),
              Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontFamily: OpenVtsTypography.primaryFontFamily,
                    fontSize: 11.5,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  children: [
                    TextSpan(text: context.mobileText('Type ')),
                    TextSpan(
                      text: _kCleanupPhrase,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: 0.5,
                      ),
                    ),
                    TextSpan(
                      text: context.mobileText(' to enable the button.'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: OpenVtsSpacing.xs),
              OpenVtsTextField(
                label: context.mobileText('Confirmation phrase'),
                controller: _ctrl,
                hintText: _kCleanupPhrase,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: OpenVtsSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: OpenVtsButton(
                      label: context.mobileText('Cancel'),
                      variant: OpenVtsButtonVariant.secondary,
                      height: 42,
                      onPressed: () => Navigator.of(context).pop(false),
                    ),
                  ),
                  const SizedBox(width: OpenVtsSpacing.sm),
                  Expanded(
                    child: OpenVtsButton(
                      label: context.mobileText('Delete'),
                      height: 42,
                      onPressed: _matches
                          ? () => Navigator.of(context).pop(true)
                          : null,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================================
// Section header
// =====================================================================

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: Icon(
              icon,
              size: 16,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(width: OpenVtsSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: OpenVtsTypography.primaryFontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: OpenVtsTypography.primaryFontFamily,
                    fontSize: 11,
                    height: 1.3,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: OpenVtsSpacing.xs),
            trailing!,
          ],
        ],
      ),
    );
  }
}

// =====================================================================
// Grouped card with title row
// =====================================================================

class _GroupedCard extends StatelessWidget {
  const _GroupedCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 16,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: OpenVtsTypography.primaryFontFamily,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: OpenVtsTypography.primaryFontFamily,
                        fontSize: 11,
                        height: 1.3,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.sm),
          ...children,
        ],
      ),
    );
  }
}

// =====================================================================
// Helpers
// =====================================================================

String _formatNumber(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    final fromEnd = s.length - i;
    buf.write(s[i]);
    if (fromEnd > 1 && (fromEnd - 1) % 3 == 0) buf.write(',');
  }
  return buf.toString();
}
