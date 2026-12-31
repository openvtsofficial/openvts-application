import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'speech_worker_stub.dart' if (dart.library.ffi) 'speech_worker.dart';
import 'voice_models.dart';

enum MicEvent { decoding, timeout, overlong, silenced, stopped, failed }

String microphoneBusyMessage(bool hindi) => hindi
    ? 'माइक से आवाज़ नहीं मिल रही। कॉल या दूसरे ऐप की रिकॉर्डिंग खत्म करें और फ़ोन का माइक जाँचें।'
    : 'No microphone signal. Check microphone access and finish any call or recording in another app.';

class FleetVoice {
  static const _channel = MethodChannel('openvts/fleet_voice');
  static bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<bool> _panel(String method, [Map<String, Object>? args]) async {
    if (!supported) return false;
    try {
      return await _channel.invokeMethod<bool>(method, args) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      // An optional Android indicator should never interrupt the voice turn.
      return false;
    }
  }

  static const _floating = MethodChannel('openvts/fleet_floating');
  static Future<bool> canReview() => _panel('canReview');
  static Future<bool> panelAllowed() => _panel('panelAllowed');
  static Future<bool> openPanelSettings() => _panel('panelSettings');

  // Tapping the shortcut is the only way to open the native panel. This
  // channel carries no PCM or account data and outlives an individual turn.
  Future<bool> setFloating(
    bool enabled, {
    required bool hindi,
    required VoidCallback onTap,
    required VoidCallback onDismiss,
    required VoidCallback onRemoved,
  }) async {
    if (!supported) return false;
    _floating.setMethodCallHandler(enabled
        ? (call) async {
            switch (call.method) {
              case 'tap':
                onTap();
              case 'dismiss':
                onDismiss();
              case 'removed':
                _floating.setMethodCallHandler(null);
                onRemoved();
            }
          }
        : null);
    final ok =
        await _panel('setFloating', {'enabled': enabled, 'hindi': hindi});
    if (!ok && enabled) _floating.setMethodCallHandler(null);
    return ok;
  }

  Future<void> panelPhase(String phase,
      {required bool hindi, bool conversation = false}) async {
    await _panel('panelPhase',
        {'phase': phase, 'hindi': hindi, 'conversation': conversation});
  }

  ReceivePort? _events;
  SendPort? _worker;
  VoiceModels? _models;
  Completer<void>? _loading;
  bool _capturing = false;
  bool _meterVisible = true;
  final micLevel = ValueNotifier<double>(-1);
  Timer? _levelExpiry;

  void _resetLevel() {
    _levelExpiry?.cancel();
    _levelExpiry = null;
    micLevel.value = -1;
  }

  Future<void> start({
    required String language,
    required void Function(double) progress,
    required void Function(MicEvent) onEvent,
    required void Function(String, String) onText,
  }) async {
    _resetLevel();
    final models = _models = VoiceModels();
    final directory = await models.prepare(progress, language: language);
    models.cancel();
    if (_models != models) return;

    final events = _events = ReceivePort();
    final ready = _loading = Completer<void>();
    events.listen((dynamic message) {
      if (_events != events) {
        if (message is SendPort) message.send('close');
        events.close();
        if (!ready.isCompleted) ready.complete();
        return;
      }
      switch (message) {
        case SendPort port:
          _worker = port;
          ready.complete();
        case ('level', double level):
          if (!_capturing || !_meterVisible) return;
          micLevel.value = level.clamp(0.0, 1.0).toDouble();
          // Clear a stale reading if Android stops delivering mic frames.
          _levelExpiry?.cancel();
          _levelExpiry = Timer(const Duration(milliseconds: 750), _resetLevel);
        case ('replyWindow', int milliseconds):
          if (_capturing && !_meterVisible) {
            unawaited(_panel('replyWindow', {'remainingMs': milliseconds}));
          }
        case 'decoding':
          _capturing = false;
          _resetLevel();
          onEvent(MicEvent.decoding);
        case (String text, String locale):
          onText(text, locale);
        case 'overlong':
          _capturing = false;
          _resetLevel();
          onEvent(MicEvent.overlong);
        case 'timeout':
          onEvent(MicEvent.timeout);
        default:
          if (!ready.isCompleted) {
            ready.completeError(PlatformException(code: 'models'));
          } else {
            onEvent(MicEvent.failed);
          }
      }
    });
    await Isolate.spawn(speechWorker, (directory, language, events.sendPort),
        onError: events.sendPort, onExit: events.sendPort);
    await ready.future.timeout(const Duration(seconds: 40));
    if (_events != events) return;
    _channel.setMethodCallHandler((call) async {
      if (_events != events) return;
      switch (call.method) {
        case 'meterVisible':
          _meterVisible = call.arguments == true;
          _worker?.send(('meter', _meterVisible));
          if (!_meterVisible) _resetLevel();
        case 'pcm':
          if (_capturing) _worker?.send(call.arguments as Uint8List);
        case 'silenced':
          if (!_capturing) return;
          _capturing = false;
          _resetLevel();
          onEvent(MicEvent.silenced);
        case 'stopped':
          onEvent(MicEvent.stopped);
        case 'error':
          onEvent(MicEvent.failed);
      }
    });
    _worker!.send('question');
    _capturing = true;
    await _channel.invokeMethod<bool>('start');
  }

  Future<void> pause() async {
    _capturing = false;
    _resetLevel();
    if (supported) await _channel.invokeMethod<void>('pause');
  }

  Future<void> resume(
      {bool choices = false,
      bool conversation = false,
      bool dayReply = false}) async {
    _resetLevel();
    if (_worker == null) return;
    // Every reply gets the same inactivity budget. Keep date and choice
    // recognition independent of the timeout, including late responses.
    _worker!.send(choices
        ? 'choices'
        : dayReply
            ? 'day'
            : conversation
                ? 'conversation'
                : 'reply');
    _capturing = true;
    await _channel.invokeMethod<void>('resume');
  }

  Future<bool> speak(String text, String language) async {
    if (!supported) return false;
    bool played = false;
    final speakerWorker = _worker;
    try {
      played = await _channel.invokeMethod<bool>('speak', {
            'text': text,
            'locale': language,
          }) ??
          false;
      if (played && identical(speakerWorker, _worker)) {
        speakerWorker?.send('answered');
      }
      return played;
    } on PlatformException {
      return false;
    } finally {
      if (!kReleaseMode && const bool.fromEnvironment('FLEET_TRACE')) {
        debugPrint('[FleetPlayback] ${played ? 'complete' : 'failed'}');
      }
    }
  }

  Future<void> stop() async {
    _capturing = false;
    _resetLevel();
    _models?.cancel();
    _models = null;
    final events = _events;
    _events = null;
    if (events != null) {
      _channel.setMethodCallHandler(null);
      // A cancellation during model load must still release the native
      // recognizer once the isolate sends its command port.
      if (_worker != null || _loading?.isCompleted == true) {
        _worker?.send('close');
        events.close();
      }
    }
    _worker = null;
    if (supported) await _channel.invokeMethod<void>('stop');
  }
}
