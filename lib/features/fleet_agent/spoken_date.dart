// Normalize speech only. The API treats a full ISO date as a calendar slot.
const _days = [
  'एक',
  'दो',
  'तीन',
  'चार',
  'पाँच',
  'छह',
  'सात',
  'आठ',
  'नौ',
  'दस',
  'ग्यारह',
  'बारह',
  'तेरह',
  'चौदह',
  'पंद्रह',
  'सोलह',
  'सत्रह',
  'अठारह',
  'उन्नीस',
  'बीस',
  'इक्कीस',
  'बाईस',
  'तेईस',
  'चौबीस',
  'पच्चीस',
  'छब्बीस',
  'सत्ताईस',
  'अट्ठाईस',
  'उनतीस',
  'तीस',
  'इकतीस',
];

final _numbers = {
  for (final (i, word) in _days.indexed) word: i + 1,
  'पांच': 5,
  'छः': 6,
  'छे': 6,
  'पन्द्रह': 15,
  'बाइस': 22,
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
  'एकतीस': 31,
};

const _months = {
  'जनवरी': 1,
  'फरवरी': 2,
  'मार्च': 3,
  'अप्रैल': 4,
  'अप्रेल': 4,
  'मई': 5,
  'जून': 6,
  'जुलाई': 7,
  'अगस्त': 8,
  'सितंबर': 9,
  'सितम्बर': 9,
  'अक्टूबर': 10,
  'अक्तूबर': 10,
  'नवंबर': 11,
  'नवम्बर': 11,
  'दिसंबर': 12,
  'दिसम्बर': 12,
};

// "ट्रिप की" can sound like "चुकी". A missing unit is not evidence
// of distance. Keep this guard independent of whether a date was recognized.
bool missingActivityUnit(String text) =>
    RegExp(r'(?:^| )कितनी (?:चुकी|की|(?:झेंप|टिप|ट्रिक) की) थी[।?]?$')
        .hasMatch(text);

/// The returned phrase is a hypothesis for a second acoustic check only.
/// Preserve the first pass date exactly and refuse extra qualifiers.
String? datedTripHypothesis(String text) {
  if (!missingActivityUnit(text)) return null;
  final match = RegExp(
          r'^मेरी गाड़ी ने (.+?) कितनी (?:चुकी|की|(?:झेंप|टिप|ट्रिक) की) थी$')
      .firstMatch(text);
  if (match == null) return null;
  final date = match[1]!;
  if (date != 'आज' && date != 'कल') {
    final words = date.split(' ');
    if (words.length != 3 || words.last != 'को') return null;
    final day = _numbers[words.first];
    final month = _months[words[1]];
    if (day == null ||
        month == null ||
        DateTime.utc(2000, month, day).month != month) {
      return null;
    }
  }
  return 'मेरी गाड़ी ने $date कितनी ट्रिप की थी';
}

const _past = {
  'था',
  'थी',
  'थे',
  'थीं',
  'चली',
  'चला',
  'चले',
  'गई',
  'गयी',
  'गया',
  'गए',
  'आया',
  'आई',
  'पहुंची',
  'पहुँची',
  'हुई',
  'हुआ',
  'हुए',
  'किया',
  'लगाए',
  'तोडी',
  'तोड़ी',
};
const _conflicts = {
  'आज',
  'कल',
  'परसों',
  'परसो',
  'नरसों',
  'सोमवार',
  'मंगलवार',
  'बुधवार',
  'गुरुवार',
  'शुक्रवार',
  'शनिवार',
  'रविवार',
  'पिछले',
  'अगले',
  'साल',
  'वर्ष',
  'तक',
  'बीच',
  'होगी',
  'होगा',
  'जाएगी',
  'जायेगी',
  'चलेगी',
  'चलेगा',
  'today',
  'yesterday',
  'tomorrow',
};
final _tokens = RegExp(r'[\p{L}\p{M}\p{N}_]+', unicode: true);
final _quoted = RegExp(r'''"[^"]*"|“[^”]*”|«[^»]*»|'[^']*'|‘[^’]*’''');
final _otherDate = RegExp(r'\d+[./-]\d+|\b\d{4}\b', unicode: true);
final _year = RegExp(r'^\d{4}$');

