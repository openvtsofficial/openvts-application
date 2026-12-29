import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_language.dart';
import '../../core/providers/app_preferences_provider.dart';
import '../../l10n/app_localizations.dart';
import '../helpers/mobile_text.dart';
import '../helpers/toast_helper.dart';
import 'open_vts_searchable_dropdown.dart';

/// Native names keep the picker usable even after choosing an unfamiliar language.
String appLanguageNativeName(Locale locale) =>
    AppLanguage.find(locale.languageCode)?.nativeName ?? locale.toLanguageTag();

/// Keep unknown existing account values visible until the user chooses a replacement.
class OpenVtsAccountLanguageDropdown extends StatelessWidget {
  const OpenVtsAccountLanguageDropdown({
    super.key,
    required this.value,
    required this.labels,
    required this.onChanged,
  });

  final String value;
  final Map<String, String> labels;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final current = AppLanguage.find(value)?.tag ?? value;
    final deviceOnly = context.mobileText('Device Only');
    return OpenVtsSearchableDropdown<String>(
      label: AppLocalizations.of(context).language,
      value: current.isEmpty ? null : current,
      options: [
        if (current.isNotEmpty && AppLanguage.find(current) == null)
          OpenVtsDropdownOption(
            value: current,
            label: labels[current] ?? current.toUpperCase(),
            searchText: current,
          ),
        for (final language in AppLanguage.all)
          OpenVtsDropdownOption(
            value: language.tag,
            label: language.deviceOnly
                ? '${language.nativeName} ($deviceOnly)'
                : labels[language.tag] ?? language.nativeName,
            searchText:
                '${language.tag} ${language.nativeName} ${language.englishName}',
          ),
      ],
      onChanged: onChanged,
    );
  }
}

Future<void> showOpenVtsLanguagePicker(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const _AppLanguagePicker(),
    );

class _AppLanguagePicker extends ConsumerStatefulWidget {
  const _AppLanguagePicker();

  @override
  ConsumerState<_AppLanguagePicker> createState() => _AppLanguagePickerState();
}

class _AppLanguagePickerState extends ConsumerState<_AppLanguagePicker> {
  bool _saving = false;
  String _query = '';

  Future<void> _select(AppLanguage language) async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(appLocalizationPreferencesProvider.notifier)
          .selectLanguage(language.code);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ToastHelper.showError(
        AppLocalizations.of(context).failedToUpdate,
        context: context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(
      appLocalizationPreferencesProvider.select(
        (preferences) => preferences.languageCode,
      ),
    );
    final matches =
        AppLanguage.all.where((language) => language.matches(_query));
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * .8,
          ),
          child: ListView(
            shrinkWrap: true,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.only(bottom: 8),
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.selectLanguage,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.close,
                      onPressed:
                          _saving ? null : () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: l10n.search,
                    prefixIcon: const Icon(Icons.search_rounded),
                  ),
                  autocorrect: false,
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              if (matches.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(l10n.noResults, textAlign: TextAlign.center),
                ),
              for (final language in matches)
                ListTile(
                  key: ValueKey('language-${language.code}'),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                  enabled: !_saving,
                  selected: selected == language.code,
                  title: Text(language.nativeName),
                  subtitle: language.nativeName == language.englishName
                      ? null
                      : Text(language.englishName),
                  trailing: selected == language.code
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => _select(language),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
