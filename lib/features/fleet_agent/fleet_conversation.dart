import 'fleet_agent_api.dart';

/// A local navigation request only. Never derive an action from server text,
/// a partial match, a vehicle label or a yes/no response.
enum FleetControl { immobilize, restore }

FleetControl? fleetControlIntent(String input) {
  final q = input
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceFirst(RegExp(r'[.!।]+$'), '');
  const car =
      r'(?:(?:meri |mere )?(?:gaadi|gadi|car)|(?:मेरी |मेरे )?(?:गाड़ी|गाडी|कार))';
  const fuel = r'(?:fuel lock|फ्यूल लॉक|फ्यूल लाक|फ्युल लॉक)';
  if (RegExp('^$car (?:(?:ko|को) )?(?:band kar do|band karo|बंद कर दो|बन्द कर दो|बंद करो)\$')
          .hasMatch(q) ||
      RegExp(r'^immobili[zs]e (?:my |the )?(?:car|vehicle)$').hasMatch(q)) {
    return FleetControl.immobilize;
  }
  if (RegExp('^(?:$car (?:ka |का )?)?$fuel (?:khol do|kholo|खोल दो|खोलो)\$')
          .hasMatch(q) ||
      RegExp(r'^(?:restore (?:my |the )?(?:vehicle|car|fuel supply)|unlock (?:my |the )?fuel lock)$')
          .hasMatch(q)) {
    return FleetControl.restore;
  }
  return null;
}

// Ordinary single-vehicle questions already return an answer. A lone choice
// means the server still needs confirmation (e.g. an unclear name or place).
// Never redeem that token without a user's explicit response.
String? confirmationQuestion(FleetReply? reply) {
  if (reply == null ||
      reply.kind != 'clarify' ||
      reply.contextToken == null ||
      reply.choices.length != 1) {
    return null;
  }
  final name = _withoutCoordinates(reply.choices.single.label);
  if (name == null) return null;
  return switch (reply.language.split('-').first) {
    'hi' => 'क्या आप $name के बारे में पूछ रहे हैं?',
    'en' => 'Did you mean $name?',
    _ => null,
  };
}

bool? confirmationAnswer(String text) {
  final word = text.trim().toLowerCase().replaceFirst(RegExp(r'[.!?।,]+$'), '');
  return switch (word) {
    'yes' || 'हाँ' || 'हां' || 'जी हाँ' || 'जी हां' => true,
    'no' || 'नहीं' || 'नही' || 'जी नहीं' => false,
    _ => null,
  };
}

// Only an exact spoken selection (never a substring of a plate or of a
// question) may redeem a single-use token.
int? spokenChoice(String text, List<FleetChoice> choices) {
  final value = text
      .trim()
      .toLowerCase()
      .replaceFirst(RegExp(r'[\s.!?।,]+$'), '')
      .replaceFirst(RegExp(r'^(?:option|number|नंबर|विकल्प|ऑप्शन)\s+'), '');
  const numbers = [
    {
      '1',
      '१',
      'one',
      'first',
      'एक',
      'पहली',
      'पहला',
      'ek',
      'uno',
      'un',
      'eins',
      'এক'
    },
    {
      '2',
      '२',
      'two',
      'second',
      'दो',
      'दूसरी',
      'दूसरा',
      'do',
      'dos',
      'deux',
      'zwei',
      'দুই'
    },
    {
      '3',
      '३',
      'three',
      'third',
      'तीन',
      'तीसरी',
      'तीसरा',
      'teen',
      'tres',
      'trois',
      'drei',
      'তিন'
    },
    {
      '4',
      '४',
      'four',
      'fourth',
      'चार',
      'चौथी',
      'चौथा',
      'char',
      'cuatro',
      'quatre',
      'vier',
      'চার'
    },
    {
      '5',
      '५',
      'five',
      'fifth',
      'पाँच',
      'पांच',
      'पाँचवीं',
      'पाँचवाँ',
      'panch',
      'cinco',
      'cinq',
      'fünf',
      'পাঁচ'
    },
  ];
  final index = numbers.indexWhere((names) => names.contains(value));
  return index >= 0 && index < choices.length ? index : null;
}

String questionWithoutWake(String text) => text
    .trim()
    .replaceFirst(
      RegExp(
        r'^(?:(?:hey|hi|हे|हेलो)[\s,]+)?(?:(?:fleet|फ्लीट|फ्लिट|फ़्लीट)[\s-]*)?(?:agent|एजेंट|एजेन्ट|एजंट)(?:[\s,.:!?।-]+|$)',
        caseSensitive: false,
      ),
      '',
    )
    .trim();

