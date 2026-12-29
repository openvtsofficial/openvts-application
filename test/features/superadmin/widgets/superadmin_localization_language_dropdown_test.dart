import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/localization/app_language.dart';
import 'package:open_vts/core/localization/app_localization_delegates.dart';
import 'package:open_vts/core/providers/app_preferences_provider.dart';
import 'package:open_vts/l10n/app_localizations.dart';

// ---------------------------------------------------------------------------
// Helpers shared across tests
// ---------------------------------------------------------------------------

String normalizeLangCode(String value) => AppLanguage.find(value)?.code ?? '';
Set<String> supportedLangCodes() => flutterSupportedLanguageCodes;
List<String> filterToSupported(Iterable<String> codes) => codes
    .where(isFlutterLanguageSupported)
    .map(flutterLanguageCodeFor)
    .toSet()
    .toList();

void main() {
  // -------------------------------------------------------------------------
  // 1. Supported-list consistency: ARB-derived set matches the language registry
  // -------------------------------------------------------------------------
  group('supportedLangCodes', () {
    test('contains every currently-implemented language', () {
      final codes = supportedLangCodes();
      expect(codes, containsAll(<String>['ar', 'en', 'es', 'fr', 'hi', 'pt']));
    });

    test('does not expose unimplemented languages', () {
      for (final absent in ['xx', 'zz']) {
        expect(supportedLangCodes(), isNot(contains(absent)));
      }
    });

    test('is non-empty', () {
      expect(supportedLangCodes(), isNotEmpty);
    });
  });

  // -------------------------------------------------------------------------
  // 2. Regional variant mapping: backend codes with sub-tags resolve to base
  // -------------------------------------------------------------------------
  group('normalizeLangCode', () {
    test('strips BCP-47 region sub-tag (pt-BR → pt)', () {
      expect(normalizeLangCode('pt-BR'), 'pt');
    });

    test('strips BCP-47 region sub-tag (pt-PT → pt)', () {
      expect(normalizeLangCode('pt-PT'), 'pt');
    });

    test('strips underscore variant (en_US → en)', () {
      expect(normalizeLangCode('en_US'), 'en');
    });

    test('strips underscore variant (fr_FR → fr)', () {
      expect(normalizeLangCode('fr_FR'), 'fr');
    });

    test('lowercases the result (AR → ar)', () {
      expect(normalizeLangCode('AR'), 'ar');
    });

    test('plain code passes through unchanged (hi → hi)', () {
      expect(normalizeLangCode('hi'), 'hi');
    });

    test('es-419 (Latin-American Spanish) normalizes to es', () {
      expect(normalizeLangCode('es-419'), 'es');
    });
  });

  // -------------------------------------------------------------------------
  // 3. Filter: only supported codes survive; duplicates are deduplicated
  // -------------------------------------------------------------------------
  group('filterToSupported', () {
    test('passes existing base codes through', () {
      final result = filterToSupported(['ar', 'en', 'es', 'fr', 'hi', 'pt']);
      expect(result, containsAll(<String>['ar', 'en', 'es', 'fr', 'hi', 'pt']));
    });

    test('keeps the newly supported German and Russian options', () {
      expect(filterToSupported(['en', 'de', 'fr', 'ru']),
          ['en', 'de', 'fr', 'ru']);
    });

    test('deduplicates regional variants (pt-BR + pt-PT → single pt)', () {
      final result = filterToSupported(['pt-BR', 'pt-PT', 'en']);
      expect(result.where((c) => c == 'pt').length, 1);
    });

    test('normalizes region sub-tag before filtering (en-US → en)', () {
      final result = filterToSupported(['en-US', 'fr-FR']);
      expect(result, containsAll(<String>['en', 'fr']));
    });

    test('returns empty list when backend sends only unsupported codes', () {
      final result = filterToSupported(['xx', 'zz']);
      expect(result, isEmpty);
    });

    test('preserves order of first occurrence', () {
      final result = filterToSupported(['fr', 'en', 'ar']);
      expect(result.indexOf('fr'), lessThan(result.indexOf('en')));
      expect(result.indexOf('en'), lessThan(result.indexOf('ar')));
    });
  });

  // -------------------------------------------------------------------------
  // 4. Unsupported language handling in flutterLanguageCodeFor
  // -------------------------------------------------------------------------
  group('flutterLanguageCodeFor', () {
    test('resolves known base code (en → en)', () {
      expect(flutterLanguageCodeFor('en'), 'en');
    });

    test('resolves known base code (ar → ar)', () {
      expect(flutterLanguageCodeFor('ar'), 'ar');
    });

    test('resolves language name string (Arabic → ar)', () {
      expect(flutterLanguageCodeFor('Arabic'), 'ar');
    });

    test('resolves language name string (Hindi → hi)', () {
      expect(flutterLanguageCodeFor('Hindi'), 'hi');
    });

    test('resolves language name string (Portuguese → pt)', () {
      expect(flutterLanguageCodeFor('Portuguese'), 'pt');
    });

    test('supports de', () {
      expect(flutterLanguageCodeFor('de'), 'de');
    });

    test('supports ru', () {
      expect(flutterLanguageCodeFor('ru'), 'ru');
    });

    test('falls back to en for null', () {
      expect(flutterLanguageCodeFor(null), 'en');
    });

    test('falls back to en for empty string', () {
      expect(flutterLanguageCodeFor(''), 'en');
    });

    test('strips region sub-tag before resolving (pt-BR → pt)', () {
      expect(flutterLanguageCodeFor('pt-BR'), 'pt');
    });

    test('strips region sub-tag before resolving (en-US → en)', () {
      expect(flutterLanguageCodeFor('en-US'), 'en');
    });
  });

  // -------------------------------------------------------------------------
  // 5. Locale switching: each supported locale loads distinct strings
  // -------------------------------------------------------------------------
  testWidgets('each supported locale loads non-empty language label',
      (tester) async {
    for (final code in supportedLangCodes()) {
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationDelegates,
          home: Builder(
            builder: (context) => Text(AppLocalizations.of(context).language),
          ),
        ),
      );
      await tester.pump();
      final label = tester.widget<Text>(find.byType(Text)).data ?? '';
      expect(label, isNotEmpty,
          reason: 'l10n.language must be non-empty for locale $code');
    }
  });

  testWidgets('Arabic locale reports RTL directionality', (tester) async {
    late TextDirection dir;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: appLocalizationDelegates,
        home: Builder(
          builder: (context) {
            dir = Directionality.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pump();
    expect(dir, TextDirection.rtl);
  });

  testWidgets('all LTR locales report LTR directionality', (tester) async {
    for (final code in supportedLangCodes()
        .where((c) => !const {'ar', 'fa', 'ur', 'he'}.contains(c))) {
      late TextDirection dir;
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationDelegates,
          home: Builder(
            builder: (context) {
              dir = Directionality.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pump();
      expect(dir, TextDirection.ltr, reason: 'locale $code should be LTR');
    }
  });

  // -------------------------------------------------------------------------
  // 6. Supported-set is the single source of truth — must stay aligned
  // -------------------------------------------------------------------------
  test('every Flutter locale maps to an app language', () {
    // This test catches any future manual drift between the two.
    final fromLocales =
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    // Verify by round-tripping: every supported locale code filters through
    // correctly, and the count matches.
    final filtered = filterToSupported(fromLocales);
    expect(filtered.toSet(), equals(fromLocales));
  });
}
