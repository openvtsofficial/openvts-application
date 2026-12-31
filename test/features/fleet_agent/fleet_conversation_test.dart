import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_api.dart';
import 'package:open_vts/features/fleet_agent/fleet_conversation.dart';

String _say(String message, [String language = 'hi-Deva']) =>
    speechFor(FleetReply(kind: 'answer', language: language, message: message));

void main() {
  test('unclear single reference can be confirmed without saying a number', () {
    const option = FleetChoice(label: 'कार', token: 'token');
    const single = FleetReply(
        kind: 'clarify',
        language: 'hi',
        message: 'कौन सी गाड़ी?',
        contextToken: 'context',
        choices: [option]);
    expect(speechFor(single), 'क्या आप कार के बारे में पूछ रहे हैं?');
    expect(confirmationAnswer('हाँ!'), isTrue);
    expect(confirmationAnswer('no'), isFalse);
    for (final other in ['हाँ नहीं', 'not yes', 'जी', 'हाँ दो', 'नहीं हाँ']) {
      expect(confirmationAnswer(other), isNull);
    }
    const many = FleetReply(
        kind: 'clarify',
        language: 'hi',
        message: 'कौन सी गाड़ी?',
        contextToken: 'context',
        choices: [option, FleetChoice(label: 'बस', token: 'other')]);
    expect(confirmationQuestion(many), isNull);
    expect(speechFor(many), contains('2. बस'));
  });

  test('speaks old dates, grouped distances and brief partial-data warnings',
      () {
    expect(
      _say(
          '2026-12-29 को जीपीएस के मुताबिक \u2068UP 32 AB 0123\u2069 ने 1,245.675 किमी का सफ़र किया। '
          'कुछ समय का जीपीएस डेटा नहीं मिला। यह हिसाब सिर्फ़ उपलब्ध डेटा का है।'),
      '29 दिसंबर 2026 को जीपीएस के मुताबिक UP 32 AB 0123 ने 1245.68 किलोमीटर का सफ़र किया। जीपीएस डेटा अधूरा था।',
    );
    expect(
      _say(
          'On 2026-12-29, the recorded distance for Car 6 was 1.005 km. '
              'GPS coverage was incomplete. Only recorded activity is included.',
          'en-IN'),
      'On 29 December 2026, the recorded distance for Car 6 was 1.01 kilometers. GPS data was incomplete.',
    );
    expect(_say('29/12/2026 को गाड़ी 8.999 किलोमीटर चली।'),
        '29 दिसंबर 2026 को गाड़ी 9 किलोमीटर चली।');
    expect(_say('On 1-2-2024, the distance was 1.00 km.', 'en'),
        'On 1 February 2024, the distance was 1 kilometer.');
    expect(_say('2026-02-29 को'), '2026-02-29 को');
  });

  test('keeps speed and time units and exact counts', () {
    expect(_say('60 किमी/घंटा की सीमा 12 बार पार की।'),
        '60 किलोमीटर प्रति घंटा की सीमा 12 बार पार की।');
    expect(_say('Car 12 exceeded 89.995 km/h 3 times.', 'en'),
        'Car 12 exceeded 90 kilometers per hour 3 times.');
    expect(_say('Estimated travel time is 1 min.', 'en'),
        'Estimated travel time is 1 minute.');
    expect(_say('29 दिसंबर को कार 20 की दर्ज दूरी 12.34 किलोमीटर थी।'),
        '29 दिसंबर को कार 20 की दर्ज दूरी 12.34 किलोमीटर थी।');
  });

  test('coordinate-only replies never become spoken addresses', () {
    for (final raw in [
      '28.61390, 77.20900',
      '14:40 पर जीपीएस के मुताबिक गाड़ी, \u206828.61390, 77.20900\u2069 के पास थी।',
      'गाड़ी की आख़िरी लोकेशन 12:55 पर -28.12345, 77.12345 के पास थी। अभी की लोकेशन पता नहीं है।',
    ]) {
      expect(_say(raw), contains('पता नहीं मिल सका'), reason: raw);
      expect(_say(raw), isNot(contains(RegExp(r'\d+\.\d+'))));
    }
    for (final raw in [
      'At 14:40, GPS showed van A near (-33.86667, 151.20000).',
      'The last known location of van A was near 28.61390, 77.20900 at 15:20. Its current location is unknown.',
      'Location: Lat: 28.61390, Lng: 77.20900',
      '28.61390° N, 77.20900° E',
    ]) {
      expect(_say(raw, 'en'), contains('No address'), reason: raw);
      expect(_say(raw, 'en'), isNot(contains(RegExp(r'\d+\.\d+'))));
    }
  });

  test('keeps real addresses, identifiers and other languages untouched', () {
    expect(_say('Van 7 was near 12 Km Road, Pune, 18.52043, 73.85674.', 'en'),
        'Van 7 was near 12 Km Road, Pune.');
    expect(
        _say(
            'Car A was near \u2068Shop #42, Road 8, Pune 411001 (18.52043, 73.85674)\u2069 at 10:30.',
            'en'),
        'Car A was near Shop #42, Road 8, Pune 411001 at 10:30.');
    expect(
        _say(
            'Van 21 was near \u2068Lane 2026-12-29, 12 km Road, Block 2, 17\u2069.',
            'en'),
        'Van 21 was near Lane 2026-12-29, 12 km Road, Block 2, 17.');
    const plate = 'MH-2026-12-29-4 at 12, 14 Main St, Block 21B.';
    expect(_say(plate, 'en'), plate);
    const spanish = 'Recorrió 20 km el 2026-12-29.';
    expect(_say(spanish, 'es'), spanish);
  });

  test('a coordinate-only option asks for visual selection', () {
    const reply = FleetReply(
        kind: 'clarify',
        language: 'hi',
        message: 'कौन सी जगह?',
        choices: [FleetChoice(label: '18.52043, 73.85674', token: 'token')]);
    expect(speechFor(reply), contains('स्क्रीन'));
    expect(speechFor(reply), isNot(contains('18.52043')));
  });
}