/// Recheck a missed day with a small vocabulary only when ordinary speech
/// recognition already found a single month and a distance question. Keep
/// competing non-date words so they cannot be forced into the nearest day.
List<String>? hindiDayVocabulary(String text) {
  final words = text.split(' ');
  final months = words.where(_months.containsKey);
  if (months.length != 1 ||
      !words.contains('किलोमीटर') ||
      !words.any(_past.contains) ||
      words.any(_conflicts.contains) ||
      words.any(_numbers.containsKey) ||
      _otherDate.hasMatch(text)) {
    return null;
  }
  return {
    ..._days,
    ...words,
    'इस',
    'उस',
    'किस',
    'पिछले',
    'अगले',
    'महीने',
    'से',
    'तक',
  }.toList();
}

/// Accept one high-confidence day adjoining the same month. Never rewrite
/// a vehicle name, a spoken number, or the rest of the user's question.
String recoverHindiDay(String text, Object? hypothesis) {
  if (hypothesis is! List || hindiDayVocabulary(text) == null) return text;
  final words = text.split(' ');
  final month = words.indexWhere(_months.containsKey);
  if (month < 1 ||
      !{'इस', 'उस', 'किस'}.contains(words[month - 1]) ||
      hypothesis.length != words.length) {
    return text;
  }
  String? day;
  for (var i = 0; i < words.length; i++) {
    final word = hypothesis[i];
    if (word is! Map) return text;
    if (i == month || i == month - 1) {
      final score = word['conf'];
      if (score is! num || !score.isFinite || score < 0.9) return text;
    }
    if (i == month - 1) {
      if (!_days.contains(word['word'])) return text;
      day = word['word'] as String;
    } else if (word['word'] != words[i]) {
      return text;
    }
  }
  words[month - 1] = day!;
  return words.join(' ');
}

typedef _TimedWord = ({
  String word,
  double start,
  double end,
  double confidence
});

List<_TimedWord>? _timedWords(Object? result, int count) {
  if (result is! List || result.length != count) return null;
  final words = <_TimedWord>[];
  for (final item in result) {
    if (item is! Map) return null;
    final word = item['word'];
    final start = item['start'];
    final end = item['end'];
    final confidence = item['conf'];
    if (word is! String ||
        confidence is! num ||
        !confidence.isFinite ||
        confidence < .85 ||
        confidence > 1 ||
        start is! num ||
        !start.isFinite ||
        start < 0 ||
        end is! num ||
        !end.isFinite ||
        end <= start ||
        (words.isNotEmpty && start < words.last.end)) {
      return null;
    }
    words.add((
      word: word,
      start: start.toDouble(),
      end: end.toDouble(),
      confidence: confidence.toDouble()
    ));
  }
  return words;
}

/// A date is never implied by the question. Only accept a second transcription
/// with one additional word in an *unassigned* interval between two anchors.
/// A clipped leading word can be part of the wake phrase, so it never qualifies.
String recheckHindiDistanceDay(
  String text,
  Object? original, {
  required Object? Function(List<String> words) decode,
  required bool Function(double start, double end) hasSignal,
}) {
  if (text != 'मेरी गाड़ी कितने किलोमीटर चली थी' &&
      text != 'मेरी गाड़ी कितने घंटे चली थी') {
    return text;
  }
  final first = _timedWords(original, 6);
  if (first == null || first.map((w) => w.word).join(' ') != text) return text;
  final left = first[1].end;
  final right = first[2].start;
  if (right - left < .12 || right - left > .60 || !hasSignal(left, right)) {
    return text;
  }

  // Use individual competing words, not a phrase grammar that expects
  // a date. The recognizer also supplies [unk] for out-of-vocabulary speech.
  final candidate = _timedWords(
      decode([
        ...text.split(' '),
        'कल',
        'आज',
        'परसों',
        'अभी',
        'अब',
        'पहले',
        'तक',
        'कब',
        'कुल',
        'चल',
        'कम',
        'कर',
        'का',
        'की',
        'को',
        'से',
        'हर',
        'दिन',
        'रोज',
        'रात',
        'सुबह',
        'साल',
        'और',
        'कहाँ',
        'राज',
        'काम',
        'पास',
      ]),
      7);
  if (candidate == null) return text;
  final day = candidate[2];
  if ((day.word != 'आज' && day.word != 'कल') ||
      day.confidence < .97 ||
      day.end - day.start < .12 ||
      day.start < left - .03 ||
      day.end > right + .03) {
    return text;
  }
  for (final (i, word) in first.indexed) {
    final other = candidate[i < 2 ? i : i + 1];
    if (word.word != other.word ||
        (word.start - other.start).abs() > .06 ||
        (word.end - other.end).abs() > .06) {
      return text;
    }
  }
  if (!hasSignal(day.start, day.end)) return text;
  return candidate.map((w) => w.word).join(' ');
}

