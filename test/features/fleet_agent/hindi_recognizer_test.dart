import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/fleet_agent/hindi_recognizer.dart';
import 'package:open_vts/features/fleet_agent/spoken_date.dart';

void main() {
  test('spoken calendar trip needs the same date and a confident metric', () {
    const raw = 'मेरी गाड़ी ने तीस दिसंबर को कितनी चुकी थी';
    const expected = 'मेरी गाड़ी ने तीस दिसंबर को कितनी ट्रिप की थी';
    expect(datedTripHypothesis(raw), expected);
    expect(datedTripHypothesis('मेरी गाड़ी ने इकतीस अप्रैल को कितनी चुकी थी'),
        isNull);
    expect(datedTripHypothesis('मेरी गाड़ी ने कल कितनी दूरी तय की थी'), isNull);
    expect(datedTripHypothesis('मेरी गाड़ी ने कल कितनी चल चुकी थी'), isNull);
    final words = [
      for (final (i, t) in expected.split(' ').indexed)
        <String, Object>{
          'word': t,
          'start': i * .3,
          'end': (i + 1) * .3,
          'conf': .98
        }
    ];
    String verify(bool signal) => HindiRecognizer.verifyTripQuestion(raw, words,
        hasSignal: (a, b) => signal);
    expect(verify(true), expected);
    expect(verify(false), raw);
    words[7]['conf'] = .65;
    expect(verify(true), raw);
    words[7]['conf'] = .98;
    words[3]['word'] = 'बीस';
    expect(verify(true), raw);
    words[3]['word'] = 'तीस';
    words[4]['conf'] = .5;
    expect(verify(true), raw);
  });

  const fleet = {'word': 'फ्लीट', 'start': 0.4, 'conf': 0.95};
  const agent = {'word': 'एजेंट', 'end': 1.2, 'conf': 0.9};

  test('Hindi wake ends at the last keyword, excluding decoder padding', () {
    const words = [
      {'word': 'हे'},
      fleet,
      agent,
      {'word': '[unk]'}
    ];
    expect(HindiRecognizer.matchWakeEnd(words, 32000), 16000);
    expect(HindiRecognizer.matchWakeEnd([fleet, agent], 15000), 15000);
  });

  test('Hindi fallback rejects weak, separated and similar words', () {
    for (final words in [
      null,
      [fleet],
      [agent, fleet],
      [
        fleet,
        {'word': '[unk]'},
        agent
      ],
      [
        {...fleet, 'word': 'फ्लाइट'},
        agent
      ],
      [
        {...fleet, 'conf': 0.4},
        agent
      ],
      [
        fleet,
        {...agent, 'conf': double.nan}
      ],
      [
        fleet,
        {...agent, 'end': 3.2}
      ],
    ]) {
      expect(HindiRecognizer.matchWakeEnd(words, 48000), isNull);
    }
  });

  test(
      'an opening date requires both wake words, aligned anchors and real sound',
      () {
    const question = 'मेरी गाड़ी का कितने प्रतिशत उपयोग हुआ था';
    final candidate = [
      for (final (i, w) in 'फ्लीट एजेंट कल मेरी गाड़ी'.split(' ').indexed)
        <String, Object>{
          'word': w,
          'start': i * .25,
          'end': (i + 1) * .25,
          'conf': .99
        }
    ];
    String check(List<Object> words,
            {bool signal = true, String raw = question}) =>
        HindiRecognizer.recoverOpeningDay(raw, words,
            hasSignal: (a, b) => signal && a == .5 && b == .75);
    expect(check(candidate), 'कल $question');
    expect(check([...candidate]..[2] = {...candidate[2], 'conf': .86}),
        'कल $question');
    expect(check(candidate, signal: false), question);
    expect(check(candidate.skip(1).toList()), question);
    for (final patch in [
      {'word': 'कुल'},
      {'word': '[unk]'},
      {'start': .1},
      {'end': .55},
      {'conf': .75},
      {'conf': double.nan}
    ]) {
      expect(
          check([...candidate]..[2] = {...candidate[2], ...patch}), question);
    }
    for (final q in [
      'आज $question',
      'मेरी गाड़ी कहाँ है',
      'मेरी गाड़ी कल कितने घंटे चली थी',
      'मेरी गाड़ी का सारांश आज बताओ',
      'मेरी गाड़ी बंद कर दो',
      'मेरी गाड़ी कितने घंटे चलेगी'
    ]) {
      expect(check(candidate, raw: q), q);
    }
  });

  test(
      'trip measurement recheck requires the full phrase and acoustic evidence',
      () {
    const text = 'मेरी गाड़ी ने कल कितनी की थी';
    const full = 'मेरी गाड़ी ने कल कितनी ट्रिप की थी';
    final words = [
      for (final (i, t) in 'हे फ्लीट एजेंट $full'.split(' ').indexed)
        <String, Object>{
          'word': t,
          'start': i * .3,
          'end': (i + 1) * .3,
          'conf': .98
        }
    ];
    String check(bool signal) => HindiRecognizer.recheckActivity(text, words,
        hasSignal: (a, b) => signal);
    expect(check(true), full);
    expect(check(false), text);
    words.firstWhere((w) => w['word'] == 'ट्रिप')['conf'] = .60;
    expect(check(true), text);
    words.firstWhere((w) => w['word'] == 'कल')['word'] = 'आज';
    expect(check(true), text);
    expect(HindiRecognizer.needsActivityCheck('कार बंद कर दो'), isFalse);
  });

  test('a blended Hindi trip question needs acoustic evidence for both slots',
      () {
    const original = 'मेरी गाड़ी लेकर कितनी झेंप की थी';
    const expected = 'मेरी गाड़ी ने कल कितनी ट्रिप की थी';
    final words = [
      for (final (i, word) in expected.split(' ').indexed)
        <String, Object>{
          'word': word,
          'start': .25 * i,
          'end': .25 * (i + 1),
          'conf': .96
        }
    ];
    String check(String input, {double? quiet}) =>
        HindiRecognizer.verifyTripQuestion(input, words,
            hasSignal: (a, b) => a != quiet);
    expect(check(original), expected);
    expect(check('मेरी गाड़ी लेकर कितनी चुकी थी'), expected);
    expect(check(original, quiet: .75), original);
    expect(check(original, quiet: 1.25), original);
    for (final raw in [
      'मेरी गाड़ी ने आज कितनी ट्रिप की थी',
      'मेरी गाड़ी लेकर कितनी दूरी तय की थी',
      'मेरी गाड़ी X कितनी ट्रिप की थी',
      'गाड़ी बंद कर दो'
    ]) {
      expect(check(raw), raw);
    }
    words[3]['word'] = 'कुल';
    expect(check(original), original);
    words[3]['word'] = 'कल';
    words[5]['conf'] = .55;
    expect(check(original), original);
  });

  test('a second pass must align the complete Hindi wake and activity question',
      () {
    for (final (input, corrected) in [
      ('मेरी गाड़ी कर कितने घंटे चली थी', 'मेरी गाड़ी कल कितने घंटे चली थी'),
      ('मेरी गाड़ी ने कितनी ट्रिप की थी', 'मेरी गाड़ी ने कल कितनी ट्रिप की थी'),
      (
        'मेरी गाड़ी का कर्ज कितने प्रतिशत उपयोग हुआ था',
        'मेरी गाड़ी का कल कितने प्रतिशत उपयोग हुआ था'
      ),
      ('मेरी गाड़ी कितनी देर चली थी', 'मेरी गाड़ी आज कितनी देर चली थी'),
    ]) {
      final words = [
        for (final (i, w) in 'हे फ्लीट एजेंट $corrected'.split(' ').indexed)
          <String, Object>{
            'word': w,
            'start': i * .25,
            'end': (i + 1) * .25,
            'conf': .97
          }
      ];
      String check({bool signal = true}) =>
          verifyActivityDay(input, words, hasSignal: (a, b) => signal);
      expect(check(), corrected);
      expect(check(signal: false), input);
      final d = words.firstWhere((w) => ['आज', 'कल'].contains(w['word']));
      d['conf'] = .8;
      expect(check(), input);
      d['conf'] = .99;
      d['word'] = 'कुल';
      expect(check(), input);
      words.removeAt(0);
      words.removeAt(0);
      expect(check(), input);
    }
    for (final input in [
      'मेरी गाड़ी बंद कर दो',
      'मेरी गाड़ी आज कितनी देर चली थी',
      'मेरी गाड़ी X कितने घंटे चली थी',
      'मेरी गाड़ी कल और आज कितने घंटे चली थी'
    ]) {
      expect(canVerifyActivityDay(input), isFalse);
    }
  });

  test('date completion and vehicle case are scoped to a single generic read',
      () {
    final now = DateTime(2026, 12, 31);
    expect(
        normalizeSpokenReport('मेरी गाड़ी में तीस दिसंबर को कितनी ट्रिप की थी',
            now: now),
        'मेरी गाड़ी ने 2026-12-30 को कितनी ट्रिप की थी');
    for (final source in [
      'मेरी गाड़ी में तेल भर दो',
      'मेरी गाड़ी में X कल कितनी ट्रिप की थी',
      'गाड़ी में कल कितनी ट्रिप की थी'
    ]) {
      expect(normalizeSpokenReport(source, now: now), source);
    }
    final trips = completeActivityDay('मेरी गाड़ी में कितनी ट्रिप की थी', 'कल');
    expect(normalizeSpokenReport(trips!, now: now),
        'मेरी गाड़ी ने कल कितनी ट्रिप की थी');
    expect(completeActivityDay('मेरी गाड़ी कर कितने घंटे चली थी', 'आज की बात'),
        'मेरी गाड़ी आज कितने घंटे चली थी');
    for (final other in ['हाँ', 'कल और आज', 'कुल', 'आज लॉक खोलो']) {
      expect(completeActivityDay('मेरी गाड़ी कर कितने घंटे चली थी', other),
          isNull);
    }
    expect(
        completeActivityDay('मेरी गाड़ी आज कितने घंटे चली थी', 'कल'), isNull);
  });

  test('a truncated day reply needs a complete, distinct acoustic match', () {
    final words = [
      for (final (i, w) in ['कल', 'की', 'बात'].indexed)
        <String, Object>{
          'word': w,
          'start': i * .25 + .25,
          'end': i * .25 + .50,
          'conf': .96
        }
    ];
    String check(bool signal) =>
        HindiRecognizer.recoverShortDay('की बात', words,
            hasSignal: (a, b) => signal);
    expect(check(true), 'कल की बात');
    expect(check(false), 'की बात');
    words.first['word'] = 'आज';
    expect(check(true), 'आज की बात');
    words.first['conf'] = .4;
    expect(check(true), 'की बात');
    words.first['word'] = 'कुल';
    words.first['conf'] = .98;
    expect(check(true), 'की बात');
  });

  group('date-only Hindi reply mode', () {
    List<Map<String, Object>> words(String phrase) => [
          for (final (i, word) in phrase.split(' ').indexed)
            {
              'word': word,
              'conf': .96,
              'start': .25 + i * .25,
              'end': .5 + i * .25
            },
        ];

    test('only two strong adjacent words can anchor a softer day', () {
      final result = words('कल की बात');
      String? check() =>
          HindiRecognizer.verifiedDayReply(result, hasSignal: (a, b) => true);
      result.first['conf'] = .75;
      expect(check(), 'कल की बात');
      result.last['conf'] = .8;
      expect(check(), isNull);
      result.last['conf'] = .99;
      result.first['conf'] = .62;
      expect(check(), isNull);
      result.first['conf'] = .75;
      result.first['word'] = 'कुल';
      expect(check(), isNull);
    });

    test('recognizes one isolated day only with speech and a trailing pause',
        () {
      for (final phrase in [
        'कल',
        'आज',
        'कल की बात',
        'आज की बात',
        'बीता हुआ कल'
      ]) {
        final result = words(phrase);
        String? check({double? end, bool signal = true}) =>
            HindiRecognizer.verifiedDayReply(result,
                hasSignal: (a, b) => signal, audioEnd: end);
        expect(check(end: 2), phrase);
        expect(check(end: .55), isNull);
        expect(check(signal: false), isNull);
        result.first['conf'] = .4;
        expect(check(), isNull);
      }
      for (final phrase in [
        'कुल',
        'काल',
        'की बात',
        'कब',
        'हाँ',
        '[unk] कल',
        'कल और आज',
        'कल बंद कर दो',
        'काल की बात',
        'परसों'
      ]) {
        expect(
            HindiRecognizer.verifiedDayReply(words(phrase),
                hasSignal: (a, b) => true),
            isNull,
            reason: phrase);
      }
    });

    test('restores a confusable syllable only in the measured interval', () {
      const raw = 'मेरी गाड़ी कर कितने घंटे चली थी';
      const expected = 'मेरी गाड़ी कल कितने घंटे चली थी';
      final original = words(raw);
      String check(String phrase) => verifyActivityDay(raw, words(phrase),
          questionOnly: true,
          hasSignal: (a, b) => dayAlignedWithFirstPass(raw, original, a, b));
      expect(check(expected), expected);
      expect(check('मेरी गाड़ी कुल कितने घंटे चली थी'), raw);
      expect(check('मेरी गाड़ी कल कितने किलोमीटर चली थी'), raw);
      expect(check('मेरी गाड़ी कल कितने घंटे चलेगी'), raw);
      original[2]['start'] = .56;
      expect(check(expected), raw);
      expect(
          spokenActivityGrammar(raw),
          containsAll([
            expected,
            'मेरी गाड़ी कितने घंटे चली थी',
            'मेरी गाड़ी कुल कितने घंटे चली थी'
          ]));
      expect(spokenActivityGrammar('मेरी गाड़ी कल कितने घंटे चलेगी'), isNull);
      expect(spokenActivityGrammar('मेरी गाड़ी बंद कर दो'), isNull);
      expect(spokenActivityGrammar('मेरी गाड़ी कुल कितने घंटे चली थी'), isNull);
      expect(spokenActivityGrammar('मेरी गाड़ी आज कितने घंटे चली थी'), isNull);
    });
  });

  group('missing relative day in one generic Hindi question', () {
    const text = 'मेरी गाड़ी कितने किलोमीटर चली थी';
    final original = [
      for (final (i, word) in text.split(' ').indexed)
        <String, Object>{
          'word': word,
          'conf': .97,
          'start': [0.2, 0.5, 1.1, 1.4, 1.8, 2.1][i],
          'end': [0.5, 0.8, 1.4, 1.8, 2.1, 2.3][i],
        }
    ];
    const day = <String, Object>{
      'word': 'कल',
      'start': .83,
      'end': 1.07,
      'conf': .99,
    };
    List<Map<String, Object>> candidate(
            [Map<String, Object> change = const {}]) =>
        [...original]..insert(2, {...day, ...change});
    late Float32List samples;
    var decodes = 0;
    setUp(() {
      decodes = 0;
      // Vosk's 0.8–1.1 seconds correspond to 0.6–0.9 s in unpadded PCM.
      samples = Float32List(40000);
      for (var i = 10400; i < 13600; i++) {
        samples[i] = i % 40 < 20 ? .015 : -.015;
      }
    });
    String check(Object? proposed, {String raw = text, Object? first}) =>
        recheckHindiDistanceDay(
          raw,
          first ?? original,
          decode: (words) {
            decodes++;
            expect(words, containsAll(['आज', 'कल', 'कुल', 'कम', 'परसों']));
            return proposed;
          },
          hasSignal: (from, to) =>
              HindiRecognizer.hasDaySignal(samples, from, to),
        );

    test('keeps exactly what the aligned second transcription heard', () {
      for (final word in ['कल', 'आज']) {
        expect(check(candidate({'word': word})),
            'मेरी गाड़ी $word कितने किलोमीटर चली थी');
      }
    });

    test('never runs a date pass for other questions or missing anchors', () {
      for (final phrase in [
        'कल $text',
        'आज $text',
        'मेरी गाड़ी X कितने किलोमीटर चली थी',
        'मेरी गाड़ी कुल कितने किलोमीटर चली थी',
        'गाड़ी कितनी चली',
        'मेरी गाड़ी कितने किलोमीटर चलेगी',
        'एक',
        'एजेंट $text',
      ]) {
        expect(check(candidate(), raw: phrase), phrase);
      }
      expect(check(candidate(), first: []), text);
      for (final change in [
        {'end': 1.1},
        {'end': .99},
        {'conf': .5},
        {'start': double.nan},
        {'word': 'कार'},
      ]) {
        final first = [...original]..[1] = {...original[1], ...change};
        expect(check(candidate(), first: first), text);
      }
      expect(decodes, 0);
    });

    test('a silent pause, DC offset or click is not a word', () {
      samples.fillRange(0, samples.length, 0);
      expect(check(candidate()), text);
      samples.fillRange(0, samples.length, .05);
      samples[11500] = 1;
      expect(check(candidate()), text);
      expect(decodes, 0);
    });

    test(
        'weak dates, competing words, timing or neighboring changes fail closed',
        () {
      for (final change in [
        {'word': '[unk]'},
        {'word': 'कुल'},
        {'word': 'परसों'},
        {'conf': .96},
        {'conf': double.nan},
        {'start': 1.0},
        {'end': 1.2},
      ]) {
        expect(check(candidate(change)), text);
      }
      expect(check(original), text);
      expect(check(null), text);
      expect(check([day, ...original]), text);
      expect(check(candidate()..add(day)), text);
      for (final change in [
        {'word': 'कार'},
        {'end': .72},
        {'conf': .1}
      ]) {
        final second = candidate()..[1] = {...original[1], ...change};
        expect(check(second), text);
      }
    });
  });
}
