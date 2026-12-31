import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';

import 'spoken_date.dart';

typedef _Handle = Pointer<Void>;

/// Synchronous Vosk calls run only on the speech worker isolate.
class HindiRecognizer {
  static const _rate = 16000;
  static const _padding = _rate ~/ 5;
  static final _choices = [
    'हाँ',
    'जी हाँ',
    'नहीं',
    'जी नहीं',
    for (final prefix in ['', 'विकल्प ', 'नंबर '])
      for (final word in ['एक', 'दो', 'तीन', 'चार', 'पाँच', 'पांच'])
        '$prefix$word',
  ];
  // A keyword-only grammar for the Hindi pronunciation. Keep [unk] and
  // confusable words so unrelated speech isn't forced into the wake phrase.
  // Homophones split the posterior across spellings. Give the acoustic
  // model just one spelling to score for the target pronunciation.
  static const _wakeGrammar = [
    'फ्लीट एजेंट',
    'हे फ्लीट एजेंट',
    'फ्लाइट एजेंट',
    'फ्लैट',
    'फील्ड',
    'फीस',
    'फ्री',
    'फिट',
    'प्रीत',
    'प्लीज',
    'स्पीड',
    'सीट',
    'स्ट्रीट',
    'इंजन',
    'अर्जेंट',
    'पेमेंट',
  ];
  static final _lib = DynamicLibrary.open('libvosk.so');
  static final _setLogLevel =
      _lib.lookupFunction<Void Function(Int32), void Function(int)>(
          'vosk_set_log_level');
  static final _load = _lib.lookupFunction<_Handle Function(Pointer<Utf8>),
      _Handle Function(Pointer<Utf8>)>('vosk_model_new');
  static final _release =
      _lib.lookupFunction<Void Function(_Handle), void Function(_Handle)>(
          'vosk_model_free');
  static final _create = _lib.lookupFunction<_Handle Function(_Handle, Float),
      _Handle Function(_Handle, double)>('vosk_recognizer_new');
  static final _createWithGrammar = _lib.lookupFunction<
      _Handle Function(_Handle, Float, Pointer<Utf8>),
      _Handle Function(
          _Handle, double, Pointer<Utf8>)>('vosk_recognizer_new_grm');
  static final _setWords = _lib.lookupFunction<Void Function(_Handle, Int32),
      void Function(_Handle, int)>('vosk_recognizer_set_words');
  static final _free =
      _lib.lookupFunction<Void Function(_Handle), void Function(_Handle)>(
          'vosk_recognizer_free');
  static final _accept = _lib.lookupFunction<
      Int32 Function(_Handle, Pointer<Int16>, Int32),
      int Function(
          _Handle, Pointer<Int16>, int)>('vosk_recognizer_accept_waveform_s');
  static final _result = _lib.lookupFunction<Pointer<Utf8> Function(_Handle),
      Pointer<Utf8> Function(_Handle)>('vosk_recognizer_final_result');

  _Handle _model = nullptr;

  HindiRecognizer(String directory) {
    _setLogLevel(-1);
    final path = '$directory/vosk-model-small-hi-0.22'.toNativeUtf8();
    try {
      _model = _load(path);
      if (_model == nullptr) throw StateError('Hindi model unavailable');
    } finally {
      malloc.free(path);
    }
  }

  _Handle _constrained(List<String> words) {
    // Leave an explicit out-of-grammar route for unrelated sounds or words.
    final grammar = jsonEncode([...words, '[unk]']).toNativeUtf8();
    try {
      return _createWithGrammar(_model, _rate.toDouble(), grammar);
    } finally {
      malloc.free(grammar);
    }
  }

  static bool _confidentChoice(String text, dynamic words) {
    if (!_choices.contains(text) || words is! List) return false;
    final expected = text.split(' ');
    if (words.length != expected.length) return false;
    for (var i = 0; i < words.length; i++) {
      final entry = words[i];
      if (entry is! Map || entry['word'] != expected[i]) return false;
      final confidence = entry['conf'];
      if (confidence is! num || !confidence.isFinite || confidence < 0.85) {
        return false;
      }
    }
    return true;
  }

