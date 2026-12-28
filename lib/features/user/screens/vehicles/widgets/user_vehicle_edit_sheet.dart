import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/open_vts_radius.dart';
import '../../../../../core/theme/open_vts_spacing.dart';
import '../../../../../core/theme/open_vts_typography.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../shared/helpers/mobile_text.dart';
import '../../../../../shared/helpers/toast_helper.dart';
import '../../../../../shared/helpers/validation_localizations.dart';
import '../../../../../shared/models/vehicle_camera.dart';
import '../../../../../shared/widgets/open_vts_button.dart';
import '../../../../../shared/widgets/open_vts_card.dart';
import '../../../../../shared/widgets/open_vts_searchable_dropdown.dart';
import '../../../../../shared/widgets/open_vts_text_field.dart';
import '../../../controllers/user_vehicle_details_controller.dart';
import '../../../models/user_vehicle_model.dart';
import '../../../models/user_vehicle_state.dart';

final RegExp _gmtOffsetPattern = RegExp(r'^[+-]\d{2}:[0-5]\d$');

class UserVehicleEditSheet extends ConsumerStatefulWidget {
  const UserVehicleEditSheet({
    required this.provider,
    required this.vehicle,
    super.key,
  });

  final AutoDisposeStateNotifierProvider<UserVehicleDetailsController,
      UserVehicleDetailsState> provider;
  final UserVehicleDetails vehicle;

  @override
  ConsumerState<UserVehicleEditSheet> createState() =>
      _UserVehicleEditSheetState();
}

