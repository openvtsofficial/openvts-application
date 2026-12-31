import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/access/workspace_scope_provider.dart';
import '../../core/platform/platform_time_zone.dart';
import '../../core/providers/app_preferences_provider.dart';
import '../../core/providers/core_providers.dart';
import 'fleet_agent_api.dart';
import 'fleet_conversation.dart';
import 'fleet_voice.dart';
import 'spoken_date.dart';

// The controller outlives the panel, but never a change of account, effective
// permissions, sign-in session or API server.
final fleetAgentControllerProvider =
    ChangeNotifierProvider<FleetAgentController>((ref) {
  ref.watch(workspaceDataScopeProvider);
  final locale = ref
      .watch(appLocalizationPreferencesProvider.select((p) => p.languageCode));
  final cache = ref.watch(localCacheProvider);
  const key = 'openvts_fleet_speech_language';
  return FleetAgentController(
      ref.watch(fleetAgentApiProvider), FleetVoice(), locale,
      preferredLanguage: cache.getString(key), saveLanguage: (value) async {
    await cache.setString(key, value);
  });
});

enum AgentPhase {
  idle,
  checking,
  preparing,
  listening,
  transcribing,
  asking,
  speaking
}

class FleetAgentController extends ChangeNotifier {
  FleetAgentController(this._api, this._voice, this._locale,
      {Future<String> Function() timeZone = PlatformTimeZone.current,
      String? preferredLanguage,
      this.saveLanguage})
      : _timeZone = timeZone,
        language = const {
          'hi',
          'en',
          '',
          'mr',
          'bn',
          'ur',
          'ar',
          'es',
          'fr',
          'pt',
          'de',
          'zh'
        }.contains(preferredLanguage)
            ? preferredLanguage!
            : (_locale == 'hi' ? 'hi' : '');

  final Future<void> Function(String)? saveLanguage;
  FleetControl? control;

  final FleetAgentApi _api;
  final FleetVoice _voice;
  ValueListenable<double> get micLevel => _voice.micLevel;
  final String _locale;
  final Future<String> Function() _timeZone;
  AgentPhase phase = AgentPhase.idle;
  String language;
  bool _floatingEnabled = false;
  bool _floatingBusy = false;
  bool _floatingTurn = false;
  bool get floatingEnabled => _floatingEnabled;
  bool get floatingBusy => _floatingBusy;
  bool get floatingTurn => _floatingTurn;

  int _iconGeneration = 0;

  Future<bool> _setIcon(bool enabled) async {
    // A delayed callback from an earlier icon must never start or stop a
    // newer turn, especially after switching accounts.
    final generation = ++_iconGeneration;
    bool current() => !_disposed && generation == _iconGeneration;
    final ok = await _voice.setFloating(
      enabled,
      hindi: _hindi,
      onTap: () {
        if (enabled && current()) unawaited(startFloatingTurn());
      },
      onDismiss: () {
        if (enabled && current()) cancelFloatingTurn();
      },
      onRemoved: () {
        if (enabled && current()) _removed();
      },
    );
    return ok && current();
  }

  /// The icon holds no recorder. Only a tap, once the native voice panel
  /// is visible, starts a new turn against the current signed-in account.
  Future<bool> setFloating(bool enabled) async {
    if (_disposed || _floatingBusy || (enabled && !ready)) return false;
    if (_floatingEnabled == enabled) return true;
    _floatingBusy = true;
    if (!enabled) cancelFloatingTurn();
    notifyListeners();
    try {
      final changed = await _setIcon(enabled);
      if (_disposed || !changed) return false;
      _floatingEnabled = enabled;
      return true;
    } on PlatformException {
      return false;
    } finally {
      _floatingBusy = false;
      if (!_disposed) notifyListeners();
    }
  }

  void _removed() {
    if (_disposed) return;
    _iconGeneration++;
    _floatingEnabled = false;
    if (_floatingTurn) {
      cancelFloatingTurn();
    } else {
      notifyListeners();
    }
  }

  Future<void> startFloatingTurn() async {
    if (_disposed || _floatingTurn) return;
    if (!_floatingEnabled || _floatingBusy || !ready) {
      await _voice.panelPhase('idle', hindi: _hindi);
      return;
    }
    clear();
    _floatingTurn = true;
    await start();
  }

