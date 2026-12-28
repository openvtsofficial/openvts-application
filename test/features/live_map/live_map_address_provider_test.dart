import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/core/api/api_response.dart';
import 'package:open_vts/core/providers/core_providers.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/live_map/controllers/live_map_address_provider.dart';
import 'package:open_vts/shared/models/user_role.dart';
import 'package:open_vts/shared/models/vehicle_summary.dart';

const _vehicle = VehicleSummary(
    id: '4',
    imei: 'tracker',
    name: 'One',
    plateNumber: 'AB',
    status: 'running',
    speed: 18,
    latitude: -23.45698,
    longitude: 77.21);

AuthState _account(String id, {bool demo = false}) => AuthState.authenticated(
    CurrentUser(id: id, name: 'User', email: '', role: UserRole.user),
    isDemo: demo);

class _Auth extends StateNotifier<AuthState> implements AuthController {
  _Auth() : super(_account('a'));
  void change(AuthState value) => state = value;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Api extends ApiClient {
  _Api() : super(Dio());
  final calls =
      <({String path, Map<String, dynamic> query, CancelToken token})>[];
  Completer<String>? delay;
  String address = 'Test street';
  bool failed = false;

  @override
  Future<ApiResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    required T Function(dynamic json) parser,
  }) async {
    calls.add((path: endpoint, query: queryParameters!, token: cancelToken!));
    if (failed) throw StateError('unavailable');
    final result = delay == null ? address : await delay!.future;
    return ApiResponse(success: true, data: parser({'address': result}));
  }
}

class _Panel {
  final api = _Api();
  final auth = _Auth();
  late final scope = ProviderContainer(overrides: [
    authControllerProvider.overrideWith((_) => auth),
    apiClientProvider.overrideWithValue(api),
  ]);
  ProviderSubscription<AsyncValue<String?>>? subscription;
  void select(VehicleSummary row) {
    final previous = subscription;
    subscription = scope.listen(liveMapAddressProvider(row), (_, __) {});
    previous?.close();
  }

  String? get address => subscription!.read().valueOrNull;
}

void main() {
  setUp(() => dotenv.testLoad(fileInput: 'USE_MOCK_DATA=false'));

  test('no request for invalid, blocked, demo or signed-out positions', () {
    fakeAsync((clock) {
      final panel = _Panel();
      for (final v in [
        _vehicle.copyWith(licenseBlocked: true),
        _vehicle.copyWith(serviceBlocked: true),
        _vehicle.copyWith(hasValidLocation: false),
        _vehicle.copyWith(latitude: double.nan),
        _vehicle.copyWith(longitude: 181),
        _vehicle.copyWith(latitude: 0, longitude: 0),
      ]) {
        panel.select(v);
        clock.elapse(const Duration(seconds: 1));
        expect(panel.address, isNull);
      }
      panel.auth.change(_account('a', demo: true));
      panel.select(_vehicle);
      clock.elapse(const Duration(seconds: 1));
      panel.auth.change(const AuthState.unauthenticated());
      clock.elapse(const Duration(seconds: 1));
      expect(panel.address, isNull);
      expect(panel.api.calls, isEmpty);
      panel.scope.dispose();
    });
  });

  test('selection debounce, GPS jitter and continuous movement are bounded',
      () {
    fakeAsync((clock) {
      final panel = _Panel();
      panel.select(_vehicle);
      clock.elapse(const Duration(milliseconds: 200));
      panel.select(_vehicle.copyWith(latitude: -23.47891));
      clock.elapse(const Duration(milliseconds: 149));
      expect(panel.api.calls, isEmpty);
      clock.elapse(const Duration(milliseconds: 1));
      final initial = panel.api.calls.single;
      expect(initial.path, '/geocoding/reverse');
      expect(initial.query, {'lat': -23.478, 'lng': 77.21});
      expect(panel.address, 'Test street');
      panel.select(_vehicle.copyWith(latitude: -23.47816, longitude: 77.2101));
      expect(panel.address, 'Test street');
      panel.api.address = 'New street';
      for (var i = 1; i <= 15; i++) {
        panel.select(_vehicle.copyWith(latitude: 20.0001 + i / 100));
        clock.elapse(const Duration(milliseconds: 999));
        expect(panel.api.calls, hasLength(1));
        expect(panel.address, isNull);
        clock.elapse(const Duration(milliseconds: 1));
      }
      expect(panel.api.calls, hasLength(2));
      expect(panel.api.calls.last.query['lat'], 20.15);
      expect(panel.address, 'New street');
      panel.select(_vehicle.copyWith(latitude: -23.4788));
      clock.flushMicrotasks();
      expect(panel.address, 'Test street');
      expect(panel.api.calls, hasLength(2));
      panel.scope.dispose();
    });
  });

  test('unmounted panels cancel timers and ignore in-flight responses', () {
    fakeAsync((clock) {
      final panel = _Panel()..select(_vehicle);
      panel.subscription!.close();
      clock.elapse(const Duration(seconds: 1));
      expect(panel.api.calls, isEmpty);
      final old = panel.api.delay = Completer<String>();
      panel.select(_vehicle);
      clock.elapse(const Duration(seconds: 1));
      final token = panel.api.calls.single.token;
      panel.api.delay = null;
      panel.select(_vehicle.copyWith(imei: 'replacement'));
      clock.elapse(Duration.zero);
      expect(token.isCancelled, isTrue);
      old.complete('Previous address');
      clock.flushMicrotasks();
      expect(panel.address, isNull);
      clock.elapse(const Duration(seconds: 1));
      expect(panel.address, 'Test street');
      expect(panel.api.calls, hasLength(2));
      panel.scope.dispose();
    });
  });

  test('account switch drops cached values and failures fall back silently',
      () {
    fakeAsync((clock) {
      final panel = _Panel()..select(_vehicle);
      clock.elapse(const Duration(seconds: 1));
      expect(panel.address, 'Test street');
      panel.api.failed = true;
      panel.auth.change(_account('b'));
      expect(panel.address, isNull);
      clock.elapse(const Duration(seconds: 35));
      expect(panel.address, isNull);
      expect(panel.subscription!.read().hasError, isFalse);
      expect(panel.api.calls, hasLength(2));
      panel.scope.dispose();
    });
  });
}
