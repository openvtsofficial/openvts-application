import 'dart:async';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:sherpa_onnx/sherpa_onnx.dart' as onnx;

import 'conversation_window.dart';
import 'hindi_recognizer.dart';
import 'speech_endpoint.dart';

/// Lives only for a user-started microphone turn. Release every native
/// recognizer when the visible panel or the in-app recording closes.
Future<void> speechWorker((String, String, SendPort) config) async {
  final (directory, language, output) = config;
  final commands = ReceivePort();
  final engine = _SpeechEngine(output);
  try {
    onnx.initBindings();
    engine.init(directory, language);
    output.send(commands.sendPort);
    await for (final command in commands) {
      if (command == 'close') break;
      if (command == 'answered') {
        engine._window.clear();
      } else if (command == 'question' ||
          command == 'reply' ||
          command == 'choices' ||
          command == 'day' ||
          command == 'conversation') {
        engine.reset(
            reply: command != 'question',
            choices: command == 'choices',
            dayReply: command == 'day');
      } else if (command case ('meter', bool visible)) {
        engine.setMeterVisible(visible);
      } else if (command is Uint8List) {
        for (var i = 0; i < command.length && engine._active; i += 2560) {
          engine.audio(Uint8List.sublistView(
              command, i, math.min(command.length, i + 2560)));
        }
      }
    }
  } catch (_) {
    output.send('error');
  } finally {
    commands.close();
    engine.dispose();
  }
}

class _SpeechEngine {
  _SpeechEngine(this.output);
  final SendPort output;
  onnx.VoiceActivityDetector? _vad;
  onnx.OfflineRecognizer? _recognizer;
  HindiRecognizer? _hindi;
  bool _active = false;
  SpeechEndpoint _endpoint = SpeechEndpoint();
  bool _choices = false;
  bool _dayReply = false;
  static const _rate = 16000;
  ReplyAudioHistory? _history;
  bool _reply = false;
  final _window = ConversationWindow();
  Timer? _timeout;
  void _expireConversation() {
    if (!_active || !_reply) return;
    // Finish an utterance that began just before expiry, but do not
    // listen indefinitely while a TV or nearby speaker keeps talking.
    if (_vad!.isDetected() && !_window.overrun) {
      _timeout = Timer(const Duration(milliseconds: 200), _expireConversation);
      return;
    }
    _active = false;
    output.send('timeout');
  }

  int _samples = 0;
  int _levelSamples = 0;
  double _energy = 0;
  bool _meterVisible = true;

  void setMeterVisible(bool visible) {
    _meterVisible = visible;
    _levelSamples = 0;
    _energy = 0;
  }

  void init(String dir, String language) {
    _vad = onnx.VoiceActivityDetector(
      config: onnx.VadModelConfig(
        sileroVad: onnx.SileroVadModelConfig(
          model: '$dir/silero_vad.onnx',
          minSilenceDuration: 0.85,
          minSpeechDuration: 0.13,
          maxSpeechDuration: 15,
          threshold: 0.4,
        ),
        debug: false,
      ),
      bufferSizeInSeconds: 22,
    );
    if (language == 'hi') {
      _hindi = HindiRecognizer(dir);
      _history = ReplyAudioHistory();
      return;
    }
    _recognizer = onnx.OfflineRecognizer(onnx.OfflineRecognizerConfig(
      model: onnx.OfflineModelConfig(
        whisper: onnx.OfflineWhisperModelConfig(
          encoder: '$dir/base-encoder.int8.onnx',
          decoder: '$dir/base-decoder.int8.onnx',
          language: language,
          task: 'transcribe',
        ),
        tokens: '$dir/base-tokens.txt',
        modelType: 'whisper',
        numThreads: 3,
        debug: false,
      ),
    ));
  }

  void _closeDecoder() {
    _hindi?.dispose();
    _hindi = null;
    _recognizer?.free();
    _recognizer = null;
  }

