import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/api_options.dart';
import '../models/video_replay.dart';

class LiveVideoSession {
  const LiveVideoSession._(this.id, this.answer, this.window);
  final String id, answer;
  final VideoWindow? window;
  bool get isReplay => window != null;
  static bool validId(String id) =>
      RegExp(r'^[A-Za-z0-9_-]{1,128}$').hasMatch(id);

  factory LiveVideoSession.parse(dynamic data, {VideoReplay? replay}) {
    final id = data is Map ? data['viewerId'] : null;
    final answer = data is Map ? data['answerSdp'] : null;
    if (id is! String ||
        !validId(id) ||
        answer is! String ||
        !answer.startsWith('v=0') ||
        answer.length > 131072) {
      throw const FormatException('Invalid video response');
    }
    return LiveVideoSession._(
        id, answer, replay == null ? null : VideoWindow.parse(data, replay));
  }
}

class CameraTalkSession {
  const CameraTalkSession._(this.viewerId, this.id, this.answer);
  final String viewerId, id, answer;
  String get path => ApiEndpoints.videoTalk(viewerId, id);
}

class LiveVideoService {
  const LiveVideoService(this.client);
  final ApiClient client;

  bool emptyRecording(Object error) => client.matchesError(
      error, 404, RegExp('no recorded footage', caseSensitive: false));

  // A device can acknowledge the window without sending media, including
  // while its GPS connection is going away. This is not an empty archive.
  bool mediaTimeout(Object error) => client.matchesError(error, 503,
      RegExp('Replay device acknowledged no media', caseSensitive: false));

  bool terminalOffline(Object error) => client.matchesError(
      error,
      409,
      RegExp('terminal (is offline|disconnected)|device is offline',
          caseSensitive: false));

  bool stillClosing(Object error) => client.matchesError(
      error,
      409,
      RegExp('previous dashcam session is still closing',
          caseSensitive: false));

  Future<CameraTalkSession> openTalk(
      LiveVideoSession viewer, String offer) async {
    if (viewer.isReplay || !offer.startsWith('v=0') || offer.length > 64000) {
      throw const FormatException('Invalid live microphone request');
    }
    final response = await client.post<dynamic>(
        ApiEndpoints.videoTalk(viewer.id),
        data: {'sdp': offer},
        options: normalWriteOptions(),
        parser: (data) => data);
    final data = response.data;
    final id = data is Map ? data['talkId'] : null;
    final answer = data is Map ? data['answerSdp'] : null;
    if (id is! String || !LiveVideoSession.validId(id)) {
      throw const FormatException('Invalid talk session');
    }
    if (answer is! String ||
        !answer.startsWith('v=0') ||
        answer.length > 131072) {
      await stopTalk(CameraTalkSession._(viewer.id, id, ''));
      throw const FormatException('Invalid talk answer');
    }
    return CameraTalkSession._(viewer.id, id, answer);
  }

  Future<void> renewTalk(CameraTalkSession session) async {
    await client.post<bool>('${session.path}/renew',
        data: const <String, dynamic>{},
        options: normalWriteOptions(),
        parser: (_) => true);
  }

  Future<void> stopTalk(CameraTalkSession session) async {
    try {
      await client.delete<bool>(session.path,
          options: normalWriteOptions(), parser: (_) => true);
    } catch (_) {
      // The local microphone is already off. The server expires lost leases.
    }
  }

  Future<LiveVideoSession> open(int vehicleId, int channel, String offer,
      {VideoReplay? replay}) async {
    if (vehicleId < 1 ||
        channel < 1 ||
        channel > 255 ||
        !offer.startsWith('v=0') ||
        offer.length > 64000) {
      throw const FormatException('Invalid video request');
    }
    final response = await client.post<dynamic>(
        replay == null ? ApiEndpoints.videoLive : ApiEndpoints.videoReplay,
        data: {
          'vehicleId': vehicleId,
          'channel': channel,
          'sdp': offer,
          if (replay == null) 'forceRelay': true else ...replay.request,
        },
        options: heavyReadOptions(),
        parser: (data) => data);
    final payload = response.data;
    try {
      return LiveVideoSession.parse(payload, replay: replay);
    } on FormatException {
      // Negotiation may have allocated a viewer even when the returned
      // answer or window cannot be played. Do not occupy a slot until expiry.
      final id = payload is Map ? payload['viewerId'] : null;
      if (id is String && LiveVideoSession.validId(id)) {
        await _close(id, replay != null);
      }
      rethrow;
    }
  }

  Future<VideoWindow> seek(LiveVideoSession session, VideoReplay target,
      {required bool force}) async {
    _requireReplay(session);
    final response = await client.post<VideoWindow>(
        ApiEndpoints.videoSeek(session.id),
        data: {...target.options, 'force': force},
        options: heavyReadOptions(),
        parser: (data) => VideoWindow.parse(data, target));
    return response.data;
  }

  Future<void> pause(LiveVideoSession session) async {
    _requireReplay(session);
    await client.post<bool>(ApiEndpoints.videoControl(session.id),
        data: const {'action': 'pause'},
        options: normalWriteOptions(),
        parser: (_) => true);
  }

  Future<VideoWindow> resume(
      LiveVideoSession session, VideoReplay target) async {
    _requireReplay(session);
    final response = await client.post<VideoWindow>(
        ApiEndpoints.videoControl(session.id),
        data: {'action': 'resume', 'cursorISO': target.cursorISO},
        options: heavyReadOptions(),
        parser: (data) => VideoWindow.parse(data, target));
    return response.data;
  }

  void _requireReplay(LiveVideoSession session) {
    if (!session.isReplay) throw StateError('Expected a replay viewer');
  }

  Future<void> renew(LiveVideoSession session) async {
    await client.post<bool>(
        ApiEndpoints.videoRenew(session.id, replay: session.isReplay),
        data: const <String, dynamic>{},
        options: normalWriteOptions(),
        parser: (_) => true);
  }

  Future<void> close(LiveVideoSession session) =>
      _close(session.id, session.isReplay);

  Future<void> _close(String id, bool replay) async {
    try {
      await client.delete<bool>(ApiEndpoints.videoViewer(id, replay: replay),
          options: normalWriteOptions(), parser: (_) => true);
    } catch (_) {
      // Offline viewers expire at the server when their lease is not renewed.
    }
  }
}

/// Serialize terminal handoffs. If the user leaves during negotiation, close
/// the late viewer before a replacement can try to open on the same terminal.
class VideoViewerLease {
  VideoViewerLease(this.service, {Future<void>? after})
      : _pending = after ?? Future.value();
  final LiveVideoService service;
  Future<void> _pending;
  LiveVideoSession? _active;
  int _generation = 0;

  Future<LiveVideoSession?> open(int vehicle, int channel, String offer,
      {VideoReplay? replay}) {
    final ready = release();
    final generation = _generation;
    final result = ready.then<LiveVideoSession?>((_) async {
      if (generation != _generation) return null;
      final session =
          await service.open(vehicle, channel, offer, replay: replay);
      if (generation == _generation) return _active = session;
      await service.close(session);
      return null;
    });
    _pending = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  Future<void> release() {
    _generation++;
    final previous = _active;
    _active = null;
    if (previous != null) {
      _pending = _pending.then((_) => service.close(previous));
    }
    return _pending;
  }
}
