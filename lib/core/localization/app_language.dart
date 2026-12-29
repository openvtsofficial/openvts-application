/// Matches the web app's locale registry. Flutter's ARBs use the base
/// language, while API requests use the full web tag where applicable.
class AppLanguage {
  const AppLanguage(
    this.tag,
    this.englishName,
    this.nativeName, {
    this.rtl = false,
    this.deviceOnly = false,
  });

  final String tag;
  final String englishName;
  final String nativeName;
  final bool rtl;

  /// The account settings API does not yet accept these web locales.
  final bool deviceOnly;

  String get code => tag.split('-').first;
  String get direction => rtl ? 'RTL' : 'LTR';

  static const all = [
    AppLanguage('en', 'English', 'English'),
    AppLanguage('zh-Hans', 'Chinese (Simplified)', '简体中文'),
    AppLanguage('hi', 'Hindi', 'हिन्दी'),
    AppLanguage('es', 'Spanish', 'Español'),
    AppLanguage('ar', 'Arabic', 'العربية', rtl: true),
    AppLanguage('fr', 'French', 'Français'),
    AppLanguage('bn', 'Bengali', 'বাংলা'),
    AppLanguage('pt-BR', 'Portuguese (Brazil)', 'Português (Brasil)'),
    AppLanguage('ru', 'Russian', 'Русский'),
    AppLanguage('id', 'Indonesian', 'Bahasa Indonesia'),
    AppLanguage('ur', 'Urdu', 'اردو', rtl: true),
    AppLanguage('de', 'German', 'Deutsch'),
    AppLanguage('ja', 'Japanese', '日本語'),
    AppLanguage('pcm', 'Nigerian Pidgin', 'Naijá', deviceOnly: true),
    AppLanguage('vi', 'Vietnamese', 'Tiếng Việt'),
    AppLanguage('tr', 'Turkish', 'Türkçe'),
    AppLanguage('fa', 'Persian', 'فارسی', rtl: true),
    AppLanguage('ko', 'Korean', '한국어'),
    AppLanguage('th', 'Thai', 'ไทย'),
    AppLanguage('it', 'Italian', 'Italiano'),
    AppLanguage('pl', 'Polish', 'Polski'),
    AppLanguage('nl', 'Dutch', 'Nederlands'),
    AppLanguage('hu', 'Hungarian', 'Magyar'),
    AppLanguage('el', 'Greek', 'Ελληνικά'),
    AppLanguage('sv', 'Swedish', 'Svenska'),
    AppLanguage('he', 'Hebrew', 'עברית', rtl: true),
    AppLanguage('da', 'Danish', 'Dansk'),
    AppLanguage('lt', 'Lithuanian', 'Lietuvių', deviceOnly: true),
    AppLanguage('lv', 'Latvian', 'Latviešu', deviceOnly: true),
  ];

  static final _byName = {
    for (final language in all) ...{
      language.code: language,
      language.englishName.toLowerCase(): language,
      language.nativeName.toLowerCase(): language,
    },
    'portuguese': _byCode('pt'),
    'português': _byCode('pt'),
    'chinese': _byCode('zh'),
  };

  static AppLanguage _byCode(String code) =>
      all.firstWhere((language) => language.code == code);

  static AppLanguage? find(String? value) {
    final key = value?.trim().toLowerCase();
    if (key == null || key.isEmpty) return null;
    return _byName[key] ??
        _byName[key.split(RegExp('[-_]')).first] ??
        _byName[key.split(' (').first];
  }

  /// intl has no pcm symbols. Keep Nigeria's English number and calendar
  /// conventions without replacing Pidgin app labels or changing wire formats.
  static String formatLocale(String locale) => locale == 'pcm' ? 'en' : locale;

  static String directionFor(String? value) => find(value)?.direction ?? 'LTR';

  /// Keep existing regional settings intact when only another field is edited.
  static String accountTag(String value) {
    final language = find(value);
    if (language == null) return value;
    final key = value.trim().replaceAll('_', '-').toLowerCase();
    if (key.contains('-') && key != language.tag.toLowerCase()) return value;
    return language.tag;
  }

  bool matches(String query) {
    final text = query.trim().toLowerCase().replaceAll('_', '-');
    return tag.toLowerCase().contains(text) ||
        nativeName.toLowerCase().contains(text) ||
        englishName.toLowerCase().contains(text);
  }
}