  // The controller also serves the floating icon and outlives Flutter routes.
  // Stop a direct voice session when its screen disappears, without notifying
  // Riverpod during widget disposal or cancelling a newer tap.
  void leaveScreen() {
    if (_disposed || ready || _floatingTurn) return;
    final generation = _generation;
    scheduleMicrotask(() {
      if (_valid(generation) && !ready && !_floatingTurn) stop();
    });
  }

  void cancelFloatingTurn() {
    if (_floatingTurn && !_disposed) stop();
  }

  bool voiceOn = false;
  bool readAloud = true;
  double progress = 0;
  String question = '';
  String? notice;
  FleetReply? reply;
  String? _zone;
  Timer? _expiry;
  int _generation = 0;
  bool _disposed = false;
  bool _available = false;
  bool _prompted = false;
  bool _waitingForReply = false;
  bool _followUp = false;
  bool _directHindiAnswer = false;
  bool get inConversation => _followUp && phase == AgentPhase.listening;
  int _rephrases = 0;
  bool get ready => phase == AgentPhase.idle;
  bool get _hindi => language == 'hi' || (language.isEmpty && _locale == 'hi');
  String get _missingVoice => _hindi
      ? 'आवाज़ नहीं चल सकी। Android की टेक्स्ट-टू-स्पीच सेटिंग में ऑफ़लाइन आवाज़ इंस्टॉल करें।'
      : 'Audio unavailable. Install an offline voice in Android text-to-speech settings.';
  bool _valid(int generation) => !_disposed && generation == _generation;

  void _set(AgentPhase next) {
    if (_disposed) return;
    if (next != AgentPhase.listening && next != AgentPhase.transcribing) {
      _followUp = false;
      _directHindiAnswer = false;
    }
    if (!kReleaseMode &&
        const bool.fromEnvironment('FLEET_TRACE') &&
        phase != next) {
      // Phase names only. Never log questions, answers, tokens or audio.
      debugPrint('[FleetVoice] ${next.name} ${reply?.kind ?? '-'}');
    }
    phase = next;
    if (_floatingTurn) {
      if (next == AgentPhase.idle) {
        _floatingTurn = false;
        // An unanswered clarification belongs to exactly one panel tap.
        if (reply?.contextToken != null || identical(reply, _askDay)) {
          _expiry?.cancel();
          reply = null;
          question = '';
        }
      }
      unawaited(_voice.panelPhase(next.name,
          hindi: _hindi, conversation: inConversation));
    }
    notifyListeners();
  }

  void _panelError() {
    if (_floatingTurn) unawaited(_voice.panelPhase('error', hindi: _hindi));
  }

  bool get _speak => readAloud || _floatingTurn;

  void setLanguage(String value) {
    if (!ready || voiceOn) return;
    language = value;
    unawaited(saveLanguage?.call(value).catchError((_) {}));
    notifyListeners();
  }

  void toggleSpeaker() {
    readAloud = !readAloud;
    notifyListeners();
  }

  Future<bool> _check(int generation) async {
    if (_available) return true;
    _set(AgentPhase.checking);
    try {
      final enabled = await _api.available();
      if (!_valid(generation)) return false;
      if (!enabled) throw const FleetAgentException(FleetFailure.disabled);
      _available = true;
      return true;
    } on FleetAgentException catch (error) {
      if (_valid(generation)) await _failure(error.reason, generation);
      return false;
    } catch (_) {
      if (_valid(generation)) await _failure(FleetFailure.unknown, generation);
      return false;
    }
  }

