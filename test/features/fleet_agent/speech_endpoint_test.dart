import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/fleet_agent/speech_endpoint.dart';

void main() {
  final near = Float32List(1280)..fillRange(0, 1280, .1);
  final background = Float32List(1280)..fillRange(0, 1280, .02);
  void feed(SpeechEndpoint e, Float32List f, int n, {bool speech = true}) {
    for (var i = 0; i < n; i++) {
      e.add(f, speech: speech);
    }
  }

  test('nearby question ends despite continued lower-level speech', () {
    final e = SpeechEndpoint();
    feed(e, near, 18);
    feed(e, background, 11);
    expect(e.ended, isFalse);
    e.add(background, speech: true);
    expect(e.ended, isTrue);
    expect(e.tooLong, isFalse);
  });
  test('clicks, short pauses and leading noise do not end a sentence', () {
    final e = SpeechEndpoint();
    feed(e, background, 130, speech: false);
    feed(e, near, 2);
    feed(e, background, 25);
    expect(e.ended, isFalse);
    expect(e.tooLong, isFalse);
    feed(e, near, 6);
    feed(e, background, 7);
    feed(e, near, 1);
    feed(e, background, 6);
    expect(e.ended, isFalse);
  });
  test('unbroken multi-speaker input expires without a partial result', () {
    final e = SpeechEndpoint();
    feed(e, near, 112);
    expect(e.tooLong, isFalse);
    e.add(Float32List(640), speech: true);
    expect(e.tooLong, isTrue);
    expect(e.ended, isFalse);
  });
  test('sub-frame boundaries cannot alter the end of the question', () {
    final e = SpeechEndpoint();
    feed(e, near, 17);
    for (int i = 0; i < 12; ++i) {
      e.add(Float32List.sublistView(background, 0, 160), speech: true);
      e.add(Float32List.sublistView(background, 160), speech: true);
    }
    expect(e.ended, isTrue);
  });
}
