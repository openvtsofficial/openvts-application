import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/features/live_map/services/live_video_service.dart';
import 'package:open_vts/features/superadmin/services/superadmin_vehicle_service.dart';
import 'package:open_vts/shared/models/vehicle_camera.dart';

void main() {
  const imei = '013800138000';
  const settings = {
    'terminalImei': imei,
    'channels': [
      {'channel': 1, 'name': 'Front'},
      {'channel': 1},
      {'channel': 2},
      {'channel': 0}
    ]
  };
  const meta = {
    'videoDashcam': settings,
    'tag': 'A',
    'limit': 4,
    'custom': {'units': 'km'}
  };
  test('V2 metadata binds video to the correct tracker and profile', () {
    expect(VehicleCamera.parse(meta, imei).map((c) => c.number), [1, 2]);
    expect(VehicleCamera.parse(meta, 'other'), isEmpty);
    expect(
        VehicleCamera.parse({
          'videoDashcam': {...settings, 'profile': 'invalid'}
        }, imei),
        isEmpty);
    expect(
        VehicleCamera.parse({
          'videoDashcam': {...settings, 'useVehicleImei': false}
        }, 'separate-tracker'),
        hasLength(2));
    final parsed =
        SuperadminVehicleService(ApiClient(Dio())).parseVehicleDetailsPayload({
      'vehicle': {'imei': imei, 'vehicleMeta': meta}
    });
    expect(parsed.cameras.first.name, 'Front');
  });
  test(
      'plain metadata form never stringifies the reserved camera or structured fields',
      () {
    expect(editableVehicleFields(meta), {'tag': 'A'});
    expect(
        vehicleMetadataForSave(
            meta, {'tag': 'B', 'videoDashcam': 'text', 'custom': 'text'}),
        {
          'tag': 'B',
          'limit': 4,
          'custom': {'units': 'km'}
        });
  });
  test(
      'single authorized session opens, renews and releases on the V2 endpoints',
      () async {
    final requests = <RequestOptions>[];
    final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
    dio.interceptors.add(InterceptorsWrapper(onRequest: (req, h) {
      requests.add(req);
      h.resolve(Response(requestOptions: req, statusCode: 200, data: {
        'action': true,
        'data': {'viewerId': 'viewer-1', 'answerSdp': 'v=0\r\n'}
      }));
    }));
    final service = LiveVideoService(ApiClient(dio));
    final session = await service.open(18, 1, 'v=0\r\n');
    await service.renew(session);
    await service.close(session);
    expect(requests.map((r) => '${r.method} ${r.uri.path}'), [
      'POST /video/live',
      'POST /video/live/viewer-1/renew',
      'DELETE /video/live/viewer-1'
    ]);
    expect(requests.first.data['vehicleId'], 18);
    expect(requests.first.data['forceRelay'], true);
    expect(service.open(18, 0, 'v=0'), throwsFormatException);
    expect(
        () => LiveVideoSession.parse(
            {'viewerId': '../session', 'answerSdp': 'v=0'}),
        throwsFormatException);
    dio.close();
  });
}