  /// Only the precise pair is a match. Return its end in unpadded samples.
  /// The wake recognizer never runs the general transcription model.
  int? wakeEnd(Float32List audio) {
    if (audio.length < _rate * 0.4) return null;
    final prefix = audio.length <= 3 * _rate
        ? audio
        : Float32List.sublistView(audio, 0, 3 * _rate);
    final words = _decode(prefix, _wakeGrammar)['result'];
    return matchWakeEnd(words, prefix.length);
  }

  static int? matchWakeEnd(Object? words, int sampleCount) {
    if (words is! List) return null;
    for (var i = 1; i < words.length; i++) {
      final fleet = words[i - 1];
      final agent = words[i];
      if (fleet is! Map ||
          agent is! Map ||
          fleet['word'] != 'फ्लीट' ||
          agent['word'] != 'एजेंट') {
        continue;
      }
      if ([fleet, agent].any((word) {
        final confidence = word['conf'];
        return confidence is! num || !confidence.isFinite || confidence < 0.85;
      })) {
        continue;
      }
      final start = fleet['start'];
      final end = agent['end'];
      if (start is! num ||
          end is! num ||
          !start.isFinite ||
          !end.isFinite ||
          end - start < 0.38 ||
          end - start > 2.1) {
        continue;
      }
      return ((end * _rate).round() - _padding).clamp(0, sampleCount);
    }
    return null;
  }

  // The normal question decoder can lose the first syllable after a wake.
  // Require the actual day between the wake and the possessive, with both
  // anchors present in the same recording. Never assume yesterday by default.
  String restoreOpeningDay(String text, Float32List wakeAudio) {
    final probeDay = canVerifyActivityDay(text);
    final incomplete = needsActivityCheck(text);
    if (wakeAudio.isEmpty ||
        (!probeDay && !canRecoverOpeningDay(text) && !incomplete)) {
      return text;
    }
    // Score the whole five-word phrase. The date is short and competes
    // with similar sounding words. All four anchors must remain strong.
    final words = _decode(wakeAudio, [
      ..._wakeGrammar,
      'आज',
      'कल',
      'मेरी',
      'गाड़ी',
      'कहाँ',
      'कितने',
      'कितना',
      'कितनी',
      'कुल',
      'हर',
      'दिन',
      'कब',
      'चल',
      'किलोमीटर',
      'घंटे',
      'प्रतिशत',
      'उपयोग',
      'सारांश',
      'ट्रिप',
      'बताओ',
      'हुआ',
      'हुई',
      'था',
      'थी',
      'चली',
      'है',
      'नहीं',
      'हाँ',
      'कम',
      'का',
      'कर',
      'अब',
      'अभी',
      'तक',
      'कौन',
      'परसों',
      'क्या',
      'कहानी',
      'और',
      'साल',
      'पहले',
      'आजकल',
      'कभी',
      'को',
      'की',
      'के',
      'से',
      'ने',
      'बार',
      'यार',
      'देर',
      'इंजन',
      'चालू',
      'कलम',
      'रोज',
      'रात',
      'सुबह',
    ])['result'];
    if (probeDay) {
      final checked = verifyActivityDay(text, words,
          hasSignal: (a, b) => hasDaySignal(wakeAudio, a, b));
      if (checked != text) return checked;
    }
    if (incomplete) {
      return recheckActivity(text, words,
          hasSignal: (a, b) => hasDaySignal(wakeAudio, a, b));
    }
    return recoverOpeningDay(text, words,
        hasSignal: (a, b) => hasDaySignal(wakeAudio, a, b));
  }

  // A blended "ने कल" can look like a verb, and "ट्रिप" is an English
  // loanword. Re-score the full recording only for an incomplete past-tense
  // question. Never infer the report from the garbled words themselves.
  static final _incompleteTrip = RegExp(
    r'^मेरी गाड़ी (?:लेकर|ले कर|ने कर|ने|में) कितनी (?:चुकी|(?:झेंप|ट्रिप|ट्रिप्स|ट्रिक|टिप|ट्रीप) की|की) थी$',
  );