  Future<void> start() async {
    if (_disposed || !ready || voiceOn) return;
    _prompted = false;
    _waitingForReply = false;
    _rephrases = 0;
    final generation = ++_generation;
    notice = null;
    _available = false;
    if (!await _check(generation) || !_valid(generation)) return;
    progress = 0;
    voiceOn = true;
    _set(AgentPhase.preparing);
    try {
      await _voice.start(
        language: language,
        progress: (value) {
          if (!_valid(generation)) return;
          progress = value;
          notifyListeners();
        },
        onEvent: (event) {
          if (!_valid(generation)) return;
          switch (event) {
            case MicEvent.decoding:
              if (phase != AgentPhase.listening) return;
              _set(AgentPhase.transcribing);
              unawaited(_pauseVoice());
            case MicEvent.timeout:
              if (phase != AgentPhase.listening) return;
              if (_floatingTurn || _waitingForReply) {
                unawaited(_finish(generation));
              } else {
                unawaited(_noInput(generation));
              }
            case MicEvent.overlong:
              if (phase != AgentPhase.listening) return;
              if (_waitingForReply) {
                // Discard continuous background speech without extending the
                // deadline or closing on a user who still has time to ask.
                unawaited(_listenForReply(conversation: _followUp));
              } else {
                unawaited(_retryShorter(generation));
              }
            case MicEvent.silenced:
              _panelError();
              stop(message: microphoneBusyMessage(_hindi));
            case MicEvent.stopped:
              stop();
            case MicEvent.failed:
              _audioFailed(generation);
          }
        },
        onText: (text, locale) {
          if (!_valid(generation) || phase != AgentPhase.transcribing) return;
          final cleaned = questionWithoutWake(text);
          if ((_floatingTurn || _waitingForReply) &&
              _endConversation.hasMatch(cleaned)) {
            unawaited(_finish(generation));
            return;
          }
          if (_followUp) {
            final report = _directHindiAnswer && locale == 'hi'
                ? _otherReportDay(question, cleaned)
                : null;
            if (report != null) {
              unawaited(ask(report, detectedLanguage: locale));
              return;
            }
            if (fleetControlIntent(cleaned) == null &&
                !_fleetFollowUp(cleaned)) {
              // Drop unrelated or unintelligible speech on the phone.
              // Never ask the server to decide whether the user meant us.
              unawaited(_listenForReply(conversation: true));
              return;
            }
          }
          if (cleaned.isEmpty) {
            unawaited(_noInput(generation));
          } else {
            final dateReply = _awaitingDay;
            if (dateReply && incompleteDayReply(cleaned)) {
              // Do not spend a one-use continuation token on a fragment.
              unawaited(_noInput(generation));
              return;
            }
            final completed = dateReply && identical(reply, _askDay)
                ? completeActivityDay(question, cleaned)
                : null;
            if (dateReply &&
                identical(reply, _askDay) &&
                completed == null &&
                cleaned.split(' ').length <= 3 &&
                !RegExp(r'गाड़ी|कार|कहाँ|कितन|ट्रिप|इंजन|लॉक|बंद|खोल')
                    .hasMatch(cleaned)) {
              // A stray two-word transcription cannot stand in for the
              // original question. Repeat the date prompt at most once.
              unawaited(_noInput(generation));
              return;
            }
            unawaited(ask(completed ?? cleaned, detectedLanguage: locale));
          }
        },
      );
      if (_valid(generation) && phase == AgentPhase.preparing) {
        if (reply?.choices.isNotEmpty == true || _awaitingDay) {
          await _listenForReply();
        } else {
          _set(AgentPhase.listening);
        }
      }
    } catch (error) {
      if (!_valid(generation)) return;
      _panelError();
      final code = error is PlatformException ? error.code : '';
      stop(
          message: switch (code) {
        'microphone_permission' => _hindi
            ? 'Android की सेटिंग में Open VTS को माइक की अनुमति दें।'
            : 'Enable microphone access for Open VTS in Android settings.',
        'service_unavailable' || 'microphone_unavailable' || 'busy' => _hindi
            ? 'माइक अभी उपलब्ध नहीं है। ऐप खोलकर फिर कोशिश करें।'
            : 'Microphone unavailable. Return to the app and try again.',
        _ => _hindi
            ? 'आवाज़ पहचानने का मॉडल लोड नहीं हुआ। फ़ोन में खाली जगह और इंटरनेट कनेक्शन जाँचें।'
            : 'Could not load offline speech. Check storage and your internet connection, then retry.',
      });
    }
  }

  bool get _awaitingDay =>
      identical(reply, _askDay) ||
      (reply?.contextToken != null &&
          reply!.choices.isEmpty &&
          const {
            'आप किस तारीख़ की बात कर रहे हैं?',
            'Aap kis tareekh ki baat kar rahe hain?',
            'Which date do you mean?'
          }.contains(reply?.message));

  Future<void> _retryShorter(int generation) async {
    final message = _hindi
        ? 'सवाल साफ़ नहीं सुन पाया। छोटा सवाल फिर पूछें।'
        : 'I missed that. Please ask a shorter question.';
    notice = message;
    _set(AgentPhase.speaking);
    await _pauseVoice();
    if (!_valid(generation) || phase != AgentPhase.speaking) return;
    final played =
        _speak && await _voice.speak(message, _hindi ? 'hi-IN' : 'en-IN');
    if (!_valid(generation) || phase != AgentPhase.speaking) return;
    if (played && !_prompted) {
      _prompted = true;
      await _listenForReply(
          conversation: !_awaitingDay && reply?.contextToken == null);
      return;
    }
    await _finish(generation);
  }