String failureMessage(FleetFailure reason, bool hindi) => switch (reason) {
      FleetFailure.disabled => hindi
          ? 'Fleet Agent उपलब्ध नहीं है। अपने एडमिन से AI API और खाते की अनुमति जाँचने को कहें।'
          : 'Fleet Agent is unavailable. Ask your administrator to check the AI API and your account access.',
      FleetFailure.busy => hindi
          ? 'Fleet Agent की AI API या सर्वर अभी जवाब नहीं दे रहा है। थोड़ी देर बाद फिर पूछें।'
          : 'The Fleet Agent server or AI API is temporarily unavailable. Try again shortly.',
      FleetFailure.session => hindi
          ? 'आपके खाते या इस विकल्प की पुष्टि नहीं हुई। फिर से साइन इन करके नया सवाल पूछें।'
          : 'Your session or selection could not be verified. Sign in directly and ask again.',
      FleetFailure.network => hindi
          ? 'Fleet Agent के सर्वर से संपर्क नहीं हुआ। अपना इंटरनेट कनेक्शन जाँचकर फिर पूछें।'
          : 'Could not reach Fleet Agent. Check your network connection and try again.',
      FleetFailure.quota => hindi
          ? 'कृपया एक मिनट बाद फिर पूछें।'
          : 'Too many questions. Please wait a minute.',
      FleetFailure.invalid => hindi
          ? 'कृपया छोटा और साफ़ सवाल पूछें।'
          : 'Please ask a shorter question.',
      FleetFailure.unknown => hindi
          ? 'Fleet Agent का जवाब पढ़ा नहीं जा सका।'
          : 'Could not read the Fleet Agent response.',
    };

String speechFor(FleetReply reply,
    {bool voiceQuestion = false, bool continuing = true}) {
  if (reply.kind == 'clarify' &&
      reply.language.startsWith('hi') &&
      reply.choices.isEmpty) {
    if (reply.contextToken == null &&
        (reply.message.contains('साफ़ लिखेंगे') ||
            reply.message == 'किसी एक गाड़ी के बारे में फिर से पूछेंगे?')) {
      if (!continuing) return 'कृपया गाड़ी का पूरा सवाल फिर से पूछें।';
      final heard = voiceQuestion ? 'जी, आपकी आवाज़ आ रही है। ' : '';
      return '$heardगाड़ी का सवाल बोलिए, जैसे, मेरी गाड़ी कहाँ है?';
    }
    return reply.message.replaceAll('लिखें', 'बोलें');
  }
  if (reply.choices.isEmpty) return _spokenAnswer(reply);
  final confirm = confirmationQuestion(reply);
  if (confirm != null) return confirm;
  final labels =
      reply.choices.map((choice) => _withoutCoordinates(choice.label));
  if (labels.contains(null)) {
    return reply.language.startsWith('hi')
        ? 'कृपया स्क्रीन पर दिख रहे विकल्पों में से चुनें।'
        : 'Please choose an option on the screen.';
  }
  final numbers =
      labels.indexed.map((entry) => '${entry.$1 + 1}. ${entry.$2}.');
  final hint = switch (reply.language.split('-').first) {
    'hi' => 'विकल्प का नंबर बोलें।',
    'en' => 'Say the option number.',
    _ => '',
  };
  return [reply.message, ...numbers, hint].join(' ');
}

// The previous API sent unformatted calendar days and sometimes a GPS pair
// instead of a resolved address. Only adapt playback, never the displayed text.
final _coordinates = RegExp(
  r'(?<![\p{L}\p{N}_])(?:lat(?:itude)?\s*[:=]?\s*)?[+-]?\p{Nd}{1,2}\.\p{Nd}+°?(?:\s*[NS]\b)?'
  r'(?:\s*[,;/]\s*|\s+)(?:(?:lon(?:gitude)?|lng)\s*[:=]?\s*)?[+-]?\p{Nd}{1,3}\.\p{Nd}+°?(?:\s*[EW]\b)?(?![\p{L}\p{N}_])',
  caseSensitive: false,
  unicode: true,
);
final _emptyAddress = RegExp(
  r'(?:^|near\s+|at\s+|(?:location|coordinates?|पता|लोकेशन)\s*[:=]?\s*|पर\s+|,\s*(?=\x00\s*(?:के पास|ke paas)))'
  r'\x00\s*(?:[.।]|$|at\s|के पास|पर\s|ke paas)',
  caseSensitive: false,
);
final _day = RegExp(
  r'(?<![\p{L}\p{N}_/-])(?:(\d{4})-(\d{2})-(\d{2})|(\d{1,2})([/-])(\d{1,2})\5(\d{4}))(?![\p{L}\p{N}_/-])',
  unicode: true,
);
final _metric = RegExp(
  r'(?<![\p{L}\p{N}_./-])((?:\d{1,3}(?:,\d{2}){0,3},\d{3}|\d{1,12})(?:\.\d+)?)\s*'
  r'(km/h|kmph|kph|km|kilomet(?:er|re)s?|किमी/घंटा|किमी|किलोमीटर|minutes?|mins?|मिनट|hours?|hrs?|घंटा|घंटे|seconds?|secs?|सेकंड|%|प्रतिशत)(?![\p{L}\p{M}\p{N}_/])',
  unicode: true,
  caseSensitive: false,
);