  void reset(
      {required bool reply, required bool choices, bool dayReply = false}) {
    _timeout?.cancel();
    _reply = reply;
    if (_reply) {
      final remaining = _window.beginOrContinue();
      output.send(('replyWindow', remaining.inMilliseconds));
      _timeout = Timer(remaining, _expireConversation);
    } else {
      _window.clear();
    }
    _dayReply = dayReply && !choices && _hindi != null;
    _choices = choices;
    _vad!.reset();
    _history?.clear();
    _samples = 0;
    _levelSamples = 0;
    _energy = 0;
    _endpoint = SpeechEndpoint();
    _active = true;
  }

  void audio(Uint8List bytes) {
    if (!_active) return;
    final pcm = ByteData.sublistView(bytes);
    final samples = Float32List(bytes.length ~/ 2);
    for (int i = 0; i < samples.length; i++) {
      samples[i] = pcm.getInt16(2 * i, Endian.little) / 32768.0;
    }
    if (_meterVisible) {
      for (final sample in samples) {
        _energy += sample * sample;
      }
      _levelSamples += samples.length;
    }
    if (_levelSamples >= _rate * 0.16) {
      final power = _energy / _levelSamples;
      // Reserve zero for digital silence, not normal room ambience.
      final level = power == 0
          ? 0.0
          : ((10 * math.log(power) / math.ln10 + 65) / 50).clamp(0.01, 1.0);
      output.send(('level', level));
      _energy = 0;
      _levelSamples = 0;
    }
    _listen(samples);
  }

  void _listen(Float32List samples) {
    final vad = _vad!;
    if (!_choices && _history != null && !vad.isDetected()) {
      _history!.add(samples, checkDay: _dayReply);
    }
    _samples += samples.length;
    vad.acceptWaveform(samples);
    if (vad.isEmpty()) {
      _endpoint.add(samples, speech: vad.isDetected());
      if (_endpoint.tooLong) {
        _discardLongTurn();
        return;
      }
      if (_endpoint.ended && vad.isDetected()) vad.flush();
    }
    if (vad.isEmpty()) {
      final sample =
          _dayReply && !vad.isDetected() ? _history?.takeBriefReply() : null;
      if (sample != null) {
        final day =
            _hindi!.recognizeDayReply(sample, requireTrailingPause: true);
        if (day != null) {
          _active = false;
          _history?.clear();
          output.send('decoding');
          output.send((day, 'hi'));
          return;
        }
      }
      if (!_reply &&
          (_samples > 19 * _rate ||
              (_samples > 7 * _rate && !vad.isDetected()))) {
        _active = false;
        output.send('timeout');
      }
      return;
    }
    final segment = vad.front();
    final audio = segment.samples;
    vad.pop();
    _decode(_history?.restore(segment.start, audio) ?? audio);
  }

  void _discardLongTurn() {
    _active = false;
    _history?.clear();
    _vad!.reset();
    output.send('overlong');
  }

  void _decode(Float32List audio) {
    // Never truncate a long utterance into a shorter, different request.
    if (audio.length >= SpeechEndpoint.limit) {
      _discardLongTurn();
      return;
    }
    _active = false;
    _history?.clear();
    output.send('decoding');
    if (_hindi != null) {
      final text = (_dayReply && audio.length <= 2.6 * _rate
              ? _hindi!.recognizeDayReply(audio)
              : null) ??
          _hindi!.recognize(audio, choices: _choices);
      output.send((text, 'hi'));
      return;
    }
    final stream = _recognizer!.createStream();
    try {
      stream.setOption(key: 'max_tokens_per_second', value: '24');
      stream.acceptWaveform(samples: audio, sampleRate: _rate);
      _recognizer!.decode(stream);
      final result = _recognizer!.getResult(stream);
      output.send((result.text.trim(), result.lang));
    } finally {
      stream.free();
    }
  }

  void dispose() {
    _timeout?.cancel();
    _history?.clear();
    _closeDecoder();
    _vad?.free();
  }
}