  Future<void> _noInput(int generation) async {
    // A second fragment after a clarification is not a cancellation. Keep
    // the day/choice mode and remaining time without replaying the prompt.
    if (_waitingForReply && _prompted) {
      return _listenForReply(conversation: _followUp);
    }
    if (!_prompted && (_awaitingDay || reply?.contextToken != null)) {
      _prompted = true;
      final picking = reply!.choices.isNotEmpty;
      final prompt = _awaitingDay
          ? (_hindi
              ? 'किस दिन की रिपोर्ट चाहिए? आज की बात या कल की बात बोलें।'
              : 'Which day? Say today or yesterday.')
          : picking && confirmationQuestion(reply) != null
              ? (_hindi ? 'हाँ या नहीं बोलें।' : 'Please say yes or no.')
              : picking
                  ? (_hindi
                      ? 'विकल्प का नंबर फिर बोलें।'
                      : 'Please say the option number again.')
                  : (_hindi ? 'जी, पूछिए।' : 'Go ahead.');
      _set(AgentPhase.speaking);
      await _pauseVoice();
      if (!_valid(generation)) return;
      if (_speak && !await _voice.speak(prompt, _hindi ? 'hi-IN' : 'en-IN')) {
        if (!_valid(generation) || phase != AgentPhase.speaking) return;
        notice = _missingVoice;
        _panelError();
        return _finish(generation);
      }
      if (!_valid(generation) || phase != AgentPhase.speaking) return;
      await _listenForReply();
      return;
    }
    final missed =
        _hindi ? 'सवाल सुनाई नहीं दिया।' : 'I didn’t hear a question.';
    notice ??= missed;
    if (!_prompted && _speak) {
      _prompted = true;
      _set(AgentPhase.speaking);
      await _pauseVoice();
      if (!_valid(generation)) return;
      final played = await _voice.speak(missed, _hindi ? 'hi-IN' : 'en-IN');
      if (!_valid(generation)) return;
      if (played) return _listenForReply(conversation: true);
      notice = _missingVoice;
      _panelError();
    }
    await _finish(generation);
  }

  Future<void> declineConfirmation() async {
    if (confirmationQuestion(reply) == null) return;
    final generation = _generation;
    _expiry?.cancel();
    reply = null;
    question = '';
    notice = null;
    _prompted = false;
    if (voiceOn || phase == AgentPhase.speaking) await _pauseVoice();
    await _finish(generation);
  }