String _fold(String s) => s
    .replaceAll('़', '')
    .replaceAll('फ़', 'फ')
    .replaceAll('ज़', 'ज')
    .replaceAllMapped(
        RegExp('[०-९]'), (m) => (m[0]!.codeUnitAt(0) - 0x966).toString());

// Some Hindi recognizers substitute a similar syllable in the date slot.
// Limit the second pass to one generic vehicle and a read-only measurement.
// No other names, dates, qualifiers or control verbs may be rewritten.
final _activityDaySlot = RegExp(
  r'^(मेरी गाड़ी (?:ने |में (?=(?:(?:कर|काल|कर्ज|कर्ज़) )?कितनी ट्रिप )|का (?:इंजन )?)?)'
  r'(?:(कर|काल|कर्ज|कर्ज़) )?'
  r'(कितने घंटे (?:चली थी|चालू था)|कितनी देर चली थी|कितनी ट्रिप की थी|कितने प्रतिशत उपयोग हुआ था|कितने किलोमीटर (?:और कितने घंटे )?चली थी|का सारांश बताओ)$',
);

// Only after a question about a completed activity. "Kal" in an unrelated
// question, future journey, or a choice of vehicle is never converted here.
String? explicitReportDay(String reply) =>
    switch (reply.trim().toLowerCase().replaceFirst(RegExp(r'[।.!]+$'), '')) {
      'आज' ||
      'आज की' ||
      'आज का' ||
      'आज की बात' ||
      'aaj' ||
      'aaj ki' ||
      'today' =>
        'आज',
      'कल' ||
      'कल की' ||
      'कल का' ||
      'कल की बात' ||
      'बीता हुआ कल' ||
      'बीते कल' ||
      'बीते कल की' ||
      'बीते कल की बात' ||
      'kal' ||
      'kal ka' ||
      'kal ki' ||
      'yesterday' =>
        'कल',
      _ => null,
    };

bool incompleteDayReply(String text) => const {
      'की',
      'का',
      'की बात',
      'बात',
      'कर',
      'काल',
      'कुल',
      'कर की बात',
      'काल की बात',
      'कुल की बात',
      'बीता हुआ',
      'क्या है',
      'कब',
      'कह',
      'क्या',
      'कहां',
      'कलम',
      'का है',
    }.contains(text.trim());

/// Fill one missing or uncertain day only from an explicit follow-up.
/// No replacement for other questions, vehicle names, yes/no or a new wake.
String? completeActivityDay(String question, String followUp) {
  final slot = _activityDaySlot.firstMatch(question);
  if (slot == null) return null;
  var day = explicitReportDay(followUp);
  if (day == null) {
    // A day and month can also complete the original question. Only carry
    // across an entire, valid answer, with no second subject or other verb.
    final date = followUp.trim().replaceFirst(RegExp(r' (?:को|की बात)$'), '');
    final suffix = slot[3]!;
    final check =
        normalizeSpokenHindiDate('$date $suffix', now: DateTime.now());
    if (!RegExp(r'^\d{4}-\d{2}-\d{2} ').hasMatch(check) ||
        check.substring(11) != suffix ||
        check == '$date $suffix') {
      return null;
    }
    day = '$date को';
  }
  return [slot[1]!.trim(), day, slot[3]].join(' ');
}