String _sayDay(Match match, bool hindi) {
  final year = int.parse(match[1] ?? match[7]!);
  final month = int.parse(match[2] ?? match[6]!);
  final day = int.parse(match[3] ?? match[4]!);
  final date = DateTime.utc(year, month, day);
  if (date.year != year || date.month != month || date.day != day) {
    return match[0]!;
  }
  final names = hindi
      ? 'जनवरी फरवरी मार्च अप्रैल मई जून जुलाई अगस्त सितंबर अक्टूबर नवंबर दिसंबर'
      : 'January February March April May June July August September October November December';
  return '$day ${names.split(' ')[month - 1]} $year';
}

String _sayMetric(Match match, bool hindi) {
  // Round from the decimal digits, avoiding binary rounding at e.g. 1.005.
  final parts = match[1]!.replaceAll(',', '').split('.');
  final fraction = parts.length == 1 ? '000' : parts.last.padRight(3, '0');
  final hundredths = int.parse(parts.first) * 100 +
      int.parse(fraction.substring(0, 2)) +
      (fraction[2].compareTo('5') >= 0 ? 1 : 0);
  final whole = hundredths ~/ 100;
  final tail = (hundredths % 100)
      .toString()
      .padLeft(2, '0')
      .replaceFirst(RegExp(r'0+$'), '');
  final number = tail.isEmpty ? '$whole' : '$whole.$tail';
  final singular = hundredths == 100;
  final unit = switch (match[2]!.toLowerCase()) {
    'km/h' || 'kmph' || 'kph' || 'किमी/घंटा' => hindi
        ? 'किलोमीटर प्रति घंटा'
        : (singular ? 'kilometer per hour' : 'kilometers per hour'),
    '%' || 'प्रतिशत' => hindi ? 'प्रतिशत' : 'percent',
    'hour' ||
    'hours' ||
    'hr' ||
    'hrs' ||
    'घंटा' ||
    'घंटे' =>
      hindi ? (singular ? 'घंटा' : 'घंटे') : (singular ? 'hour' : 'hours'),
    'second' ||
    'seconds' ||
    'sec' ||
    'secs' ||
    'सेकंड' =>
      hindi ? 'सेकंड' : (singular ? 'second' : 'seconds'),
    'mins' ||
    'minute' ||
    'minutes' ||
    'min' ||
    'मिनट' =>
      hindi ? 'मिनट' : (singular ? 'minute' : 'minutes'),
    _ => hindi ? 'किलोमीटर' : (singular ? 'kilometer' : 'kilometers'),
  };
  return '$number $unit';
}

String? _withoutCoordinates(String text) {
  if (!_coordinates.hasMatch(text)) return text;
  // NUL is rejected by the API decoder and cannot collide with legitimate
  // address characters such as a house-number prefix.
  final marked = text
      .replaceAll(_coordinates, '\x00')
      .replaceAll(RegExp(r'[\[(]\s*\x00\s*[\])]'), '\x00');
  if (_emptyAddress.hasMatch(marked)) return null;
  final address = marked
      .replaceAll(RegExp(r'[, ]*\x00(?=,|[.।]|$)'), '')
      .replaceAll(RegExp(r'\x00,?\s*'), '')
      .trim();
  return RegExp(r'\p{L}', unicode: true).hasMatch(address) ? address : null;
}

String _spokenAnswer(FleetReply reply) {
  final language = reply.language.split('-').first;
  if (language != 'hi' && language != 'en') return reply.message;
  final hi = language == 'hi';
  final roman = reply.language.startsWith('hi-Latn');
  var missing = false;
  // The backend wraps identifiers and place names in Unicode isolates. Leave
  // these literal, even if a plate or an address resembles a date or distance.
  final speech = reply.message.replaceAllMapped(
    RegExp(r'\u2068([^\u2069]*)\u2069|[^\u2068]+'),
    (part) {
      final label = part[1];
      final text = _withoutCoordinates(label ?? part[0]!);
      if (text == null) {
        missing = true;
        return '';
      }
      if (label != null ||
          RegExp(r'\bnear\b|के पास|ke paas', caseSensitive: false)
              .hasMatch(text)) {
        return text;
      }
      return text
          .replaceAll(
              'कुछ समय का जीपीएस डेटा नहीं मिला। यह हिसाब सिर्फ़ उपलब्ध डेटा का है।',
              'जीपीएस डेटा अधूरा था।')
          .replaceAll(
              'GPS coverage was incomplete. Only recorded activity is included.',
              'GPS data was incomplete.')
          .replaceAll(
              'Kuch samay ka GPS data nahi mila. Yeh hisaab sirf mile hue data ka hai.',
              'GPS data adhoora tha.')
          .replaceAllMapped(_day, (day) => _sayDay(day, hi && !roman))
          .replaceAllMapped(
              _metric, (metric) => _sayMetric(metric, hi && !roman));
    },
  );
  if (!missing) return speech;
  if (roman) return 'Gaadi ki aakhri location ka pata nahi mil saka.';
  return hi
      ? 'गाड़ी की आख़िरी लोकेशन का पता नहीं मिल सका।'
      : 'No address is available for the last known vehicle location.';
}