  Future<void> ask(String input,
      {String? detectedLanguage, int? choice}) async {
    if (!ready &&
        !(phase == AgentPhase.transcribing && detectedLanguage != null) &&
        !((phase == AgentPhase.listening || phase == AgentPhase.speaking) &&
            choice != null)) {
      return;
    }
    final text = input.trim();
    control = null;
    final options = reply?.choices ?? const <FleetChoice>[];
    if (choice == null && confirmationQuestion(reply) != null) {
      final decision = confirmationAnswer(text);
      if (decision == false) return declineConfirmation();
      if (decision == true) choice = 0;
    }
    choice ??= spokenChoice(text, options);
    if (choice != null && (choice < 0 || choice >= options.length)) return;
    if (choice == null && text.isEmpty) return;
    final generation = _generation;
    final context = reply?.contextToken;
    final dateFollowUp = context != null && choice == null && _awaitingDay;
    final token = choice == null ? null : options[choice].token;
    if (context == null) question = text;
    notice = null;
    _expiry?.cancel();
    reply = null; // The server consumes continuation tokens exactly once.
    final interruptSpeech = phase == AgentPhase.speaking;
    _set(AgentPhase.asking);
    if (voiceOn || interruptSpeech) await _pauseVoice();
    if (!_valid(generation) ||
        !await _check(generation) ||
        !_valid(generation)) {
      return;
    }
    _set(AgentPhase.asking);
    try {
      final zone = context != null ? _zone! : await _timeZone();
      if (!_valid(generation)) return;
      _zone = zone;
      final locale = detectedLanguage?.isNotEmpty == true
          ? detectedLanguage!
          : (language.isEmpty ? _locale : language);
      final relativeDay = dateFollowUp ? explicitReportDay(text) : null;
      final request = relativeDay != null
          ? (relativeDay == 'कल' ? 'yesterday' : 'today')
          : detectedLanguage != null && (context == null || dateFollowUp)
              ? normalizeSpokenReport(text, now: DateTime.now())
              : text;
      final action = _floatingTurn || (context == null && token == null)
          ? fleetControlIntent(text)
          : null;
      // The floating panel has no trusted vehicle review surface.
      control = _floatingTurn ? null : action;
      final hi = _hindi ||
          locale.startsWith('hi') ||
          RegExp(r'[\u0900-\u097f]|\b(?:gadi|gaadi)\b').hasMatch(text);
      final prompt = action != null || (context == null && token == null)
          ? _localPrompt(text, detectedLanguage, action, hi)
          : null;
      final result = prompt ??
          await _api.query(
            text: token != null ? '' : request,
            timeZone: zone,
            uiLocale: locale,
            contextToken: context,
            choiceToken: token,
          );
      if (!_valid(generation)) return;
      reply = result;
      if (!kReleaseMode &&
          const bool.fromEnvironment('FLEET_TRACE') &&
          result.kind == 'clarify') {
        debugPrint('[FleetOptions] ${result.choices.length}');
      }
      if (control != null) {
        _expiry = Timer(const Duration(seconds: 60), () {
          if (!identical(result, reply)) return;
          control = null;
          reply = null;
          question = '';
          notifyListeners();
        });
      }
      if (result.contextToken != null) {
        _expiry = Timer(const Duration(minutes: 5), () {
          reply = null;
          notice = _hindi
              ? 'विकल्प चुनने का समय खत्म हो गया। फिर से पूछें।'
              : 'Selection expired. Please ask again.';
          notifyListeners();
        });
      }
      // A generic request to rephrase has no continuation token. It still
      // invites a spoken reply. Bound retries in case of background speech.
      final rephrase = result.kind == 'clarify' && result.contextToken == null;
      final continuing =
          result.contextToken != null || (rephrase && _rephrases < 2);
      if (_speak && FleetVoice.supported) {
        _set(AgentPhase.speaking);
        final spoken = speechFor(result,
            voiceQuestion: detectedLanguage != null,
            continuing: continuing && voiceOn);
        final ok = await _voice.speak(spoken, result.language);
        if (!_valid(generation) || !identical(reply, result)) return;
        if (!ok) {
          notice = _missingVoice;
          _panelError();
        }
      }
      // Only an explicit voice session may reopen the mic. This also covers
      // a manual choice during that session. Vehicle reviews require the user
      // to return to the main UI with the mic off.
      if (!voiceOn || !_speak || notice != null || result.kind == 'review') {
        return _finish(generation);
      }
      _prompted = false;
      if (continuing) {
        if (rephrase) _rephrases++;
        return _listenForReply();
      }
      // Once repeated generic prompts have reached their bound, accept
      // only a fresh fleet question. Never forward room speech as a reply.
      if (!rephrase) _rephrases = 0;
      _directHindiAnswer = result.kind == 'answer' &&
          context == null &&
          token == null &&
          detectedLanguage == 'hi';
      await _listenForReply(conversation: true);
    } on FleetAgentException catch (error) {
      if (_valid(generation)) await _failure(error.reason, generation);
    } catch (_) {
      if (_valid(generation)) await _failure(FleetFailure.unknown, generation);
    }
  }

  static const _askDay = FleetReply(
      kind: 'clarify',
      language: 'hi',
      message: 'किस तारीख़ की रिपोर्ट चाहिए? जैसे, कल की बात या आज की बात।');

