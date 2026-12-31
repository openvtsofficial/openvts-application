import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/fleet_agent/conversation_window.dart';

void main() {
  test('ambient sounds cannot extend the original window', () {
    var elapsed = Duration.zero;
    final timer = ConversationWindow(elapsed: () => elapsed);
    expect(timer.beginOrContinue(), const Duration(seconds: 20));
    elapsed += const Duration(seconds: 17);
    expect(timer.beginOrContinue(), const Duration(seconds: 3));
    elapsed += const Duration(seconds: 3);
    expect(timer.beginOrContinue(), Duration.zero);
    expect(timer.overrun, isFalse);
    elapsed += const Duration(milliseconds: 8999);
    expect(timer.overrun, isFalse);
    elapsed += const Duration(milliseconds: 1);
    expect(timer.overrun, isTrue);
    timer.clear();
    expect(timer.beginOrContinue(), const Duration(seconds: 20));
    expect(timer.overrun, isFalse);
  });

  test('a successful spoken reply resets the full follow-up time', () {
    var elapsed = Duration.zero;
    final timer = ConversationWindow(elapsed: () => elapsed);
    for (var i = 0; i < 4; i++) {
      expect(timer.beginOrContinue(), const Duration(seconds: 20));
      elapsed += const Duration(seconds: 19);
      expect(timer.beginOrContinue(), const Duration(seconds: 1));
      elapsed += const Duration(seconds: 12);
      timer.clear();
    }
  });

  test('a soft Hindi onset is preserved after 18 seconds of silence', () {
    final history = ReplyAudioHistory();
    final quiet = Float32List(800);
    for (var i = 0; i < 360; i++) {
      history.add(quiet, checkDay: false);
    }
    history.add(Float32List.fromList([.1, .5]), checkDay: false);
    final speech = Float32List.fromList([1, 2]);
    final result = history.restore(18 * 16000 + 2, speech);
    expect(result.length, 8002);
    expect(result.skip(7999), [.5, 1, 2]);
    history.clear();
    expect(history.restore(2, speech), same(speech));
  });

  test('brief date replies are checked once per sound, even late', () {
    final history = ReplyAudioHistory();
    final quiet = Float32List(800);
    for (var i = 0; i < 370; i++) {
      history.add(quiet, checkDay: true);
      expect(history.takeBriefReply(), isNull);
    }
    final word = Float32List(800)..fillRange(0, 800, .25);
    for (var i = 0; i < 5; i++) {
      history.add(word, checkDay: true);
    }
    for (var i = 0; i < 10; i++) {
      expect(history.takeBriefReply(), isNull);
      history.add(quiet, checkDay: true);
    }
    final audio = history.takeBriefReply()!;
    expect(audio.where((v) => v == .25), hasLength(4000));
    history.add(quiet, checkDay: true);
    expect(history.takeBriefReply(), isNull);
    history.clear();
    expect(history.takeBriefReply(), isNull);
  });
}
