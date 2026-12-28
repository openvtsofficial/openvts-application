import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/core/api/api_exception.dart';
import 'package:open_vts/features/live_map/models/video_replay.dart';
import 'package:open_vts/features/live_map/services/live_video_service.dart';
import 'package:open_vts/shared/models/vehicle_camera.dart';

void main() {
  final start = DateTime.parse('2026-12-28T19:51:12.234987+05:30');
  final recording =
      VideoReplay(start, start.add(const Duration(minutes: 5)), hd: true);
  const sdp = 'v=0\r\nm=video 9 UDP/TLS/RTP/SAVPF 102\r\n';
  const answer = {'viewerId': 'cam-1', 'answerSdp': sdp};
  Map<String, dynamic> window(VideoReplay selection) => {
        'windowFromISO': selection.cursorISO,
        'windowToISO': selection.at(selection.offset + 30000).cursorISO,
        'quality': selection.hd ? 'hd' : 'optimized',
        'speed': selection.speed,
      };

  LiveVideoService api(
      FutureOr<Map<String, dynamic>> Function(RequestOptions) reply) {
    final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
    addTearDown(dio.close);
    dio.interceptors.add(InterceptorsWrapper(onRequest: (req, h) async {
      final payload = await reply(req);
      h.resolve(Response(requestOptions: req, statusCode: 201, data: {
        'status': 'success',
        'data': {'action': true, 'data': payload}
      }));
    }));
    return LiveVideoService(ApiClient(dio));
  }

  test(
      'KeepCam profile and channel are preserved for primary and separate terminals',
      () {
    const terminal = '123456789012';
    for (final integrated in [true, false]) {
      final cameras = VehicleCamera.parse({
        'videoDashcam': {
          'profile': 'teltonika-keepcam',
          'terminalImei': terminal,
          'useVehicleImei': integrated,
          'channels': [
            {'channel': 1, 'name': 'Front camera'}
          ]
        }
      }, integrated ? terminal : 'different-tracker');
      expect(cameras.single.isTeltonika, isTrue);
      expect(cameras.single.number, 1);
      expect(
          VideoReplay.recent(start, hd: cameras.single.isTeltonika)
              .request['quality'],
          'hd');
    }
  });

  test(
      'Android microseconds round trip through millisecond V2 windows without rejecting HTTP 201',
      () {
    expect(recording.cursorISO, '2026-12-28T14:21:12.234Z');
    final initial = VideoWindow.parse({
      'windowFromISO': '2026-12-28T14:21:12.234Z',
      'windowToISO': '2026-12-28T14:21:42.234Z',
    }, recording);
    expect(initial.needsNext(recording.at(19999)), isFalse);
    expect(initial.needsNext(recording.at(20000)), isTrue);
    final last = recording.at(recording.length - 15000);
    expect(VideoWindow.parse(window(last), last).needsNext(last), isFalse);
    expect(recording.at(-1).cursor, recording.from);
    expect(recording.at(recording.length + 100).ended, isTrue);
  });

  test('reject invalid ranges, speeds and out-of-scope windows', () {
    expect(() => VideoReplay(start, start), throwsFormatException);
    expect(() => VideoReplay(start, start.add(const Duration(hours: 25))),
        throwsFormatException);
    expect(() => recording.at(10, speed: 3), throwsFormatException);
    expect(
        () => VideoWindow.parse(
            {...window(recording), 'windowToISO': 'invalid'}, recording),
        throwsFormatException);
    expect(() => VideoWindow.parse(window(recording.at(10000)), recording),
        throwsFormatException);
    expect(
        () => VideoWindow.parse({
              ...window(recording),
              'windowToISO':
                  start.add(const Duration(hours: 2)).toIso8601String()
            }, recording),
        throwsFormatException);
  });

  test(
      'replay opens, pauses, resumes, seeks, renews and closes on the authenticated replay paths',
      () async {
    final requests = <RequestOptions>[];
    final target = recording.at(98000, speed: 2, hd: false);
    final service = api((req) {
      requests.add(req);
      if (req.uri.path.endsWith('/seek')) return window(target);
      return {...answer, ...window(recording)};
    });
    final session = await service.open(7, 2, sdp, replay: recording);
    expect(session.isReplay, isTrue);
    await service.pause(session);
    await service.resume(session, recording);
    await service.seek(session, target, force: true);
    await service.renew(session);
    await service.close(session);
    expect(requests.map((req) => '${req.method} ${req.uri.path}'), [
      'POST /video/replay',
      'POST /video/replay/cam-1/control',
      'POST /video/replay/cam-1/control',
      'POST /video/replay/cam-1/seek',
      'POST /video/replay/cam-1/renew',
      'DELETE /video/replay/cam-1'
    ]);
    expect(requests.first.data,
        {'vehicleId': 7, 'channel': 2, 'sdp': sdp, ...recording.request});
    expect(requests[1].data, {'action': 'pause'});
    expect(requests[2].data,
        {'action': 'resume', 'cursorISO': recording.cursorISO});
    expect(requests[3].data, {
      'force': true,
      'cursorISO': target.cursorISO,
      'speed': 2,
      'quality': 'optimized'
    });
  });

  test('fresh selection closes a delayed live viewer before opening playback',
      () async {
    final opened = Completer<void>(), reply = Completer<void>();
    final order = <String>[];
    final service = api((req) async {
      order.add('${req.method} ${req.uri.path}');
      if (req.uri.path == '/video/live') {
        opened.complete();
        await reply.future;
      }
      return {...answer, ...window(recording)};
    });
    final lease = VideoViewerLease(service);
    final first = lease.open(7, 1, sdp);
    await opened.future;
    final replacement = lease.open(7, 1, sdp, replay: recording);
    reply.complete();
    expect(await first, isNull);
    expect((await replacement)!.isReplay, isTrue);
    await lease.release();
    await lease.release();
    expect(order, [
      'POST /video/live',
      'DELETE /video/live/cam-1',
      'POST /video/replay',
      'DELETE /video/replay/cam-1'
    ]);
  });

  test('malformed playback window releases its allocated viewer', () async {
    final requests = <String>[];
    final service = api((req) {
      requests.add('${req.method} ${req.uri.path}');
      return answer;
    });
    await expectLater(
        service.open(7, 1, sdp, replay: recording), throwsFormatException);
    expect(requests, ['POST /video/replay', 'DELETE /video/replay/cam-1']);
  });

  test('only explicit missing footage should trigger a quality fallback', () {
    final service = api((_) => answer);
    final req = RequestOptions(path: '/video/replay');
    expect(
        service.emptyRecording(DioException(
            requestOptions: req,
            response: Response(requestOptions: req, statusCode: 404, data: {
              'data': {
                'message':
                    'No recorded footage for this channel, time and quality.'
              }
            }))),
        isTrue);
    for (final code in [401, 403, 409, 503]) {
      expect(
          service.emptyRecording(
              ApiException(statusCode: code, message: 'No recorded footage')),
          isFalse);
    }
    expect(
        service.emptyRecording(
            const ApiException(statusCode: 404, message: 'Viewer expired')),
        isFalse);
  });
}