class _UserVehicleEditSheetState extends ConsumerState<UserVehicleEditSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _plateController = TextEditingController();
  final _vinController = TextEditingController();
  final List<_MetaRowController> _metaRows = <_MetaRowController>[];

  String? _vehicleTypeId;
  String? _gmtOffset;

  @override
  void initState() {
    super.initState();
    final vehicle = widget.vehicle;
    _nameController.text = vehicle.name;
    _plateController.text = vehicle.plateNumber;
    _vinController.text = vehicle.vin;
    _vehicleTypeId = _blankToNull(vehicle.vehicleType?.id);
    _gmtOffset = _blankToNull(vehicle.gmtOffset);
    final editable = editableVehicleFields(vehicle.vehicleMeta);
    if (editable.isEmpty) {
      _metaRows.add(_MetaRowController());
    } else {
      for (final entry in editable.entries) {
        _metaRows.add(
          _MetaRowController(
            keyText: entry.key,
            valueText: entry.value?.toString() ?? '',
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _plateController.dispose();
    _vinController.dispose();
    for (final row in _metaRows) {
      row.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(widget.provider);
    final isSubmitting = state.isSavingVehicle;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            controller: PrimaryScrollController.maybeOf(context),
            padding: const EdgeInsets.all(OpenVtsSpacing.md),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  OpenVtsTextField(
                    label: context.mobileText('Name'),
                    controller: _nameController,
                    hintText: context.mobileText('Vehicle name'),
                    prefixIcon: Icons.directions_car_filled_outlined,
                    textInputAction: TextInputAction.next,
                    maxLength: Validators.maxVehicleNameLength,
                    validator: Validators.vehicleName,
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  OpenVtsTextField(
                    label: context.mobileText('Plate Number (optional)'),
                    controller: _plateController,
                    hintText: context.mobileText('Plate number'),
                    prefixIcon: Icons.confirmation_number_outlined,
                    textInputAction: TextInputAction.next,
                    maxLength: Validators.maxPlateNumberLength,
                    validator: Validators.plateNumberOptional,
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  OpenVtsTextField(
                    label: context.mobileText('VIN (optional)'),
                    controller: _vinController,
                    hintText: 'VIN',
                    prefixIcon: Icons.tag_outlined,
                    textInputAction: TextInputAction.next,
                    maxLength: Validators.maxVinLength,
                    validator: Validators.vinOptional,
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  _VehicleTypeField(
                    value: _vehicleTypeId,
                    types: state.vehicleTypes,
                    isLoading: state.isLoadingReferenceData,
                    onChanged: (value) =>
                        setState(() => _vehicleTypeId = value),
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  _TimezoneField(
                    value: _gmtOffset,
                    timezones: state.timezones,
                    isLoading: state.isLoadingReferenceData,
                    onChanged: (value) => setState(() => _gmtOffset = value),
                  ),
                  const SizedBox(height: OpenVtsSpacing.sm),
                  _MetaRowsEditor(
                    rows: _metaRows,
                    onAdd: _addMetaRow,
                    onRemove: _removeMetaRow,
                    validateKey: _validateMetaKey,
                  ),
                ],
              ),
            ),
          ),
        ),
        const Divider(height: 1),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(OpenVtsSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: OpenVtsButton(
                    label: context.mobileText('Cancel'),
                    height: 40,
                    variant: OpenVtsButtonVariant.secondary,
                    onPressed:
                        isSubmitting ? null : () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: OpenVtsSpacing.sm),
                Expanded(
                  child: OpenVtsButton(
                    label: context.mobileText('Save'),
                    height: 40,
                    trailingIcon: Icons.check_rounded,
                    isLoading: isSubmitting,
                    onPressed: isSubmitting ? null : _submit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _addMetaRow() {
    setState(() => _metaRows.add(_MetaRowController()));
  }

  void _removeMetaRow(_MetaRowController row) {
    if (_metaRows.length == 1) {
      row.keyController.clear();
      row.valueController.clear();
      setState(() {});
      return;
    }
    setState(() => _metaRows.remove(row));
    row.dispose();
  }

  String? _validateMetaKey(_MetaRowController row) {
    final key = row.keyController.text.trim();
    final value = row.valueController.text.trim();
    if (key.isEmpty && value.isNotEmpty) return 'Key is required.';
    if (key.isEmpty) return null;
    final duplicates = _metaRows.where((candidate) {
      return candidate.keyController.text.trim() == key;
    }).length;
    if (duplicates > 1 ||
        isCameraField(key) ||
        (widget.vehicle.vehicleMeta.containsKey(key) &&
            widget.vehicle.vehicleMeta[key] is! String)) {
      return 'Keys must be unique.';
    }
    return null;
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final gmtOffset = _blankToNull(_gmtOffset);
    if (gmtOffset != null && !_gmtOffsetPattern.hasMatch(gmtOffset)) {
      ToastHelper.showError(
        context.mobileText('GMT offset must use +05:30 format.'),
        context: context,
      );
      return;
    }

    final ok = await ref.read(widget.provider.notifier).updateVehicle(
          UserVehicleUpdateRequest(
            name: _nameController.text.trim(),
            plateNumber: _plateController.text.trim(),
            vin: _vinController.text.trim(),
            vehicleTypeId: _vehicleTypePayloadValue(_vehicleTypeId),
            gmtOffset: gmtOffset,
            vehicleMeta: _buildMetaPayload(),
          ),
        );

    if (!mounted) return;
    if (ok) {
      ToastHelper.showSuccess(
        context.mobileText('Vehicle updated.'),
        context: context,
      );
      Navigator.of(context).pop();
      return;
    }

    ToastHelper.showError(
      ref.read(widget.provider).sectionErrorMessage ??
          'Unable to update vehicle.',
      context: context,
    );
  }

  Map<String, dynamic> _buildMetaPayload() {
    final payload = <String, dynamic>{};
    for (final row in _metaRows) {
      final key = row.keyController.text.trim();
      final value = row.valueController.text.trim();
      if (key.isEmpty && value.isEmpty) continue;
      payload[key] = value;
    }
    return vehicleMetadataForSave(widget.vehicle.vehicleMeta, payload);
  }
}

class _VehicleTypeField extends StatelessWidget {
  const _VehicleTypeField({
    required this.value,
    required this.types,
    required this.isLoading,
    required this.onChanged,
  });

  final String? value;
  final List<UserVehicleTypeOption> types;
  final bool isLoading;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return OpenVtsSearchableDropdown<String>(
      label: context.mobileText('Vehicle Type'),
      value: value,
      options: _buildOptions(),
      searchHintText: 'Search by name or ID',
      hintText: isLoading
          ? context.mobileText('Loading types…')
          : context.mobileText('Select type'),
      enabled: !isLoading,
      onChanged: onChanged,
    );
  }

  List<OpenVtsDropdownOption<String>> _buildOptions() {
    final seen = <String>{};
    final options = <OpenVtsDropdownOption<String>>[];
    for (final type in types) {
      final id = type.id.trim();
      if (id.isEmpty || !seen.add(id)) continue;
      final name = type.name.trim().isEmpty ? id : type.name.trim();
      options.add(
        OpenVtsDropdownOption<String>(
          value: id,
          label: name,
          searchText: '$name $id',
        ),
      );
    }
    final normalizedCurrent = _blankToNull(value);
    if (normalizedCurrent != null && seen.add(normalizedCurrent)) {
      options.insert(
        0,
        OpenVtsDropdownOption<String>(
          value: normalizedCurrent,
          label: normalizedCurrent,
          searchText: normalizedCurrent,
        ),
      );
    }
    return options;
  }
}

class _TimezoneField extends StatelessWidget {
  const _TimezoneField({
    required this.value,
    required this.timezones,
    required this.isLoading,
    required this.onChanged,
  });

  final String? value;
  final List<String> timezones;
  final bool isLoading;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return OpenVtsSearchableDropdown<String>(
      label: context.mobileText('GMT Offset'),
      value: value,
      options: _buildOptions(),
      searchHintText: 'Search timezone',
      hintText: isLoading
          ? context.mobileText('Loading timezones…')
          : context.mobileText('Select timezone'),
      enabled: !isLoading,
      onChanged: onChanged,
    );
  }

  List<OpenVtsDropdownOption<String>> _buildOptions() {
    final seen = <String>{};
    final options = <OpenVtsDropdownOption<String>>[];
    for (final tz in timezones) {
      final val = tz.trim();
      if (val.isEmpty || !seen.add(val)) continue;
      options.add(OpenVtsDropdownOption<String>(value: val, label: val));
    }
    final normalizedCurrent = _blankToNull(value);
    if (normalizedCurrent != null && seen.add(normalizedCurrent)) {
      options.insert(
        0,
        OpenVtsDropdownOption<String>(
          value: normalizedCurrent,
          label: normalizedCurrent,
        ),
      );
    }
    return options;
  }
}

class _MetaRowsEditor extends StatelessWidget {
  const _MetaRowsEditor({
    required this.rows,
    required this.onAdd,
    required this.onRemove,
    required this.validateKey,
  });

  final List<_MetaRowController> rows;
  final VoidCallback onAdd;
  final ValueChanged<_MetaRowController> onRemove;
  final String? Function(_MetaRowController row) validateKey;

  @override
  Widget build(BuildContext context) {
    return OpenVtsCard(
      padding: const EdgeInsets.all(OpenVtsSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.data_object_rounded, size: 16),
              const SizedBox(width: OpenVtsSpacing.xs),
              Expanded(
                child: Text(
                  context.mobileText('Vehicle Meta'),
                  style: OpenVtsTypography.label.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                tooltip: context.mobileText('Add metadata row'),
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded, size: 18),
                style: IconButton.styleFrom(
                  minimumSize: const Size.square(32),
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
          ),
          const SizedBox(height: OpenVtsSpacing.xs),
          for (final row in rows) ...[
            _MetaRowFields(
              row: row,
              onRemove: () => onRemove(row),
              validateKey: () => validateKey(row),
            ),
            if (row != rows.last) const SizedBox(height: OpenVtsSpacing.sm),
          ],
        ],
      ),
    );
  }
}

class _MetaRowFields extends StatelessWidget {
  const _MetaRowFields({
    required this.row,
    required this.onRemove,
    required this.validateKey,
  });

  final _MetaRowController row;
  final VoidCallback onRemove;
  final String? Function() validateKey;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextFormField(
            controller: row.keyController,
            decoration: InputDecoration(
              hintText: context.mobileText('Key'),
              isDense: true,
            ),
            validator: context.localizedValidator((_) => validateKey()),
          ),
        ),
        const SizedBox(width: OpenVtsSpacing.xs),
        Expanded(
          child: TextFormField(
            controller: row.valueController,
            decoration: InputDecoration(
              hintText: context.mobileText('Value'),
              isDense: true,
            ),
          ),
        ),
        const SizedBox(width: OpenVtsSpacing.xs),
        IconButton(
          tooltip: context.mobileText('Remove metadata row'),
          onPressed: onRemove,
          icon: const Icon(Icons.close_rounded, size: 17),
          style: IconButton.styleFrom(
            minimumSize: const Size.square(36),
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(OpenVtsRadius.sm),
            ),
          ),
        ),
      ],
    );
  }
}

class _MetaRowController {
  _MetaRowController({String keyText = '', String valueText = ''})
      : keyController = TextEditingController(text: keyText),
        valueController = TextEditingController(text: valueText);

  final TextEditingController keyController;
  final TextEditingController valueController;

  void dispose() {
    keyController.dispose();
    valueController.dispose();
  }
}

Object? _vehicleTypePayloadValue(String? value) {
  final normalized = _blankToNull(value);
  if (normalized == null) return null;
  return int.tryParse(normalized) ?? normalized;
}

String? _blankToNull(String? value) {
  final normalized = value?.trim();
  if (normalized == null || normalized.isEmpty) return null;
  return normalized;
}
