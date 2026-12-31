import 'dart:typed_data';

/// Additional endpoint for a user-initiated voice turn in a noisy room. Silero may
/// count other voices as continuous speech even after the nearer voice stops.
/// Only invoked after activation. Does not identify speakers or store audio.
class SpeechEndpoint {
  static const _frame = 1280; // 80 ms at 16 kHz.
  static const limit = 9 * 16000;
  int _spoken = 0;
  int _quiet = 0;
  int _used = 0;
  double _sum = 0;
  double _high = 0, _second = 0, _third = 0;

  bool get tooLong => _spoken >= limit;
  bool get ended => _quiet >= 12 && _spoken >= 16000 * 1.6;

  void add(Float32List samples, {required bool speech}) {
    if (!speech && _spoken == 0) return;
    _spoken += samples.length;
    for (final sample in samples) {
      _sum += sample * sample;
      if (++_used < _frame) continue;
      // Use the third highest frame to reject isolated clicks. The final
      // ~1 s must be at least 11 dB below that sustained foreground level.
      final power = _sum / _frame;
      _sum = 0;
      _used = 0;
      if (power > _high) {
        _third = _second;
        _second = _high;
        _high = power;
      } else if (power > _second) {
        _third = _second;
        _second = power;
      } else if (power > _third) {
        _third = power;
      }
      _quiet = _third > 0.0001 && power * 13 < _third ? _quiet + 1 : 0;
    }
  }
}
