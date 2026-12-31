import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_api.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_controller.dart';
import 'package:open_vts/features/fleet_agent/fleet_conversation.dart';
import 'package:open_vts/features/fleet_agent/fleet_voice.dart';

const _zone = 'Asia/Kolkata';
const _context = '0123456789abcdef0123456789abcdef';
const _car =
    FleetChoice(label: 'Test car', token: '11111111111111111111111111111111');
const _bus =
    FleetChoice(label: 'Test bus', token: '22222222222222222222222222222222');
const _which = FleetReply(
  kind: 'clarify',
  message: 'Which vehicle?',
  language: 'en',
  contextToken: _context,
  choices: [_car],
);
const _answer = FleetReply(
  kind: 'answer',
  message: 'कल गाड़ी ने 12 किमी का सफर किया।',
  language: 'hi',
);
const _spokenAnswer = 'कल गाड़ी ने 12 किलोमीटर का सफर किया।';

typedef _Request = ({
  String text,
  String zone,
  String locale,
  String? context,
  String? choice,
});

class _Api implements FleetAgentApi {
  final requests = <_Request>[];
  int checks = 0;
  bool enabled = true;
  FutureOr<FleetReply> Function() respond = () => _answer;

  @override
  Future<bool> available() async {
    checks++;
    return enabled;
  }

  @override
  Future<FleetReply> query({
    required String text,
    required String timeZone,
    required String uiLocale,
    String? contextToken,
    String? choiceToken,
  }) async {
    requests.add((
      text: text,
      zone: timeZone,
      locale: uiLocale,
      context: contextToken,
      choice: choiceToken
    ));
    return respond();
  }

  @override
  void cancelPending() {}

  @override
  void close() {}
}

class _Voice extends FleetVoice {
  final speech = <(String, String)>[];
  final conversations = <bool>[];
  final panels = <(String, bool, bool)>[];
  final iconChanges = <bool>[];
  bool iconAvailable = true;
  late VoidCallback tap;
  late VoidCallback dismiss;
  late VoidCallback remove;

  @override
  Future<bool> setFloating(
    bool enabled, {
    required bool hindi,
    required VoidCallback onTap,
    required VoidCallback onDismiss,
    required VoidCallback onRemoved,
  }) async {
    iconChanges.add(enabled);
    tap = onTap;
    dismiss = onDismiss;
    remove = onRemoved;
    return iconAvailable;
  }

  @override
  Future<void> panelPhase(
    String phase, {
    required bool hindi,
    bool conversation = false,
  }) async {
    panels.add((phase, hindi, conversation));
  }

  bool conversation = false;
  bool choosing = false;
  bool expectingDay = false;
  final starts = <String>[];
  late void Function(MicEvent) emit;
  late void Function(String, String) transcript;
  int stops = 0;
  int pauses = 0;
  bool speakerAvailable = true;
  bool resumeFails = false;
  String? startError;

  @override
  Future<void> start({
    required String language,
    required void Function(double) progress,
    required void Function(MicEvent) onEvent,
    required void Function(String, String) onText,
  }) async {
    starts.add(language);
    conversation = choosing = expectingDay = false;
    if (startError != null) throw PlatformException(code: startError!);
    progress(1);
    emit = onEvent;
    transcript = onText;
  }

  @override
  Future<void> pause() async => pauses++;

  @override
  Future<void> resume(
      {bool conversation = false,
      bool choices = false,
      bool dayReply = false}) async {
    if (resumeFails) throw PlatformException(code: 'microphone_unavailable');
    this.conversation = conversation;
    conversations.add(conversation);
    choosing = choices;
    expectingDay = dayReply;
  }

  @override
  Future<bool> speak(String text, String language) async {
    speech.add((text, language));
    return speakerAvailable;
  }