  static const _tripQuestions = [
    'मेरी गाड़ी ने कल कितनी ट्रिप की थी',
    'मेरी गाड़ी ने आज कितनी ट्रिप की थी',
    'मेरी गाड़ी ने कितनी ट्रिप की थी',
    'मेरी गाड़ी लेकर कितनी दूर गई थी',
    'मेरी गाड़ी कितनी देर चली थी',
    'मेरी गाड़ी ने कितनी दूरी तय की थी',
    'मेरी गाड़ी में कितनी ट्रिप की थी',
    'कितनी चुकी थी',
    'कितनी झेंप की थी',
    'कितनी देर',
    'कितना समय',
    'कितने किलोमीटर',
    'कुल',
    'कलम',
    'कब',
    'कर',
    'परसों',
    'नहीं',
    'पहले',
    'कहाँ',
    'कौन',
    'टिप',
    'ट्रिक',
    'किसने',
    'चलेगी',
    'करेगी',
    'तक',
    'से',
    'और',
    'रात',
    'दिन',
    'अभी',
    'बार',
    'कितना',
    'सुबह',
    'किस',
    'एक',
    'दो'
  ];

  static String verifyTripQuestion(String original, Object? words,
      {required bool Function(double, double) hasSignal}) {
    final dated = datedTripHypothesis(original);
    if ((dated == null && !_incompleteTrip.hasMatch(original)) ||
        words is! List ||
        words.length != (dated?.split(' ').length ?? 8) ||
        words.any((w) => w is! Map)) {
      return original;
    }
    final candidate = words.map((w) => w['word']).join(' ');
    if (dated != null
        ? candidate != dated
        : !RegExp(r'^मेरी गाड़ी ने (?:आज|कल) कितनी ट्रिप की थी$')
            .hasMatch(candidate)) {
      return original;
    }
    var last = 0.0;
    for (final (i, w) in words.indexed) {
      final a = w['start'], b = w['end'], score = w['conf'];
      // Require signal for both the date and trip unit, including the
      // month when a complete Hindi calendar date was spoken.
      final key =
          i == 3 || (words.length == 10 && i == 4) || i == words.length - 3;
      if (a is! num ||
          b is! num ||
          score is! num ||
          !a.isFinite ||
          !b.isFinite ||
          !score.isFinite ||
          score > 1 ||
          score < (key ? .86 : .70) ||
          a < last ||
          b <= a ||
          (i > 0 && a - last > .5) ||
          (key &&
              (b - a < .12 ||
                  b - a > .85 ||
                  !hasSignal(a.toDouble(), b.toDouble())))) {
        return original;
      }
      last = b.toDouble();
    }
    return candidate;
  }

  static bool needsActivityCheck(String text) =>
      RegExp(r'^मेरी गाड़ी (?:ने )?(?:(?:कल|आज) )?कितनी की थी$')
          .hasMatch(text) ||
      RegExp(r'^मेरी गाड़ी (?:का )?काल का सारांश बताओ$').hasMatch(text);

  // A dropped measurement must never cause the distance tool to answer a
  // trip count. Require the exact entire utterance on the second pass.
  static String recheckActivity(String text, Object? words,
      {required bool Function(double, double) hasSignal}) {
    if (!needsActivityCheck(text) || words is! List || words.length < 6) {
      return text;
    }
    final trip = text.endsWith('कितनी की थी');
    final candidate = trip
        ? text.replaceFirst('कितनी की', 'कितनी ट्रिप की')
        : text.replaceFirst('काल', 'कल');
    final tokens = ['फ्लीट', 'एजेंट', ...candidate.split(' ')];
    final start = words.length - tokens.length;
    if (start < 0 || start > 1) return text;
    for (var i = 0; i < tokens.length; i++) {
      final w = words[i + start];
      if (w is! Map || w['word'] != tokens[i]) return text;
      final score = w['conf'];
      final key = tokens[i] == (trip ? 'ट्रिप' : 'कल');
      if (score is! num ||
          !score.isFinite ||
          score > 1 ||
          score < (key ? .93 : .75)) {
        return text;
      }
      if (key) {
        final a = w['start'], b = w['end'];
        if (a is! num ||
            b is! num ||
            b - a < .12 ||
            b - a > .8 ||
            !hasSignal(a.toDouble(), b.toDouble())) {
          return text;
        }
      }
    }
    return candidate;
  }

