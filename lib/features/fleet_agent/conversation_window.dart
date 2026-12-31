import 'dart:math' as math;
import 'dart:typed_data';

import 'speech_endpoint.dart';

/// Stopwatch time is monotonic. Unrelated speech and local decoding do not
/// buy extra time to submit a new request. Only a genuine answer resets it.
class ConversationWindow {
  ConversationWindow({Duration Function()? elapsed})
      : _elapsed = elapsed ?? _clock;
  static final _watch = Stopwatch()..start();
  static Duration _clock() => _watch.elapsed;
  static const duration = Duration(seconds: 20);
  // An utterance begun just before the deadline has the same upper bound
  // as a question started immediately after the answer.
  static const _finishSpeaking =
      Duration(seconds: SpeechEndpoint.limit ~/ 16000);
  final Duration Function() _elapsed;
  Duration? _deadline;

  Duration beginOrContinue() {
    final now = _elapsed();
    final deadline = _deadline ??= now + duration;
    return deadline > now ? deadline - now : Duration.zero;
  }

  bool get overrun =>
      _deadline != null && _elapsed() >= _deadline! + _finishSpeaking;
  void clear() {
    _deadline = null;
  }
}

/// Only retain the lead-in while waiting for the Hindi speech detector.
/// Freeze it on detection so a long utterance cannot displace its first word.
class ReplyAudioHistory {
  static const _rate = 16000;
  final _samples = Float32List(3 * _rate);
  int _base = 0;
  int _used = 0;
  int? _lastSignal;

  void add(Float32List audio, {required bool checkDay}) {
    // The worker feeds at most 80 ms per chunk. Shift about once per second.
    if (_used + audio.length > _samples.length) {
      const keep = 2 * _rate;
      _samples.setRange(0, keep, _samples, _used - keep);
      _base += _used - keep;
      _used = keep;
    }
    _samples.setAll(_used, audio);
    _used += audio.length;
    if (!checkDay) return;
    var energy = 0.0;
    for (final value in audio) {
      energy += value * value;
    }
    if (energy > 0.003 * 0.003 * audio.length) _lastSignal = _base + _used;
  }

  /// A very short "kal" or "aaj" can fall below the VAD's duration cutoff.
  /// Decode once after a pause. The recognizer still checks word confidence,
  /// signal and trailing silence. Do not keep decoding an old sound.
  Float32List? takeBriefReply() {
    final end = _lastSignal;
    if (end == null || _base + _used - end < _rate ~/ 2) return null;
    _lastSignal = null;
    return Float32List.sublistView(
        _samples, math.max(0, _used - 2 * _rate), _used);
  }

  Float32List restore(int start, Float32List speech) {
    final offset = start - _base;
    if (offset <= 0 || offset > _used) return speech;
    final count = math.min(offset, _rate ~/ 2);
    return Float32List(speech.length + count)
      ..setRange(0, count, _samples, offset - count)
      ..setAll(count, speech);
  }

  void clear() {
    _samples.fillRange(0, _samples.length, 0);
    _base = _used = 0;
    _lastSignal = null;
  }
}
