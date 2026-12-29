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
    final next = VideoViewerLease(service, after: lease.release());
    final replacement = next.open(7, 2, sdp, replay: recording);
    reply.complete();
    expect(await first, isNull);
    expect((await replacement)!.isReplay, isTrue);
    await lease.release();
    await next.release();
    await next.release();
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

  test('selected local GPS instant drives the historical channel and cursor',
      () async {
    final day = DateTime(2026, 12, 28);
    final point = day.add(const Duration(hours: 19, minutes: 51, seconds: 12));
    final interval = VideoReplay.forMap(
        day, day.add(const Duration(hours: 20)), point,
        speed: 16, hd: true);
    expect(interval.speed, 10);
    expect(interval.atFix(interval.to).offset, interval.length - 1001);
    expect(interval.atFix(day.subtract(const Duration(minutes: 1))).offset, 0);
    expect(interval.cursor, point);
    final service = api((req) {
      if (req.method == 'POST') {
        expect(req.uri.path, '/video/replay');
        expect(req.data['channel'], 2);
        expect(req.data['cursorISO'], point.toUtc().toIso8601String());
        expect(req.data['fromISO'], day.toUtc().toIso8601String());
        expect(req.data['quality'], 'hd');
      }
      return {...answer, ...window(interval)};
    });
    await service.close(await service.open(7, 2, sdp, replay: interval));
    final longDay = VideoReplay.forMap(day, day.add(const Duration(hours: 25)),
        day.add(const Duration(hours: 24, minutes: 21)));
    expect(longDay.length, const Duration(hours: 24).inMilliseconds);
    expect(longDay.cursor, day.add(const Duration(hours: 24, minutes: 21)));
  });

  test(
      'video cursor follows actual fix times even with duplicate or missing GPS',
      () {
    final route = VideoRouteTimeline([
      start,
      null,
      recording.at(60000).cursor,
      recording.at(60000).cursor,
      recording.at(180000).cursor,
    ]);
    expect(route.indexAt(start), 0);
    expect(route.indexAt(recording.at(59000).cursor), 0);
    expect(route.indexAt(recording.at(60000).cursor), 3);
    expect(route.indexAt(recording.at(179000).cursor), 3);
    expect(route.indexAt(recording.to), 4);
    expect(route.indexAt(start), 0);
    expect(VideoRouteTimeline([null]).indexAt(start), isNull);
  });

  test(
      'live intercom uses the owning viewer and never accepts a replay session',
      () async {
    final paths = <String>[];
    final service = api((req) {
      paths.add('${req.method} ${req.uri.path}');
      if (req.uri.path.endsWith('/talk')) {
        expect(req.data, {'sdp': sdp});
        return {'talkId': 'talk-2', 'answerSdp': sdp};
      }
      return {...answer, ...window(recording)};
    });
    final replay = LiveVideoSession.parse({...answer, ...window(recording)},
        replay: recording);
    await expectLater(service.openTalk(replay, sdp), throwsFormatException);
    final viewer = await service.open(7, 2, sdp);
    final talk = await service.openTalk(viewer, sdp);
    await service.renewTalk(talk);
    await service.stopTalk(talk);
    await service.close(viewer);
    expect(paths, [
      'POST /video/live',
      'POST /video/live/cam-1/talk',
      'POST /video/live/cam-1/talk/talk-2/renew',
      'DELETE /video/live/cam-1/talk/talk-2',
      'DELETE /video/live/cam-1',
    ]);
  });

  test('invalid talk answer releases the intercom without dropping the viewer',
      () async {
    final paths = <String>[];
    final service = api((req) {
      paths.add(req.uri.path);
      return {'talkId': 'test', 'answerSdp': 'invalid'};
    });
    await expectLater(service.openTalk(LiveVideoSession.parse(answer), sdp),
        throwsFormatException);
    expect(paths, ['/video/live/cam-1/talk', '/video/live/cam-1/talk/test']);
    expect(
        service.terminalOffline(const ApiException(
            statusCode: 409, message: 'Replay terminal is offline')),
        isTrue);
    expect(
        service.terminalOffline(const ApiException(
            statusCode: 409, message: 'Replay viewer limit reached')),
        isFalse);
  });

  test('recording missing and device not sending video are distinct results',
      () {
    final service = api((_) => answer);
    const timeout = ApiException(
        statusCode: 503,
        message:
            'Replay device acknowledged no media; check its connection and recording');
    expect(service.emptyRecording(timeout), isFalse);
    expect(service.mediaTimeout(timeout), isTrue);
    expect(
        service.mediaTimeout(const ApiException(
            statusCode: 503, message: 'Service unavailable')),
        isFalse);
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
