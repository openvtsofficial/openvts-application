import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/api_options.dart';

class LiveVideoSession {
  const LiveVideoSession(this.id, this.answer);
  final String id, answer;
  factory LiveVideoSession.parse(dynamic data) {
    final id = data is Map ? data['viewerId'] : null;
    final answer = data is Map ? data['answerSdp'] : null;
    if (id is! String ||
        !RegExp(r'^[A-Za-z0-9_-]{1,128}$').hasMatch(id) ||
        answer is! String ||
        !answer.startsWith('v=0') ||
        answer.length > 131072) {
      throw const FormatException('Invalid video response');
    }
    return LiveVideoSession(id, answer);
  }
}

class LiveVideoService {
  const LiveVideoService(this.client);
  final ApiClient client;

  Future<LiveVideoSession> open(
      int vehicleId, int channel, String offer) async {
    if (vehicleId < 1 ||
        channel < 1 ||
        channel > 255 ||
        !offer.startsWith('v=0') ||
        offer.length > 131072) {
      throw const FormatException('Invalid video request');
    }
    final response = await client.post<LiveVideoSession>(ApiEndpoints.videoLive,
        data: {
          'vehicleId': vehicleId,
          'channel': channel,
          'sdp': offer,
          'forceRelay': true
        },
        options: normalWriteOptions(),
        parser: LiveVideoSession.parse);
    return response.data;
  }

  Future<void> renew(LiveVideoSession session) async {
    await client.post<bool>(ApiEndpoints.videoRenew(session.id),
        data: const <String, dynamic>{},
        options: normalWriteOptions(),
        parser: (_) => true);
  }

  Future<void> close(LiveVideoSession session) async {
    try {
      await client.delete<bool>(ApiEndpoints.videoViewer(session.id),
          options: normalWriteOptions(), parser: (_) => true);
    } catch (_) {
      // Offline viewers also expire at the server when their lease is not renewed.
    }
  }
}
