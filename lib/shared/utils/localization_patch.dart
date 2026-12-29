import '../../core/localization/app_language.dart';

/// Keep localization PATCH requests limited to fields changed by the user.
Map<String, dynamic> changedLocalizationFields(
  Map<String, dynamic> next,
  Map<String, dynamic>? previous,
) {
  final patch = {
    for (final entry in next.entries)
      if (previous == null || previous[entry.key] != entry.value)
        entry.key: entry.value,
  };
  if (patch['language'] case final String value) {
    if (AppLanguage.find(value)?.deviceOnly == true) {
      patch.remove('language');
    } else {
      patch['language'] = AppLanguage.accountTag(value);
    }
  }
  return patch;
}