  @override
  Future<void> stop() async {
    conversation = choosing = expectingDay = false;
    stops++;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Api api;
  late _Voice voice;
  late FleetAgentController controller;
  late String zone;
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    api = _Api();
    voice = _Voice();
    zone = _zone;
    controller =
        FleetAgentController(api, voice, 'en', timeZone: () async => zone);
    controller.setLanguage('');
  });
  tearDown(() {
    controller.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  Future<void> tapIcon() async {
    if (!controller.floatingEnabled) {
      expect(await controller.setFloating(true), isTrue);
    }
    voice.tap();
    await Future<void>.delayed(Duration.zero);
  }

  void expectConversation() {
    expect(controller.inConversation, isTrue);
    expect(controller.phase, AgentPhase.listening);
    expect(voice.conversations.last, isTrue);
    expect(voice.conversation, isTrue);
    expect(voice.choosing, isFalse);
    expect(voice.expectingDay, isFalse);
  }

  Future<void> say(String text, [String language = 'hi']) async {
    voice.emit(MicEvent.decoding);
    voice.transcript(text, language);
    await Future<void>.delayed(Duration.zero);
  }

  test(
      'one icon tap supports consecutive spoken questions and stops after silence',
      () async {
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    expectConversation();
    await say('मेरी गाड़ी कल कितने घंटे चली थी');
    expectConversation();
    await say('How far did my car travel yesterday?', 'en');
    expectConversation();
    expect(api.requests.map((r) => r.text), [
      'मेरी गाड़ी कहाँ है',
      'मेरी गाड़ी कल कितने घंटे चली थी',
      'How far did my car travel yesterday?',
    ]);
    expect(api.requests.every((r) => r.context == null && r.choice == null),
        isTrue);
    expect(voice.speech, hasLength(3));
    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    expect(controller.phase, AgentPhase.idle);
    expect(controller.inConversation, isFalse);
    expect(controller.reply, _answer);
    expect(voice.conversation, isFalse);
    expect(voice.stops, 1);
    expect(voice.panels.last.$1, 'idle');
    await say('मेरी गाड़ी कहाँ है');
    expect(api.requests, hasLength(3));
    expect(voice.speech, hasLength(3));
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    expect(api.requests, hasLength(4));
    expectConversation();
  });

  test('open conversation ignores ambient talk and blank audio', () async {
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    for (final text in [
      '',
      'हाँ',
      'एक',
      'मेरे लिए चाय बना देना',
      'Please bring the shopping home',
    ]) {
      await say(text);
      expect(controller.control, isNull);
      expect(controller.question, 'मेरी गाड़ी कहाँ है');
      expectConversation();
    }
    expect(api.requests, hasLength(1));
    expect(voice.speech, hasLength(1));
    await say('धन्यवाद');
    expect(controller.phase, AgentPhase.idle);
    expect(api.requests, hasLength(1));
    expect(voice.speech, hasLength(1));
  });

  test('a second question can request a date without reviving old choices',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    api.respond = () => _which;
    await say('मेरी गाड़ी कहाँ है');
    api.respond = () => _answer;
    await say('एक');
    expect(api.requests.last.choice, _car.token);
    expectConversation();
    await say('मेरी गाड़ी कितने किलोमीटर चली थी');
    expect(voice.expectingDay, isTrue);
    expect(voice.conversation, isFalse);
    await say('कल की बात');
    expect(api.requests.last.context, isNull);
    expect(api.requests.last.choice, isNull);
    expect(api.requests.last.text, 'मेरी गाड़ी कल कितने किलोमीटर चली थी');
    expectConversation();
  });

  test('a spoken prefix is optional after tapping the icon', () async {
    await tapIcon();
    await say('Hey Fleet Agent! Where is my car?', 'en');
    expect(api.requests.single.text, 'Where is my car?');
    expectConversation();
  });

  test('और आज and और कल only switch one explicit report day', () async {
    controller.setLanguage('hi');
    await tapIcon();
    await say('मेरी गाड़ी कल कितने किलोमीटर चली थी?');
    await say('और आज?');
    expect(api.requests.last.text, 'मेरी गाड़ी आज कितने किलोमीटर चली थी');
    await say('और कल');
    expect(api.requests.last.text, 'मेरी गाड़ी कल कितने किलोमीटर चली थी');
    expect(api.requests, hasLength(3));
    expect(api.requests.every((r) => r.context == null && r.choice == null),
        isTrue);
    await say('और कल');
    await say('और आज या कल');
    await say('आज');
    expect(api.requests, hasLength(3));
    expectConversation();
    voice.emit(MicEvent.timeout);
    await say('और आज');
    expect(api.requests, hasLength(3));
  });

  test('no date carry-over from a chosen vehicle, location or named report',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    api.respond = () => _which;
    await say('मेरी गाड़ी कल कितने घंटे चली थी');
    api.respond = () => _answer;
    await say('एक');
    expectConversation();
    await say('और आज');
    expect(api.requests, hasLength(2));
    for (final q in [
      'मेरी गाड़ी कहाँ है',
      'मेरी गाड़ी Test कल कितने घंटे चली थी',
      'मेरी गाड़ी कल कितने घंटे चली थी और परसों कितनी चली थी',
    ]) {
      await say(q);
      expect(api.requests.last.text, q);
      final count = api.requests.length;
      await say('और आज');
      expect(api.requests, hasLength(count));
      expectConversation();
    }
  });

  test(
      'interruptions close while long room speech keeps only the remaining time',
      () async {
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    voice.emit(MicEvent.silenced);
    expect(controller.inConversation, isFalse);
    expect(controller.phase, AgentPhase.idle);
    expect(voice.panels.last.$1, 'idle');
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    voice.emit(MicEvent.overlong);
    await Future<void>.delayed(Duration.zero);
    expectConversation();
    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    expect(controller.phase, AgentPhase.idle);
    expect(voice.speech, hasLength(2));
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    voice.dismiss();
    voice.emit(MicEvent.timeout);
    await say('मेरी गाड़ी कल कितने घंटे चली थी');
    expect(controller.inConversation, isFalse);
    expect(controller.phase, AgentPhase.idle);
    expect(voice.stops, 3);
    expect(api.requests, hasLength(3));
  });

  test('typed questions and failed playback do not open a voice window',
      () async {
    await controller.setFloating(true);
    await controller.ask('Where is my car?');
    expect(controller.phase, AgentPhase.idle);
    expect(voice.conversation, isFalse);
    expect(voice.panels, isEmpty);
    voice.speakerAvailable = false;
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    expect(controller.phase, AgentPhase.idle);
    expect(voice.conversation, isFalse);
    expect(voice.panels.last.$1, 'idle');
  });

  test('only direct in-app controls offer review, never a microphone action',
      () async {
    controller.setLanguage('hi');
    for (final input in ['मेरी गाड़ी बंद कर दो', 'गाड़ी का फ्यूल लॉक खोल दो']) {
      await controller.start();
      await say(input);
      expect(controller.phase, AgentPhase.idle);
      expect(
          controller.control,
          input.contains('खोल')
              ? FleetControl.restore
              : FleetControl.immobilize);
      expect(controller.reply?.contextToken, isNull);
      expect(voice.speech.last.$1, contains('नहीं भेजी'));
      expect(api.requests, isEmpty);
    }
    controller.stop();
    expect(controller.control, isNull);
    expect(controller.reply, isNull);
  });

  test(
      'an overlay command cannot trigger review, reuse choices or reach the API',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    await say('मेरी गाड़ी बंद कर दो');
    expect(controller.control, isNull);
    expect(voice.speech.last.$1, contains('नहीं भेजी'));
    expect(voice.panels.last.$1, 'idle');
    expect(api.requests, isEmpty);
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    await say('गाड़ी का फ्यूल लॉक खोल दो');
    expect(controller.control, isNull);
    expect(voice.panels.last.$1, 'idle');
    expect(api.requests, hasLength(1));
    api.respond = () => _which;
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    await say('मेरी गाड़ी बंद कर दो');
    expect(controller.control, isNull);
    expect(voice.panels.last.$1, 'idle');
    expect(api.requests, hasLength(2));
  });

  test('only exact requests qualify for local manual review', () {
    expect(
        fleetControlIntent('meri gadi band kar do'), FleetControl.immobilize);
    expect(
        fleetControlIntent('gadi ka fuel lock khol do'), FleetControl.restore);
    expect(fleetControlIntent('immobilize my car'), FleetControl.immobilize);
    expect(fleetControlIntent('restore fuel supply'), FleetControl.restore);
    for (final text in [
      'yes',
      'haan',
      '1',
      'हाँ',
      'मेरी गाड़ी बंद मत कर दो',
      'मेरी गाड़ी बंद कर दो क्या',
      'unlock all cars',
      'meri gadi band kar do aur chala do',
      'gadi band nahi karna',
      'fuel lock khol do?'
    ]) {
      expect(fleetControlIntent(text), isNull, reason: text);
    }
  });

  test('persisted recognition language works independently of app language',
      () {
    final c = FleetAgentController(api, voice, 'en', preferredLanguage: 'hi');
    expect(c.language, 'hi');
    c.dispose();
  });

  test('spoken hours, minutes and percentages keep the right units', () {
    expect(
        speechFor(const FleetReply(
            kind: 'answer',
            language: 'hi',
            message: '1 hr 5 min 23.804% 213.2101 km')),
        '1 घंटा 5 मिनट 23.8 प्रतिशत 213.21 किलोमीटर');
    expect(
        speechFor(const FleetReply(
            kind: 'answer', language: 'en', message: '2 hrs 1 min 8.905%')),
        '2 hours 1 minute 8.91 percent');
  });

  test(
      'a garbled spoken date asks for an explicit date instead of selecting a vehicle',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript('मेरी गाड़ी कर कितने घंटे चली थी', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, isEmpty);
    expect(voice.speech.last.$1, contains('तारीख़'));
    expect(controller.phase, AgentPhase.listening);
    voice.emit(MicEvent.decoding);
    voice.transcript('मेरी गाड़ी कल कितने घंटे चली थी', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.single.text, contains('कल'));
    expectConversation();
  });

  test(
      'a day alone can complete a garbled day only as a direct spoken follow-up',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript('मेरी गाड़ी कर कितने घंटे चली थी', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, isEmpty);
    voice.emit(MicEvent.decoding);
    voice.transcript('कल की बात', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.single.text, 'मेरी गाड़ी कल कितने घंटे चली थी');
    expectConversation();
  });

  for (final (metric, day, date) in [
    ('कितने घंटे', 'कल', 'कल'),
    ('कितने किलोमीटर', 'आज की बात', 'आज'),
    ('कितनी देर', 'तीस दिसंबर', '12-30 को'),
  ]) {
    test('an undated spoken $metric report keeps its subject on $day',
        () async {
      controller.setLanguage('hi');
      await tapIcon();
      voice.emit(MicEvent.decoding);
      voice.transcript('मेरी गाड़ी $metric चली थी', 'hi');
      await Future<void>.delayed(Duration.zero);
      expect(api.requests, isEmpty);
      expect(voice.expectingDay, isTrue);
      voice.emit(MicEvent.decoding);
      voice.transcript(day, 'hi');
      await Future<void>.delayed(Duration.zero);
      expect(api.requests.single.text, endsWith('$date $metric चली थी'));
      expectConversation();
    });
  }

  test('a failed one-word transcription preserves the original metric',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript('मेरी गाड़ी कितने किलोमीटर चली थी', 'hi');
    await Future<void>.delayed(Duration.zero);
    voice.emit(MicEvent.decoding);
    voice.transcript('क्या है', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, isEmpty);
    expect(voice.expectingDay, isTrue);
    voice.emit(MicEvent.decoding);
    voice.transcript('कल', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.single.text, 'मेरी गाड़ी कल कितने किलोमीटर चली थी');
  });

  test('an unrelated short reply never replaces a pending daily report',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript('मेरी गाड़ी कितने घंटे चली थी', 'hi');
    await Future<void>.delayed(Duration.zero);
    voice.emit(MicEvent.decoding);
    voice.transcript('कैन की बात', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, isEmpty);
    expect(voice.expectingDay, isTrue);
    voice.emit(MicEvent.decoding);
    voice.transcript('कल की बात', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.single.text, 'मेरी गाड़ी कल कितने घंटे चली थी');
  });

  test('tomorrow never requests a historical report', () async {
    await controller.ask('मेरी गाड़ी कल कितनी देर चलेगी',
        detectedLanguage: 'hi');
    expect(api.requests, isEmpty);
    expect(controller.reply?.message, contains('आने वाले कल'));
  });

  test('two requested days cannot be answered as a single arbitrary day',
      () async {
    await controller.ask('मेरी गाड़ी कल और आज कितने किलोमीटर चली थी');
    expect(api.requests, isEmpty);
    expect(controller.reply?.kind, 'clarify');
    expect(controller.reply?.message, contains('एक दिन'));
    expect(controller.control, isNull);
  });

  test('a fragment cannot spend the pending date token, a single clear day can',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    api.respond = () => const FleetReply(
        kind: 'clarify',
        language: 'hi',
        message: 'आप किस तारीख़ की बात कर रहे हैं?',
        contextToken: _context);
    voice.emit(MicEvent.decoding);
    voice.transcript('मेरी कार कितने किलोमीटर चली थी', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(voice.expectingDay, isTrue);
    expect(voice.choosing, isFalse);
    voice.emit(MicEvent.decoding);
    voice.transcript('की बात', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, hasLength(1));
    expect(voice.expectingDay, isTrue);
    api.respond = () => _answer;
    voice.emit(MicEvent.decoding);
    voice.transcript('कल की बात', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.last.context, _context);
    expect(api.requests.last.text, 'yesterday');
    expect(voice.expectingDay, isFalse);
    expectConversation();
  });

  test('a missing activity date accepts standalone kal only in a day prompt',
      () async {
    api.respond = () => const FleetReply(
        kind: 'clarify',
        message: 'आप किस तारीख़ की बात कर रहे हैं?',
        language: 'hi',
        contextToken: _context);
    await controller.ask('मेरी गाड़ी कितने घंटे चली');
    api.respond = () => _answer;
    await controller.ask('कल');
    expect(api.requests.last.text, 'yesterday');
    expect(api.requests.last.context, _context);
    await controller.ask('कल');
    expect(api.requests.last.text, 'कल');
  });

  test(
      'does not turn a dropped trip unit into a plausible but wrong distance answer',
      () async {
    await controller.ask('मेरी गाड़ी ने कल कितनी की थी');
    expect(controller.reply?.kind, 'clarify');
    expect(api.requests, isEmpty);
    expect(voice.speech.last.$1, contains('ट्रिप'));
  });

  test('a garbled unit after a spoken calendar day never defaults to distance',
      () async {
    for (final q in [
      'मेरी गाड़ी ने तीस दिसंबर को कितनी चुकी थी',
      'मेरी गाड़ी ने कल कितनी झेंप की थी',
      'मेरी गाड़ी लेकर कितनी चुकी थी',
      'मेरी गाड़ी ने आज कितनी की थी?',
    ]) {
      await controller.ask(q, detectedLanguage: 'hi');
      expect(controller.reply?.kind, 'clarify');
      expect(api.requests, isEmpty);
    }
    await controller.ask('मेरी गाड़ी ने तीस दिसंबर को कितनी ट्रिप की थी',
        detectedLanguage: 'hi');
    expect(api.requests.single.text, contains('कितनी ट्रिप की थी'));
  });

  test('only an icon tap starts recording and phase updates contain no text',
      () async {
    controller.setLanguage('hi');
    expect(await controller.setFloating(true), isTrue);
    expect(controller.floatingEnabled, isTrue);
    expect(voice.starts, isEmpty);
    expect(voice.panels, isEmpty);
    expect(api.checks, 0);
    controller.toggleSpeaker();
    await tapIcon();
    expect(controller.floatingTurn, isTrue);
    expect(voice.starts, ['hi']);
    expect(
        voice.panels.map((p) => p.$1), ['checking', 'preparing', 'listening']);
    voice.tap(); // No duplicate turn while busy.
    await say('मेरी गाड़ी कहाँ है');
    expect(voice.starts, hasLength(1));
    expect(voice.speech.single.$1, _spokenAnswer);
    expect(voice.panels.last, ('listening', true, true));
    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    expect(controller.readAloud, isFalse);
    expect(controller.floatingTurn, isFalse);
    expect(controller.floatingEnabled, isTrue);
    expect(voice.panels.last, ('idle', true, false));
    expect(voice.stops, 1);
  });

  test(
      'in-app mic accepts follow-ups without opening a panel or speaking at timeout',
      () async {
    await controller.setFloating(true);
    await controller.start();
    await say('Where is my car?', 'en');
    expectConversation();
    await say('मेरी गाड़ी कल कितने घंटे चली थी');
    expectConversation();
    await say('और आज');
    expectConversation();
    expect(api.requests.last.text, 'मेरी गाड़ी आज कितने घंटे चली थी');
    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    expect(controller.phase, AgentPhase.idle);
    expect(voice.speech, hasLength(3));
    expect(voice.panels, isEmpty);
    expect(voice.stops, 1);
  });

  test('leaving the screen stops only the in-app mic and rejects late input',
      () async {
    await controller.start();
    await say('मेरी गाड़ी कहाँ है');
    expectConversation();
    controller.leaveScreen();
    await Future<void>.delayed(Duration.zero);
    expect(controller.phase, AgentPhase.idle);
    expect(voice.stops, 1);
    await say('मेरी गाड़ी कहाँ है');
    expect(api.requests, hasLength(1));
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    controller.leaveScreen();
    await Future<void>.delayed(Duration.zero);
    expectConversation();
    expect(voice.stops, 1);
  });

  for (final kind in ['unsupported', 'unavailable']) {
    test('spoken $kind response allows a new fleet question', () async {
      await tapIcon();
      api.respond = () => FleetReply(
          kind: kind, language: 'hi', message: 'रिपोर्ट उपलब्ध नहीं है।');
      await say('कल कितनी ट्रिप हुईं');
      expectConversation();
      api.respond = () => _answer;
      await say('मेरी गाड़ी कहाँ है');
      expectConversation();
      expect(api.requests, hasLength(2));
      expect(api.requests.last.context, isNull);
      expect(voice.starts, hasLength(1));
    });
  }

  test('a missed first utterance invites another question on the same tap',
      () async {
    await tapIcon();
    await say('');
    expectConversation();
    expect(api.requests, isEmpty);
    await say('मेरी गाड़ी कहाँ है');
    expectConversation();
    expect(api.requests, hasLength(1));
    expect(voice.starts, hasLength(1));
  });

  test(
      'temporary API errors allow a new question without replaying the failed one',
      () async {
    await tapIcon();
    api.respond = () => throw const FleetAgentException(FleetFailure.busy);
    await say('मेरी गाड़ी कहाँ है');
    expectConversation();
    api.respond = () => _answer;
    await say('मेरी गाड़ी कल कितने घंटे चली थी');
    expectConversation();
    expect(api.requests, hasLength(2));
    expect(api.requests.last.text, contains('कल'));
    expect(api.checks, 2);
  });

  test(
      'muted in-app input remains explicit and never starts an audible session',
      () async {
    controller.toggleSpeaker();
    await controller.start();
    await say('Where is my car?', 'en');
    expect(controller.phase, AgentPhase.idle);
    expect(voice.speech, isEmpty);
    expect(voice.stops, 1);
  });

  test('only the API text gets a normalized date for a spoken Hindi question',
      () async {
    const raw =
        'उनतीस दिसंबर दो हजार चौबीस को मेरी गाड़ी कितने किलोमीटर चली थी';
    controller.setLanguage('hi');
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript(raw, 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.single.text,
        '2024-12-29 को मेरी गाड़ी कितने किलोमीटर चली थी');
    expect(controller.question, raw);

    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    await controller.ask(raw);
    expect(api.requests.last.text, raw);
    expect(controller.question, raw);
  });

  test('an idle icon never starts the microphone, even after a long wait', () {
    fakeAsync((clock) {
      unawaited(controller.setFloating(true));
      clock.flushMicrotasks();
      clock.elapse(const Duration(hours: 24));
      expect(controller.floatingEnabled, isTrue);
      expect(controller.voiceOn, isFalse);
      expect(controller.phase, AgentPhase.idle);
      expect(voice.starts, isEmpty);
      expect(voice.panels, isEmpty);
      expect(api.checks, 0);
      unawaited(controller.setFloating(false));
      clock.flushMicrotasks();
      expect(controller.floatingEnabled, isFalse);
      expect(voice.iconChanges, [true, false]);
      voice.tap(); // Old callback after being disabled.
      clock.flushMicrotasks();
      expect(voice.starts, isEmpty);
    });
  });

  test('icon permission denial does not change state or start a turn',
      () async {
    voice.iconAvailable = false;
    expect(await controller.setFloating(true), isFalse);
    expect(controller.floatingBusy, isFalse);
    expect(controller.floatingEnabled, isFalse);
    expect(controller.voiceOn, isFalse);
    expect(voice.starts, isEmpty);
    expect(api.checks, 0);
  });

  test('removing or disabling the icon during listening discards late speech',
      () async {
    await tapIcon();
    voice.remove();
    expect(controller.floatingEnabled, isFalse);
    expect(controller.voiceOn, isFalse);
    expect(voice.panels.last.$1, 'idle');
    await say('Where is my car?');
    expect(api.requests, isEmpty);
    await tapIcon();
    expect(await controller.setFloating(false), isTrue);
    expect(controller.floatingEnabled, isFalse);
    expect(controller.voiceOn, isFalse);
    expect(voice.stops, 2);
    expect(voice.panels.last.$1, 'idle');
  });

  test('controller disposal removes the authenticated icon and closes the mic',
      () async {
    final account = FleetAgentController(api, voice, 'en');
    await account.setFloating(true);
    await account.startFloatingTurn();
    account.dispose();
    expect(voice.iconChanges, [true, false]);
    expect(voice.panels.last.$1, 'idle');
    expect(voice.stops, 1);
    voice.tap();
    expect(voice.starts, hasLength(1));
  });

  test('callbacks from a disabled icon cannot affect a replacement', () async {
    await controller.setFloating(true);
    final oldTap = voice.tap;
    final oldDismiss = voice.dismiss;
    final oldRemove = voice.remove;
    await controller.setFloating(false);
    await controller.setFloating(true);
    oldTap();
    await Future<void>.delayed(Duration.zero);
    expect(voice.starts, isEmpty);
    await tapIcon();
    oldDismiss();
    oldRemove();
    expect(controller.floatingEnabled, isTrue);
    expect(controller.floatingTurn, isTrue);
    expect(controller.voiceOn, isTrue);
  });

  test('failed native follow-up stops the turn and closes the panel', () async {
    await tapIcon();
    voice.resumeFails = true;
    await say('Where is my car?', 'en');
    expect(voice.panels.map((p) => p.$1), contains('error'));
    expect(voice.panels.last.$1, 'idle');
    expect(voice.stops, 1);
    expect(controller.voiceOn, isFalse);
    expect(controller.floatingTurn, isFalse);
    expect(controller.phase, AgentPhase.idle);
  });

  test('a stopped, interrupted or silent mic needs a new tap', () async {
    for (final event in [
      MicEvent.stopped,
      MicEvent.silenced,
      MicEvent.timeout
    ]) {
      await tapIcon();
      voice.emit(event);
      await Future<void>.delayed(Duration.zero);
      expect(controller.phase, AgentPhase.idle);
      expect(controller.voiceOn, isFalse);
      expect(controller.floatingTurn, isFalse);
      expect(voice.panels.last.$1, 'idle');
      await say('Where is my car?', 'en');
      expect(api.requests, isEmpty);
    }
    expect(voice.stops, 3);
    expect(voice.speech, isEmpty);
  });

  test('overlong first question invites a shorter one without another tap',
      () async {
    await tapIcon();
    voice.emit(MicEvent.overlong);
    voice.transcript('stale', 'en');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, isEmpty);
    expect(voice.speech.single.$1, contains('shorter'));
    expectConversation();
    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    expect(controller.phase, AgentPhase.idle);
    expect(voice.panels.last.$1, 'idle');
  });

  test('silenced in-app microphone stops without speaking over a call',
      () async {
    await controller.start();
    voice.emit(MicEvent.silenced);
    expect(voice.stops, 1);
    expect(voice.speech, isEmpty);
    expect(controller.voiceOn, isFalse);
    expect(voice.conversations, isEmpty);
    expect(controller.notice, contains('microphone'));
  });

  test('every icon tap checks live availability, including following a cancel',
      () async {
    await tapIcon();
    voice.dismiss();
    api.enabled = false;
    await tapIcon();
    expect(api.checks, 2);
    expect(voice.starts, hasLength(1));
    expect(controller.notice, contains('AI API'));
    expect(voice.panels.map((p) => p.$1), contains('error'));
    expect(voice.panels.last.$1, 'idle');
  });

  test('more blank audio after a clarification cannot end the remaining time',
      () async {
    controller.setLanguage('hi');
    await tapIcon();
    await say('मेरी गाड़ी कितने घंटे चली थी');
    await say('');
    expect(voice.speech, hasLength(2));
    await say('');
    voice.emit(MicEvent.overlong);
    await Future<void>.delayed(Duration.zero);
    expect(controller.phase, AgentPhase.listening);
    expect(voice.expectingDay, isTrue);
    expect(voice.speech, hasLength(2));
    await say('कल की बात');
    expect(api.requests.single.text, 'मेरी गाड़ी कल कितने घंटे चली थी');
    expectConversation();
  });

  test('unclear spoken selection prompts once then accepts a number', () async {
    controller.setLanguage('hi');
    api.respond = () => _which;
    await tapIcon();
    await say('मेरी गाड़ी कहाँ है');
    expect(api.requests.single.text, 'मेरी गाड़ी कहाँ है');
    await say('');
    expect(voice.choosing, isTrue);
    expect(voice.speech.last.$1, 'हाँ या नहीं बोलें।');
    expect(controller.phase, AgentPhase.listening);
    api.respond = () => _answer;
    await say('एक');
    expect(api.requests, hasLength(2));
    expect(api.requests.last.choice, _car.token);
    expectConversation();
  });

  for (final text in ['What was the distance yesterday?', 'yes']) {
    test('a fresh tap cannot redeem a missed selection with "$text"', () async {
      api.respond = () => _which;
      await tapIcon();
      await say('Where is my car?', 'en');
      voice.emit(MicEvent.timeout);
      await Future<void>.delayed(Duration.zero);
      expect(controller.phase, AgentPhase.idle);
      expect(controller.reply, isNull);
      await tapIcon();
      expect(voice.choosing, isFalse);
      await say(text, 'en');
      expect(api.requests, hasLength(2));
      expect(api.requests.last.context, isNull);
      expect(api.requests.last.choice, isNull);
    });
  }

  test('an unclear single match accepts yes without a numbered menu', () async {
    api.respond = () => _which;
    await controller.start();
    voice.emit(MicEvent.decoding);
    voice.transcript('Where is my car?', 'en');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, hasLength(1));
    expect(controller.phase, AgentPhase.listening);
    expect(voice.conversations, [false]);
    expect(voice.choosing, isTrue);
    expect(voice.speech.single.$1, 'Did you mean Test car?');
    expect(voice.speech.single.$1, isNot(contains(_car.token)));
    expect(voice.speech.single.$1, isNot(contains(_context)));

    zone = 'UTC';
    api.respond = () => _answer;
    voice.emit(MicEvent.decoding);
    voice.transcript('जी हाँ।', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.last, (
      text: '',
      zone: _zone,
      locale: 'hi',
      context: _context,
      choice: _car.token,
    ));
    expect(controller.question, 'Where is my car?');
    expect(controller.reply, _answer);
    expectConversation();
    await say('धन्यवाद');
    expect(controller.phase, AgentPhase.idle);
    expect(voice.stops, 1);
    expect(voice.speech.last, (_spokenAnswer, 'hi'));
  });

  test('declining a single match never sends a selection', () async {
    api.respond = () => _which;
    await controller.start();
    voice.emit(MicEvent.decoding);
    voice.transcript('Where is it?', 'en');
    await Future<void>.delayed(Duration.zero);
    voice.emit(MicEvent.decoding);
    voice.transcript('नहीं', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, hasLength(1));
    expect(controller.reply, isNull);
    expect(controller.phase, AgentPhase.idle);
  });

  test('voice clarification without a token accepts a new question directly',
      () async {
    controller.setLanguage('hi');
    api.respond = () => const FleetReply(
        kind: 'clarify',
        language: 'hi-Deva',
        message: 'एक गाड़ी के बारे में अपना सवाल थोड़ा और साफ़ लिखेंगे?');
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript('क्या मेरी आवाज आ रही है', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(voice.speech.single.$1, contains('आवाज़ आ रही है'));
    expect(voice.speech.single.$1, isNot(contains('लिखेंगे')));
    expect(controller.phase, AgentPhase.listening);
    expect(voice.choosing, isFalse);
    api.respond = () => _which;
    voice.emit(MicEvent.decoding);
    voice.transcript('मेरी गाड़ी कहाँ है', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.last.text, 'मेरी गाड़ी कहाँ है');
    expect(api.requests.last.context, isNull);
    expect(voice.choosing, isTrue);
    api.respond = () => _answer;
    voice.emit(MicEvent.decoding);
    voice.transcript('एक', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.last.choice, _car.token);
    expect(voice.conversations, [false, false, true]);
    expectConversation();
  });

  test('repeated generic rephrases switch to fresh fleet questions only',
      () async {
    api.respond = () => const FleetReply(
        kind: 'clarify',
        language: 'en',
        message: 'Could you rephrase your question about one vehicle?');
    await tapIcon();
    for (var i = 0; i < 3; i++) {
      voice.emit(MicEvent.decoding);
      voice.transcript('More information', 'en');
      await Future<void>.delayed(Duration.zero);
    }
    expect(voice.conversations, [false, false, true]);
    expectConversation();
    await say('More information', 'en');
    expect(api.requests, hasLength(3));
    await say('Where is my car?', 'en');
    expect(api.requests, hasLength(4));
    voice.dismiss();
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript('Details', 'en');
    await Future<void>.delayed(Duration.zero);
    expect(controller.phase, AgentPhase.listening);
  });

  test('new Hindi rephrase keeps listening without a second trigger', () async {
    controller.setLanguage('hi');
    api.respond = () => const FleetReply(
        kind: 'clarify',
        language: 'hi-Deva',
        message: 'किसी एक गाड़ी के बारे में फिर से पूछेंगे?');
    await tapIcon();
    voice.emit(MicEvent.decoding);
    voice.transcript('क्या मेरी आवाज आ रही है', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(voice.speech.single.$1, contains('मेरी गाड़ी कहाँ है?'));
    expect(controller.phase, AgentPhase.listening);
    api.respond = () => _answer;
    voice.emit(MicEvent.decoding);
    voice.transcript('कल मेरी गाड़ी कितनी चली', 'hi');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests.last.context, isNull);
    expect(voice.speech.last.$1, _spokenAnswer);
    expect(controller.reply!.message, _answer.message);
    expectConversation();
  });

  test(
      'typed follow-up keeps the original time zone and consumes context only once',
      () async {
    controller.toggleSpeaker();
    api.respond = () => const FleetReply(
          kind: 'clarify',
          message: 'Which day?',
          language: 'en',
          contextToken: _context,
        );
    await controller.ask('   ');
    expect(api.checks, 0);
    await controller.ask(' How far did I drive? ');
    zone = 'UTC';
    api.respond = () => _answer;
    await controller.ask('yesterday');
    expect(api.requests.last, (
      text: 'yesterday',
      zone: _zone,
      locale: 'en',
      context: _context,
      choice: null,
    ));
    expect(controller.question, 'How far did I drive?');
    await controller.ask('Where is my car?');
    expect(api.requests.last.zone, 'UTC');
    expect(api.requests.last.context, isNull);
    expect(voice.starts, isEmpty);
    expect(voice.speech, isEmpty);
  });

  test(
      'invalid selections are ignored and a failed selection is never replayed',
      () async {
    api.respond = () => _which;
    await controller.ask('Where?');
    await controller.ask('', choice: -1);
    await controller.ask('', choice: 1);
    expect(api.requests, hasLength(1));
    api.respond = () => throw const FleetAgentException(FleetFailure.network);
    await controller.ask('', choice: 0);
    expect(api.requests.last.choice, _car.token);
    expect(controller.reply, isNull);
    expect(controller.notice, contains('network'));
    await controller.ask('', choice: 0);
    expect(api.requests, hasLength(2));
    api.respond = () => _answer;
    await controller.ask('New question');
    expect(api.checks, 2);
    expect(api.requests.last.context, isNull);
  });

  test('selections expire after five minutes, and clear cancels expiry', () {
    fakeAsync((clock) {
      api.respond = () => _which;
      unawaited(controller.ask('Where?'));
      clock.flushMicrotasks();
      expect(controller.reply, _which);
      clock.elapse(const Duration(minutes: 5));
      expect(controller.reply, isNull);
      expect(controller.notice, contains('expired'));
      unawaited(controller.ask('', choice: 0));
      clock.flushMicrotasks();
      expect(api.requests, hasLength(1));
      unawaited(controller.ask('Again'));
      clock.flushMicrotasks();
      controller.clear();
      clock.elapse(const Duration(minutes: 6));
      expect(controller.notice, isNull);
      expect(controller.question, isEmpty);
      expect(controller.reply, isNull);
    });
  });

  test('unavailable AI is reported aloud in Hindi before microphone access',
      () async {
    controller.setLanguage('hi');
    api.enabled = false;
    await tapIcon();
    expect(controller.notice, contains('AI API'));
    expect(voice.speech.single, (controller.notice, 'hi-IN'));
    expect(voice.starts, isEmpty);
    expect(api.requests, isEmpty);
    expect(controller.voiceOn, isFalse);
    expect(controller.phase, AgentPhase.idle);
  });

  test('permission denial stops before any recording or question', () async {
    voice.startError = 'microphone_permission';
    await tapIcon();
    expect(controller.notice, contains('microphone'));
    expect(controller.voiceOn, isFalse);
    expect(controller.floatingTurn, isFalse);
    expect(voice.panels.last.$1, 'idle');
    expect(api.requests, isEmpty);
  });

  test('Hindi voice setup explains permissions and model failures', () async {
    controller.setLanguage('hi');
    for (final (code, hint) in [
      ('microphone_permission', 'माइक की अनुमति'),
      ('service_unavailable', 'ऐप खोलकर'),
      ('busy', 'माइक अभी उपलब्ध नहीं है'),
      ('models', 'खाली जगह'),
    ]) {
      voice.startError = code;
      await tapIcon();
      expect(controller.notice, contains(hint));
      expect(controller.voiceOn, isFalse);
    }
    expect(api.requests, isEmpty);
  });

  test('outage and connectivity failures are distinct and spoken in Hindi',
      () async {
    controller.setLanguage('hi');
    for (final (reason, hint) in [
      (FleetFailure.busy, 'AI API'),
      (FleetFailure.network, 'इंटरनेट'),
    ]) {
      api.respond = () => throw FleetAgentException(reason);
      await controller.ask('मेरी गाड़ी कहाँ है?');
      expect(controller.notice, contains(hint));
      expect(voice.speech.last, (controller.notice, 'hi-IN'));
    }
  });

  test('session rejection ends the tapped turn and speaks the error', () async {
    await tapIcon();
    api.respond = () => throw const FleetAgentException(FleetFailure.session);
    await say('Where?', 'en');
    expect(controller.phase, AgentPhase.idle);
    expect(controller.voiceOn, isFalse);
    expect(voice.speech.single.$1, controller.notice);
    expect(voice.conversations, isEmpty);
  });

  test('stopping during a pending turn discards late answers and callbacks',
      () async {
    final pending = Completer<FleetReply>();
    api.respond = () => pending.future;
    await tapIcon();
    final turn = say('Where?', 'en');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, hasLength(1));
    await controller.ask('Ignored concurrent turn');
    controller.stop();
    pending.complete(_which);
    await turn;
    voice.transcript('stale speech', 'en');
    await Future<void>.delayed(Duration.zero);
    expect(api.requests, hasLength(1));
    expect(controller.reply, isNull);
    expect(voice.speech, isEmpty);
    expect(voice.conversations, isEmpty);
    expect(controller.phase, AgentPhase.idle);
  });

  test('a missing offline voice leaves the answer readable', () async {
    voice.speakerAvailable = false;
    await controller.ask('How far?');
    expect(controller.reply, _answer);
    expect(controller.notice, contains('offline voice'));
    expect(controller.phase, AgentPhase.idle);
  });

  test('in-app initial silence gives feedback once and then expires quietly',
      () async {
    controller.setLanguage('hi');
    await controller.start();
    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    expect(voice.speech.single, ('सवाल सुनाई नहीं दिया।', 'hi-IN'));
    expectConversation();
    voice.emit(MicEvent.timeout);
    await Future<void>.delayed(Duration.zero);
    expect(voice.speech, hasLength(1));
    expect(api.requests, isEmpty);
    expect(controller.phase, AgentPhase.idle);
    expect(voice.stops, 1);
  });

  test('missing offline voice does not hide the AI API error', () async {
    controller.setLanguage('hi');
    voice.speakerAvailable = false;
    api.enabled = false;
    await tapIcon();
    expect(controller.notice, contains('AI API'));
    expect(controller.notice, contains('ऑफ़लाइन'));
    expect(voice.starts, isEmpty);
  });

  test('selection requires an exact in-range number, never a partial match',
      () {
    const choices = [_car, _bus];
    for (final text in ['Option two.', 'दूसरी', 'नंबर २', 'dos', 'দুই']) {
      expect(spokenChoice(text, choices), 1, reason: text);
    }
    for (final text in [
      'Where is 1?',
      'MH 12',
      '2 or 1',
      'yes',
      'three',
      '0'
    ]) {
      expect(spokenChoice(text, choices), isNull, reason: text);
    }
    expect(spokenChoice('one', const []), isNull);
  });

  test('remove a leading trigger without altering an embedded phrase', () {
    expect(questionWithoutWake(' Hey Fleet-Agent! Where is my car? '),
        'Where is my car?');
    expect(questionWithoutWake('फ़्लीट एजेंट, मेरी गाड़ी कहाँ है?'),
        'मेरी गाड़ी कहाँ है?');
    expect(
        questionWithoutWake('Find Fleet Agent Road'), 'Find Fleet Agent Road');
    expect(speechFor(_answer), _spokenAnswer);
  });
}