/// A locative "in my vehicle" and an agentive "my vehicle made" refer to
/// the same trip count. Retain every date, and never touch a named target.
String normalizeSpokenReport(String text, {required DateTime now}) {
  final original = normalizeSpokenHindiDate(text, now: now);
  if (RegExp(
          r'^मेरी गाड़ी में (?:आज |कल |\d{4}-\d{2}-\d{2} को )?कितनी ट्रिप की थी[।?]?$')
      .hasMatch(original)) {
    return original.replaceFirst('गाड़ी में ', 'गाड़ी ने ');
  }
  return original;
}

bool canVerifyActivityDay(String text) => _activityDaySlot.hasMatch(text);

bool dayAlignedWithFirstPass(String text, Object? words, double a, double b) {
  final slot = _activityDaySlot.firstMatch(text);
  if (slot == null ||
      words is! List ||
      words.length != text.split(' ').length ||
      !a.isFinite ||
      !b.isFinite ||
      b <= a ||
      a < 0) {
    return false;
  }
  final index = slot[1]!.trim().split(' ').length;
  final right = index + (slot.group(2) == null ? 0 : 1);
  final previous = words[index - 1], next = words[right];
  if (previous is! Map || next is! Map) return false;
  final left = previous['end'], end = next['start'];
  if (left is! num ||
      end is! num ||
      !left.isFinite ||
      !end.isFinite ||
      end - left < .10 ||
      end - left > .85 ||
      a < left - .08 ||
      b > end + .08) {
    return false;
  }
  if (slot.group(2) != null) {
    final original = words[index];
    if (original is! Map || original['word'] != slot.group(2)) return false;
    final x = original['start'], y = original['end'];
    if (x is! num ||
        y is! num ||
        !x.isFinite ||
        !y.isFinite ||
        y <= x ||
        (x - a).abs() > .10 ||
        (y - b).abs() > .10) {
      return false;
    }
  }
  return true;
}

// An unconstrained recognizer can split probability across phonetically
// similar words. Provide context for both dates and the no-date alternative,
// while preserving meaningful competitors such as "kul" (total).
List<String>? spokenActivityGrammar(String text) {
  final slot = _activityDaySlot.firstMatch(text);
  if (slot == null) return null;
  final prefix = slot[1]!.trim(), suffix = slot[3]!;
  return [
    '$prefix $suffix',
    for (final word in [
      'आज',
      'कल',
      'कुल',
      'परसों',
      'अब',
      'हर दिन',
      'कब',
      'अभी'
    ])
      '$prefix $word $suffix',
    'कल $prefix $suffix',
    'आज $prefix $suffix',
    'कर',
    'कम',
    'कार',
    'कहाँ',
    'और',
    'कौन',
    'की',
    'साल',
    'सुबह',
    'रात',
    'कलम',
    'पहले',
    'नहीं',
    'तक',
    'से',
    'दिन',
    'है',
    'चलेगी',
    'बताओ',
    'का',
    'को',
    'सभी'
  ];
}

String verifyActivityDay(String text, Object? hypothesis,
    {required bool Function(double, double) hasSignal,
    bool questionOnly = false}) {
  final match = _activityDaySlot.firstMatch(text);
  if (match == null || hypothesis is! List) return text;
  final before = [
    if (!questionOnly) ...['फ्लीट', 'एजेंट'],
    ...match[1]!.trim().split(' ')
  ];
  final after = match[3]!.split(' ');
  final start = hypothesis.length - before.length - after.length - 1;
  if (start < 0 || start > (questionOnly ? 0 : 1)) return text;
  if (start == 1 &&
      (hypothesis.first is! Map || hypothesis.first['word'] != 'हे')) {
    return text;
  }
  final items = hypothesis.skip(start).toList();
  final word = items[before.length];
  if (word is! Map || !const {'कल', 'आज'}.contains(word['word'])) return text;
  final expected = [...before, word['word'], ...after];
  var last = 0.0;
  for (final (i, entry) in items.indexed) {
    if (entry is! Map || entry['word'] != expected[i]) return text;
    final a = entry['start'], b = entry['end'], confidence = entry['conf'];
    final day = i == before.length;
    if (confidence is! num ||
        !confidence.isFinite ||
        confidence > 1 ||
        confidence < (day ? .90 : .74) ||
        a is! num ||
        b is! num ||
        !a.isFinite ||
        !b.isFinite ||
        a < last ||
        b <= a ||
        (i > 0 && a - last > .55)) {
      return text;
    }
    if (day &&
        (b - a < .12 ||
            b - a > .65 ||
            !hasSignal(a.toDouble(), b.toDouble()))) {
      return text;
    }
    last = b.toDouble();
  }
  return expected.skip(questionOnly ? 0 : 2).join(' ');
}

