import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/fleet_agent/spoken_date.dart';

void main() {
  String normalize(String text, [DateTime? now]) =>
      normalizeSpokenHindiDate(text, now: now ?? DateTime(2026, 12, 30, 20));

  test('spoken day and month preserve the remainder of the question', () {
    expect(normalize('उनतीस दिसंबर को मेरी गाड़ी कितने किलोमीटर चली थी?'),
        '2026-12-29 को मेरी गाड़ी कितने किलोमीटर चली थी?');
    expect(normalize('गाड़ी ३० दिसम्बर को कितनी चली'),
        'गाड़ी 2026-12-30 को कितनी चली');
    expect(normalize('गाड़ी 31 दिसंबर को कितनी चली'),
        'गाड़ी 2025-12-31 को कितनी चली');
    expect(normalize('पहली जनवरी को कितनी चली थी', DateTime.utc(2027, 1, 1)),
        '2027-01-01 को कितनी चली थी');
  });

  test('common Hindi recognizer variants are accepted', () {
    for (final pair in const {
      'तेइस': 23,
      'चौबिस': 24,
      'छबिस': 26,
      'छबीस': 26,
      'सत्ताइस': 27,
      'अट्ठाइस': 28,
      'अठाइस': 28,
      'अठाईस': 28,
      'अठ्ठाईस': 28,
      'उन्तीस': 29,
    }.entries) {
      expect(normalize('${pair.key} दिसम्बर को चली थी'),
          '2026-12-${pair.value} को चली थी');
    }
  });

  test('recheck only an uncertain day, with matching surrounding speech', () {
    const phrase = 'इस दिसंबर को मेरी गाड़ी कितने किलोमीटर चली थी';
    final words = phrase
        .split(' ')
        .map((word) => <String, Object>{
              'word': word,
              'conf': 1.0,
            })
        .toList();
    expect(hindiDayVocabulary(phrase),
        containsAll(['इस', 'उनतीस', 'एक', 'इकतीस']));
    expect(recoverHindiDay(phrase, words), phrase);
    words.first['word'] = 'उनतीस';
    expect(recoverHindiDay(phrase, words),
        'उनतीस दिसंबर को मेरी गाड़ी कितने किलोमीटर चली थी');
    words.first['conf'] = 0.6;
    expect(recoverHindiDay(phrase, words), phrase);
    words.first['conf'] = 1.0;
    words[1]['word'] = 'जनवरी';
    expect(recoverHindiDay(phrase, words), phrase);
    words[1]['word'] = 'दिसंबर';
    words[4]['word'] = 'बस';
    expect(recoverHindiDay(phrase, words), phrase);
    expect(hindiDayVocabulary('मेरी गाड़ी कल कितने किलोमीटर चली थी'), isNull);
    expect(hindiDayVocabulary('चौबीस दिसंबर को कितने किलोमीटर चली थी'), isNull);
  });

  test('explicit year works even as a standalone day answer', () {
    expect(normalize('उनतीस दिसंबर २०२४'), '2024-12-29');
    expect(normalize('दो मई, 2025'), '2025-05-02');
    expect(normalize('एक मार्च दो हज़ार छब्बीस'), '2026-03-01');
    expect(normalize('पंद्रह अगस्त दो हजार पच्चीस को कितनी चली थी'),
        '2025-08-15 को कितनी चली थी');
  });

  test('calendar validation includes leap years and preceding year', () {
    expect(normalize('उनतीस फ़रवरी को चली थी'), '2024-02-29 को चली थी');
    expect(normalize('29 फ़रवरी को चली थी', DateTime.utc(2103, 12, 31)),
        '2096-02-29 को चली थी');
    expect(normalize('इकतीस दिसम्बर को चली थी', DateTime(2027, 1, 1)),
        '2026-12-31 को चली थी');
  });

  test('dates in quoted vehicle labels remain intact', () {
    expect(normalize('“उनतीस दिसंबर” दो मई को कितनी चली थी?'),
        '“उनतीस दिसंबर” 2026-05-02 को कितनी चली थी?');
  });

  test('uncertain, invalid and conflicting dates are left untouched', () {
    for (final input in [
      'उनतीस दिसंबर',
      'उनतीस दिसंबर को कितनी चलेगी?',
      'कल गाड़ी कितनी चली थी?',
      'तीस फरवरी को चली थी',
      'उनतीस फरवरी 2025 को चली थी',
      'तीस जून 2027 को कितनी चली थी',
      '1 जुलाई 1969 को चली थी',
      'इकतीस अप्रैल को कितनी चली थी',
      '0 मई को कितनी चली थी',
      'एक मई को या दो जून को चली थी',
      'दो से तीन मार्च तक चली थी',
      'दो या तीन मार्च को कितनी चली थी',
      'अट्ठाईस उनतीस दिसम्बर को चली थी',
      '28, 29 दिसम्बर को चली थी',
      'उनतीस दिसम्बर से कितनी चली थी',
      'दस मई दो “X” हजार पच्चीस को चली थी',
      '29 दिसंबर 25 को चली थी',
      '29 दिसंबर दो हजार को चली थी',
      'आज और एक अप्रैल को कितनी चली थी',
      '29 दिसंबर और 2025-02-28 को चली थी',
      'UP-29 दिसंबर को चली थी',
      '“उनतीस दिसंबर” कल कितनी चली थी',
      'एक',
      'नंबर दो',
    ]) {
      expect(normalize(input), input, reason: input);
    }
  });
}