  static bool canRecoverOpeningDay(String text) {
    return RegExp(
                r'^मेरी गाड़ी (?:का |ने )?(?:कितने किलोमीटर|कितने घंटे|कितनी देर|कितने प्रतिशत|कितना उपयोग|कितनी ट्रिप|सारांश)(?: |$)')
            .hasMatch(text) &&
        !RegExp(r'(?:^| )(?:आज|कल|कुल|हर|कब|परसों|दिन|इस|पिछले|अभी|तक|चलेगी|होगी|होगा|साल|कौन|सप्ताह|महीने)(?: |$)')
            .hasMatch(text) &&
        !RegExp(r'[0-9०-९]').hasMatch(text) &&
        hindiDayVocabulary(text) == null;
  }

  static String recoverOpeningDay(String text, Object? words,
      {required bool Function(double, double) hasSignal}) {
    if (words is! List || !canRecoverOpeningDay(text) || words.length < 5) {
      return text;
    }
    for (var i = 0; i <= words.length - 5; i++) {
      final segment = words.sublist(i, i + 5);
      if (segment.any((x) => x is! Map)) continue;
      final afterVehicle =
          segment[2]['word'] == 'मेरी' && segment[3]['word'] == 'गाड़ी';
      final dayIndex = afterVehicle ? 4 : 2;
      final day = segment[dayIndex]['word'];
      if (day != 'कल' && day != 'आज') continue;
      final expected = afterVehicle
          ? 'फ्लीट एजेंट मेरी गाड़ी $day'
          : 'फ्लीट एजेंट $day मेरी गाड़ी';
      if (segment.map((x) => x['word']).join(' ') != expected) {
        continue;
      }
      if (afterVehicle &&
          (!text.startsWith('मेरी गाड़ी कितने घंटे ') ||
              i + 5 >= words.length ||
              words[i + 5] is! Map ||
              words[i + 5]['word'] != 'कितने')) {
        continue;
      }
      var prev = -1.0;
      for (var j = 0; j < segment.length; j++) {
        final entry = segment[j];
        final start = entry['start'], end = entry['end'], score = entry['conf'];
        if (score is! num ||
            !score.isFinite ||
            score > 1 ||
            score < (j == dayIndex ? (afterVehicle ? .95 : .78) : .85) ||
            start is! num ||
            end is! num ||
            !start.isFinite ||
            !end.isFinite ||
            start < 0 ||
            start < prev ||
            end <= start ||
            (j > 0 && start - prev > .5)) {
          return text;
        }
        prev = end.toDouble();
      }
      final a = (segment[dayIndex]['start'] as num).toDouble();
      final b = (segment[dayIndex]['end'] as num).toDouble();
      if (b - a < .12 || b - a > .65 || !hasSignal(a, b)) return text;
      return '$day $text';
    }
    return text;
  }

  // Keep alternate words and [unk] so a response is never forced into a
  // calendar day. Only used when the preceding turn explicitly asks for one.
  static const _dayResponses = [
    'आज',
    'कल',
    'आज की',
    'कल की',
    'आज का',
    'कल का',
    'आज की बात',
    'कल की बात',
    'बीता हुआ कल',
    'बीते कल की बात',
    'कुल',
    'परसों',
    'आजकल',
    'की बात',
    'की',
    'बात',
    'कब',
    'किस',
    'कर',
    'हाँ',
    'नहीं',
    'कम',
    'रात',
    'पहले',
    'कलम',
    'गाड़ी',
    'कितने',
    'कहाँ',
    'नंबर',
    'अब',
    'और',
    'सुबह',
    'महीने',
    'दिन',
    'को',
    'था',
    'थी'
  ];