/// Convert one unambiguous Hindi day + month to the API's local calendar date.
/// [now] must be in the question's time zone. UTC construction below validates
/// calendar fields without converting the supplied day to another time zone.
String normalizeSpokenHindiDate(String text, {required DateTime now}) {
  final prose = text.replaceAllMapped(_quoted, (m) => ' ' * m[0]!.length);
  if (prose.contains(RegExp(r'''["“”«»'‘’]'''))) return text;
  final tokens = _tokens.allMatches(prose).toList();
  final words = tokens.map((m) => _fold(m[0]!)).toList();
  final months = [
    for (final (i, w) in words.indexed)
      if (_months.containsKey(w)) i
  ];
  if (months.length != 1 || words.any(_conflicts.contains)) return text;
  final m = months.single;
  if (m == 0) return text;
  final start = tokens[m - 1].start;
  if (text.substring(tokens[m - 1].end, tokens[m].start).trim().isNotEmpty ||
      (start > 0 && '-/.'.contains(text[start - 1]))) {
    return text;
  }
  final dayWord = words[m - 1];
  final day = _numbers[dayWord] ??
      (dayWord == 'पहली' ? 1 : null) ??
      (dayWord.length <= 2 ? int.tryParse(dayWord) : null);
  if (day == null || day < 1 || day > 31) return text;
  final month = _months[words[m]]!;
  if (m >= 2) {
    final before = words[m - 2];
    if (_numbers.containsKey(before) ||
        int.tryParse(before) != null ||
        const {'से', 'और', 'या', 'नंबर', 'नम्बर'}.contains(before)) {
      return text;
    }
  }

  int? year;
  var end = tokens[m].end;
  if (m + 1 < words.length) {
    final next = words[m + 1];
    if (_year.hasMatch(next)) {
      year = int.parse(next);
      end = tokens[m + 1].end;
    } else if (next == 'दो' && m + 3 < words.length && words[m + 2] == 'हजार') {
      final suffix = _numbers[words[m + 3]];
      if (suffix == null ||
          !RegExp(r'^दो\s+हजार\s+[\p{L}\p{M}]+$', unicode: true).hasMatch(
              _fold(text.substring(tokens[m + 1].start, tokens[m + 3].end)))) {
        return text;
      }
      year = 2000 + suffix;
      end = tokens[m + 3].end;
    } else if (_numbers.containsKey(next) ||
        RegExp(r'^\d').hasMatch(next) ||
        const {'सन', 'सन्', 'सौ', 'हजार', 'से'}.contains(next)) {
      return text; // An incomplete year is not a missing year.
    }
    if (year != null &&
        !RegExp(r'^\s*,?\s*$')
            .hasMatch(text.substring(tokens[m].end, tokens[m + 1].start))) {
      return text;
    }
  }
  if (_otherDate.hasMatch(_fold(prose.replaceRange(start, end, ' ')))) {
    return text;
  }
  if (year == null && !words.any(_past.contains)) return text;
  final today = DateTime.utc(now.year, now.month, now.day);
  // Feb 29 can be eight years apart across a non-leap century.
  final oldest = year ?? today.year - 8;
  for (var y = year ?? today.year; y >= oldest && y >= 1970; y--) {
    final date = DateTime.utc(y, month, day);
    if (date.month == month && date.day == day && !date.isAfter(today)) {
      final iso = date.toIso8601String().substring(0, 10);
      return text.replaceRange(start, end, iso);
    }
  }
  return text;
}