  // Short-circuit only unambiguous local navigation or a prompt to repeat.
  // Never invent measurements or choose one day out of two.
  static FleetReply? _localPrompt(
      String text, String? language, FleetControl? action, bool hindi) {
    if (action != null) {
      return FleetReply(
        kind: 'review',
        language: hindi ? 'hi' : 'en',
        message: action == FleetControl.immobilize
            ? (hindi
                ? 'फ़्यूल लॉक लगाने के लिए Open VTS में गाड़ी जाँचकर पुष्टि करें। अभी कमांड नहीं भेजी गई है।'
                : 'Review and confirm immobilization in Open VTS. No command has been sent.')
            : (hindi
                ? 'फ़्यूल लॉक खोलने के लिए Open VTS में गाड़ी जाँचकर पुष्टि करें। अभी कमांड नहीं भेजी गई है।'
                : 'Review and confirm fuel restoration in Open VTS. No command has been sent.'),
      );
    }
    if (language == 'hi' &&
        RegExp(r'(?:^| )कल ').hasMatch(text) &&
        RegExp(r'(?:कितने (?:घंटे|किलोमीटर)|कितनी देर) (?:चलेगी|चलेगा)[।?]?$')
            .hasMatch(text)) {
      return const FleetReply(
          kind: 'clarify',
          language: 'hi',
          message:
              'आने वाले कल की दूरी या समय पहले से नहीं बता सकता। बीते दिन की रिपोर्ट के लिए पूछें, कल गाड़ी कितनी चली थी?');
    }
    if (RegExp(r'(?:^| )(?:कल और आज|आज और कल)(?: |$)').hasMatch(text) &&
        RegExp(r'किलोमीटर|किमी|घंटे|मिनट|उपयोग|ट्रिप|सारांश').hasMatch(text)) {
      return const FleetReply(
          kind: 'clarify',
          language: 'hi',
          message:
              'एक बार में एक दिन की रिपोर्ट मिलती है। आज या बीते कल में से एक दिन चुनकर सवाल दोबारा पूछें।');
    }
    // A missing date for a generic activity question is a local date
    // clarification. Keep the requested metric, including on single-car
    // accounts where asking for the vehicle again would be redundant.
    if (language == 'hi' && canVerifyActivityDay(text)) {
      return _askDay;
    }
    if (missingActivityUnit(text)) {
      return const FleetReply(
          kind: 'clarify',
          language: 'hi',
          message:
              'दूरी, चलने का समय या ट्रिप की संख्या? दिन के साथ पूरा सवाल फिर से बोलें।');
    }
    return null;
  }

  // "और आज?" can change one day in a completed, generic vehicle report.
  // Round-trip through the same grammar used for date clarifications so
  // a name, another date or any extra instruction cannot carry over.
  static String? _otherReportDay(String previous, String followUp) {
    final next = RegExp(r'^और (आज|कल)[।?]?$').firstMatch(followUp)?[1];
    if (next == null) return null;
    final original = previous.replaceFirst(RegExp(r'[।?]$'), '');
    final day = RegExp(r'^मेरी गाड़ी (?:ने |का इंजन )?(आज|कल) कितन')
        .firstMatch(original)?[1];
    if (day == null || day == next) return null;
    final template = original.replaceFirst('$day ', '');
    if (completeActivityDay(template, day) != original) return null;
    return completeActivityDay(template, next);
  }

  static final _endConversation = RegExp(
    r"^(?:बस|बस इतना ही|धन्यवाद|शुक्रिया|ठीक है|रहने दो|thank you|thanks|stop listening|cancel|that['’]?s all|goodbye|bas|shukriya)[.!?।]*$",
    caseSensitive: false,
  );

  // During the open follow-up window keep unrelated conversation local.
  static final _subject = RegExp(
    r'(?:^|\s)(?:गाड़ी|गाडी|कार|वाहन|ट्रक|बाइक)(?:\s|$|[?।,.!])|\b(?:car|vehicle|truck|bike|fleet|gaadi|gadi)\b',
    caseSensitive: false,
  );
  static final _question = RegExp(
    r'कहाँ|कहां|कितन|बताओ|बताइए|क्या|कब|कैसी|चल रही|खड़ी|खडी|चली|किस जगह|किधर|'
    r'\b(?:where|how|what|when|show|tell|kitn[aei]|kahan|kahaan|batao|kidhar)\b|^is\b|'
    r'कुठे|किती|কোথায়|কত|کہاں|کتن|أين|كم|哪里|多少|dónde|cuánt|où|combien|wo ist|wie viel|onde|quantos',
    caseSensitive: false,
  );
  static final _metric = RegExp(
    r'किलोमीटर|किमी|किलो मीटर|दूरी|लोकेशन|ट्रिप|स्पीड|रफ़्तार|रफ्तार|माइलेज|इंजन|ईंधन|इग्निशन|ओडोमीटर|ड्राइविंग|सारांश|कितने घंटे|कितनी देर चली|कितनी चली|कितना चला|'
    r'\b(?:km|kilomet(?:er|re)s?|distance|speed|location|mileage|trips?|fuel|engine|ignition|odometer|utili[sz]ation|summary|how many hours|how far|driving time|running time|kitni chali|kitna chala)\b|'
    r'गाडीचे|किलोमिटर|গাড়ি|কিলোমিটার|گاڑی|کلومیٹر|سيار|مركبة|كيلومتر|车辆|汽车|公里|'
    r'\b(?:coche|vehículo|kilómetros|voiture|véhicule|kilomètres|fahrzeug|kilometer|carro|veículo|quilômetros)\b',
    caseSensitive: false,
  );