  String? recognizeDayReply(Float32List samples,
      {bool requireTrailingPause = false}) {
    if (samples.isEmpty) return null;
    final words = _decode(samples, _dayResponses)['result'];

    return verifiedDayReply(words,
        hasSignal: (a, b) => hasDaySignal(samples, a, b),
        audioEnd:
            requireTrailingPause ? (samples.length + _padding) / _rate : null);
  }

  static String? verifiedDayReply(
    Object? words, {
    required bool Function(double, double) hasSignal,
    double? audioEnd,
  }) {
    if (words is! List ||
        words.isEmpty ||
        words.length > 4 ||
        words.any((w) => w is! Map || w['word'] is! String)) {
      return null;
    }
    final text = words.map((w) => w['word']).join(' ');
    if (explicitReportDay(text) == null) return null;
    // A short initial word can share probability with silence even though
    // the complete following phrase is clear. Require both suffix words
    // and uninterrupted timing before using the phrase-level threshold.
    final anchored = words.length == 3 &&
        text.endsWith(' की बात') &&
        words.skip(1).every((w) => w['conf'] is num && w['conf'] >= .95);
    var last = 0.0;
    for (final w in words) {
      final a = w['start'], b = w['end'], score = w['conf'];
      final key = w['word'] == 'आज' || w['word'] == 'कल';
      if (a is! num ||
          b is! num ||
          score is! num ||
          !a.isFinite ||
          !b.isFinite ||
          !score.isFinite ||
          score > 1 ||
          score <
              (words.length == 1
                  ? .91
                  : key
                      ? (anchored ? .70 : .82)
                      : .7) ||
          a < last ||
          b <= a ||
          (last > 0 && a - last > (anchored ? .18 : .45)) ||
          (key &&
              (b - a < .12 ||
                  b - a > .85 ||
                  !hasSignal(a.toDouble(), b.toDouble())))) {
        return null;
      }
      last = b.toDouble();
    }
    if (audioEnd != null && (!audioEnd.isFinite || audioEnd - last < .45)) {
      return null;
    }
    return text;
  }

  String recognize(Float32List samples, {bool choices = false}) {
    if (samples.isEmpty) return '';
    final selection = choices && samples.length < 1.6 * _rate;
    // Competing words keep short background sounds from forcing an answer.
    final json = _decode(
        samples,
        selection
            ? [..._choices, 'है', 'हूँ', 'हा', 'ना', 'जी', 'कहाँ', 'हाँ नहीं']
            : null);
    final text = (json['text'] as String? ?? '').trim();
    if (selection && !_confidentChoice(text, json['result'])) return '';
    final vocabulary = hindiDayVocabulary(text);
    if (vocabulary != null) {
      return recoverHindiDay(text, _decode(samples, vocabulary)['result']);
    }
    if (choices) return text;
    if (const {'की बात', 'कर की बात', 'काल की बात'}.contains(text) &&
        samples.length < 2 * _rate) {
      final reply = _decode(samples, [
        'कल',
        'आज',
        'काल',
        'कर',
        'कुल',
        'कम',
        'परसों',
        'अब',
        'की',
        'बात',
        'नहीं',
        'किस',
        'कब',
        'पहले',
        'दिन',
        'का',
        'कलम',
        'रात',
        'कीमत'
      ])['result'];
      return recoverShortDay(text, reply,
          hasSignal: (a, b) => hasDaySignal(samples, a, b));
    }
    final dated = datedTripHypothesis(text);
    if (samples.length <= 7 * _rate &&
        (dated != null || _incompleteTrip.hasMatch(text))) {
      final alternatives = dated == null
          ? _tripQuestions
          : [
              ..._tripQuestions,
              dated,
              text,
              'कितनी दूरी तय की थी',
              'कितनी बार चली थी',
              'कितनी देर चली थी',
              'कितनी चल चुकी थी',
              'कितनी की थी',
              'कितनी छुट्टी थी'
            ];
      final trips = verifyTripQuestion(
          text, _decode(samples, alternatives)['result'],
          hasSignal: (a, b) => hasDaySignal(samples, a, b));
      if (trips != text) return trips;
    }
    // Score the question itself, independent of where the detector
    // placed the wake boundary. Missing words require a genuine gap in
    // the first pass. The recognizer must agree on every other token.
    final grammar = spokenActivityGrammar(text);
    if (grammar != null && samples.length <= 7 * _rate) {
      final first = json['result'];
      final candidate = _decode(samples, grammar)['result'];
      final checked = verifyActivityDay(text, candidate,
          questionOnly: true,
          hasSignal: (a, b) =>
              hasDaySignal(samples, a, b) &&
              dayAlignedWithFirstPass(text, first, a, b));
      if (checked != text) return checked;
    }
    return recheckHindiDistanceDay(
      text,
      json['result'],
      decode: (words) => _decode(samples, words)['result'],
      hasSignal: (start, end) => hasDaySignal(samples, start, end),
    );
  }

