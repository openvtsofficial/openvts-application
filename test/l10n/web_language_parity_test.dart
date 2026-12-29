import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:open_vts/core/localization/app_language.dart';
import 'package:open_vts/core/providers/app_preferences_provider.dart';
import 'package:open_vts/core/utils/date_time_formatter.dart';
import 'package:open_vts/features/admin/models/admin_settings_model.dart';
import 'package:open_vts/features/superadmin/models/superadmin_settings_model.dart';
import 'package:open_vts/features/user/models/user_settings_model.dart';
import 'package:open_vts/l10n/app_localizations.dart';
import 'package:open_vts/shared/utils/localization_patch.dart';

const _webLanguages = [
  'en',
  'zh-Hans',
  'hi',
  'es',
  'ar',
  'fr',
  'bn',
  'pt-BR',
  'ru',
  'id',
  'ur',
  'de',
  'ja',
  'pcm',
  'vi',
  'tr',
  'fa',
  'ko',
  'th',
  'it',
  'pl',
  'nl',
  'hu',
  'el',
  'sv',
  'he',
  'da',
  'lt',
  'lv',
];

Map<String, String> _catalog(String code) {
  final file = File('lib/l10n/app_$code.arb');
  final raw = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  return {
    for (final entry in raw.entries)
      if (!entry.key.startsWith('@')) entry.key: entry.value as String,
  };
}

String _placeholders(String value) {
  final fields = RegExp(r'\{(\w+)(?:\}|,\s*plural,)')
      .allMatches(value)
      .map((m) => m[1]!)
      .toSet()
      .toList()
    ..sort();
  return fields.join(',');
}

void main() {
  setUpAll(() => initializeDateFormatting());

  test('all web tags have one selectable Flutter locale and native name', () {
    expect(AppLanguage.all.map((l) => l.tag), _webLanguages);
    expect(AppLanguage.all.map((l) => l.code),
        unorderedEquals(flutterSupportedLanguageCodes));
    final ios = File('ios/Runner/Info.plist').readAsStringSync();
    for (final language in AppLanguage.all) {
      expect(ios, contains('<string>${language.tag}</string>'));
      expect(language.nativeName, isNotEmpty);
      expect(AppLanguage.find(language.nativeName), same(language));
      expect(AppLanguage.find(language.englishName), same(language));
      expect(AppLanguage.find(language.tag.toUpperCase().replaceAll('-', '_')),
          same(language));
      expect(
          language.rtl, const {'ar', 'ur', 'fa', 'he'}.contains(language.tag));
    }
    expect(flutterLanguageCodeFor('zh_CN'), 'zh');
    expect(flutterLanguageCodeFor('pt_BR'), 'pt');
    expect(flutterLanguageCodeFor('Hindi'), 'hi');
    expect(AppLanguage.find('unknown'), isNull);
  });

  test('catalogs cover the complete English template and preserve variables',
      () {
    final template =
        _catalog('en').map((k, v) => MapEntry(k, _placeholders(v)));
    for (final language in AppLanguage.all) {
      final strings = _catalog(language.code);
      final invalid = [
        for (final entry in strings.entries)
          if (entry.value.trim().isEmpty ||
              _placeholders(entry.value) != template[entry.key])
            entry.key,
        ...template.keys.where((k) => !strings.containsKey(k)),
      ];
      expect(invalid, isEmpty, reason: language.tag);
    }
  });

  test('calendar, numbers and plural counts work in every language', () {
    final instant = DateTime(2026, 3, 15, 11, 45);
    for (final language in AppLanguage.all) {
      final strings = lookupAppLocalizations(Locale(language.code));
      final dates = AppDateFormatter(
          datePattern: 'DD/MM/YYYY', use24Hour: true, locale: language.code);
      expect(dates.formatDate(instant), contains('/'), reason: language.tag);
      expect(dates.formatTime(instant), contains(':'), reason: language.tag);
      expect(
          NumberFormat.decimalPattern(AppLanguage.formatLocale(language.code))
              .format(1530),
          isNotEmpty);
      for (final n in [0, 1, 2, 5, 11, 21, 101]) {
        expect(strings.mobilePluralTrips(n), isNotEmpty, reason: language.tag);
        expect(strings.mobilePluralVehicles(n), isNotEmpty,
            reason: language.tag);
      }
    }
    final ru = lookupAppLocalizations(const Locale('ru'));
    expect(ru.mobilePluralTrips(1), '1 поездка');
    expect(ru.mobilePluralTrips(3), '3 поездки');
    expect(ru.mobilePluralTrips(12), '12 поездок');
  });

  test(
      'missing directions use the language default and explicit directions win',
      () {
    for (final code in ['ur', 'ar', 'he', 'fa']) {
      final fallback = {'languageCode': code};
      final override = {...fallback, 'direction': 'LTR'};
      expect(UserLocalizationSettings.fromDynamic(fallback).layoutDirection,
          UserLayoutDirection.rtl);
      expect(AdminLocalizationSettings.fromJson(fallback).layoutDirection,
          AdminLayoutDirection.rtl);
      expect(SuperadminLocalizationSettings.fromJson(fallback).layoutDirection,
          SuperadminLayoutDirection.rtl);
      expect(UserLocalizationSettings.fromDynamic(override).layoutDirection,
          UserLayoutDirection.ltr);
      expect(AdminLocalizationSettings.fromJson(override).layoutDirection,
          AdminLayoutDirection.ltr);
      expect(SuperadminLocalizationSettings.fromJson(override).layoutDirection,
          SuperadminLayoutDirection.ltr);
    }
  });

  test('account language tags and local-only changes respect the PATCH API',
      () {
    Map<String, dynamic> patch(String code) => changedLocalizationFields(
          {'language': code, 'units': 'KM'},
          {'language': 'en', 'units': 'MILES'},
        );
    expect(patch('pt')['language'], 'pt-BR');
    expect(patch('zh')['language'], 'zh-Hans');
    expect(patch('pt-PT')['language'], 'pt-PT');
    expect(patch('zh-Hant')['language'], 'zh-Hant');
    for (final code in ['pcm', 'lt', 'lv']) {
      expect(patch(code), {'units': 'KM'});
    }
  });
}