  static bool _fleetFollowUp(String text) {
    if (text.isEmpty) return false;
    final asking = _question.hasMatch(text);
    final metric = _metric.hasMatch(text);
    return (asking && (_subject.hasMatch(text) || metric)) ||
        (metric && text.split(RegExp(r'\s+')).length <= 4);
  }

  void _audioFailed(int generation) {
    if (!_valid(generation)) return;
    _panelError();
    stop(
        message: _hindi
            ? 'आवाज़ सुनना बंद हो गया। माइक जाँचकर फिर कोशिश करें।'
            : 'Voice input stopped. Check your microphone and try again.');
  }

  Future<void> _pauseVoice() async {
    final generation = _generation;
    try {
      await _voice.pause();
    } on PlatformException {
      _audioFailed(generation);
    }
  }

  Future<void> _stopVoice() async {
    try {
      await _voice.stop();
    } on PlatformException {
      // Android may already have closed the panel and its audio channel.
    }
  }

  Future<void> _listenForReply({bool conversation = false}) async {
    final generation = _generation;
    _waitingForReply = true;
    _followUp = conversation;
    _set(AgentPhase.listening);
    try {
      await _voice.resume(
          conversation: conversation,
          dayReply: _awaitingDay,
          choices: reply?.choices.isNotEmpty == true);
    } on PlatformException {
      _audioFailed(generation);
    }
  }

  Future<void> _failure(FleetFailure reason, int generation) async {
    _available = false;
    final message = failureMessage(reason, _hindi);
    notice = message;
    if (_speak && FleetVoice.supported) {
      _set(AgentPhase.speaking);
      final spoken = await _voice.speak(message, _hindi ? 'hi-IN' : 'en-IN');
      if (!_valid(generation)) return;
      if (!spoken) {
        notice = '$message\n$_missingVoice';
      } else if (voiceOn &&
          (reason == FleetFailure.invalid ||
              reason == FleetFailure.busy ||
              reason == FleetFailure.network)) {
        // Retry only on a fresh question, never replay the failed request.
        _expiry?.cancel();
        reply = null;
        _prompted = false;
        return _listenForReply(conversation: true);
      }
    }
    if (!_valid(generation)) return;
    _panelError();
    if (reason == FleetFailure.disabled || reason == FleetFailure.session) {
      stop(message: notice);
    } else {
      await _finish(generation);
    }
  }

  Future<void> _finish(int generation) async {
    if (!_valid(generation)) return;
    // Invalidate callbacks before native teardown can deliver a final
    // stopped or transcription event for the previous panel.
    final closing = ++_generation;
    try {
      if (voiceOn) {
        voiceOn = false;
        await _stopVoice();
      }
    } finally {
      if (_valid(closing)) _set(AgentPhase.idle);
    }
  }

  void clear() {
    if (!ready) return;
    control = null;
    _expiry?.cancel();
    reply = null;
    question = '';
    notice = null;
    notifyListeners();
  }

  void stop({String? message}) {
    _generation++;
    if (control != null) {
      control = null;
      question = '';
      reply = null;
      _expiry?.cancel();
    }
    _api.cancelPending();
    voiceOn = false;
    notice = message;
    unawaited(_stopVoice());
    _set(AgentPhase.idle);
  }

  @override
  void dispose() {
    _disposed = true;
    _expiry?.cancel();
    _api.cancelPending();
    if (voiceOn || phase == AgentPhase.speaking) unawaited(_stopVoice());
    if (_floatingTurn) unawaited(_voice.panelPhase('idle', hindi: _hindi));
    if (_floatingEnabled || _floatingBusy) unawaited(_setIcon(false));
    super.dispose();
  }
}