  static String recoverShortDay(String original, Object? hypothesis,
      {required bool Function(double, double) hasSignal}) {
    if (hypothesis is! List ||
        hypothesis.length != 3 ||
        hypothesis.any((word) => word is! Map)) {
      return original;
    }
    final day = hypothesis.first['word'];
    if ((day != 'कल' && day != 'आज') ||
        hypothesis[1]['word'] != 'की' ||
        hypothesis[2]['word'] != 'बात') {
      return original;
    }
    var last = 0.0;
    for (final (i, word) in hypothesis.indexed) {
      final a = word['start'], b = word['end'], score = word['conf'];
      if (a is! num ||
          b is! num ||
          !a.isFinite ||
          !b.isFinite ||
          a < last ||
          a - last > .85 ||
          b - a < .1 ||
          b - a > .7 ||
          score is! num ||
          !score.isFinite ||
          score < .87 ||
          score > 1 ||
          (i == 0 && !hasSignal(a.toDouble(), b.toDouble()))) {
        return original;
      }
      last = b.toDouble();
    }
    return '$day की बात';
  }

  // Vosk timestamps include _padding. Ignore 20 ms at each word boundary
  // and require at least 80 ms of sustained audio, not a pause or a click.
  static bool hasDaySignal(Float32List samples, double start, double end) {
    if (!start.isFinite || !end.isFinite) return false;
    const frame = _rate ~/ 50;
    final from = (start * _rate).round() - _padding;
    final until = (end * _rate).round() - _padding;
    if (from < 0 || until > samples.length) return false;
    var consecutive = 0;
    for (var i = from + frame; i + frame <= until - frame; i += frame) {
      var sum = 0.0;
      var squares = 0.0;
      for (var j = i; j < i + frame; j++) {
        final sample = samples[j];
        sum += sample;
        squares += sample * sample;
      }
      final mean = sum / frame;
      final variance = squares / frame - mean * mean;
      consecutive = variance >= 0.003 * 0.003 ? consecutive + 1 : 0;
      if (consecutive >= 4) return true;
    }
    return false;
  }

  Map<String, dynamic> _decode(Float32List samples, List<String>? grammar) {
    if (_model == nullptr) throw StateError('Hindi model closed');
    final recognizer = grammar != null
        ? _constrained(grammar)
        : _create(_model, _rate.toDouble());
    if (recognizer == nullptr) {
      throw StateError('Cannot start Hindi recognition');
    }
    try {
      // Preserve first-pass timestamps for alignment with a possible recheck.
      _setWords(recognizer, 1);
      // Restore 200 ms of silence at both VAD boundaries so short answers
      // have enough context when the acoustic model starts and flushes.
      final count = samples.length + 2 * _padding;
      final pcm = calloc<Int16>(count);
      try {
        final data = pcm.asTypedList(count);
        for (var i = 0; i < samples.length; i++) {
          data[i + _padding] = (samples[i].clamp(-1.0, 1.0) * 32767).round();
        }
        if (_accept(recognizer, pcm, count) < 0) {
          throw StateError('Hindi recognition failed');
        }
      } finally {
        calloc.free(pcm);
      }
      final result = _result(recognizer);
      if (result == nullptr) return const {};
      return jsonDecode(result.toDartString()) as Map<String, dynamic>;
    } finally {
      _free(recognizer);
    }
  }

  void dispose() {
    if (_model != nullptr) _release(_model);
    _model = nullptr;
  }
}
