import 'package:dio/dio.dart';

import '../../config/app_config.dart';
import '../../storage/token_storage.dart';
import '../api_options.dart';
import '../transient_failure.dart';

/// Absorb one brief radio drop on ordinary authenticated JSON reads. A
/// request that already spent several seconds waiting should surface its
/// normal retry UI instead of silently doubling the timeout.
class ApiErrorInterceptor extends Interceptor {
  ApiErrorInterceptor(this._dio, this._storage);

  final Dio _dio;
  final TokenStorage _storage;
  static const _started = 'openvts.readStarted';
  static const _retried = 'openvts.readRetried';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.method == 'GET' &&
        options.data == null &&
        options.responseType == ResponseType.json &&
        (options.receiveTimeout ==
                const Duration(seconds: AppConfig.receiveTimeoutSeconds) ||
            options.receiveTimeout == sessionReceiveTimeout) &&
        options.extra['authSessionGeneration'] != null) {
      options.extra.putIfAbsent(_started, () => Stopwatch()..start());
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    final request = err.requestOptions;
    final elapsed = request.extra[_started];
    bool current() =>
        request.cancelToken?.isCancelled != true &&
        _storage.cachedActiveSession != null &&
        _storage.sessionGeneration == request.extra['authSessionGeneration'];
    if (elapsed is! Stopwatch ||
        elapsed.elapsed >= const Duration(seconds: 4) ||
        request.extra[_retried] == true ||
        !isTransientFailure(err) ||
        !current()) {
      return handler.next(err);
    }

    request.extra[_retried] = true;
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!current()) return handler.next(err);
    try {
      handler.resolve(await _dio.fetch<dynamic>(request));
    } on DioException catch (retryError) {
      // The nested fetch already passed through the remaining interceptors.
      handler.reject(retryError);
    } catch (_) {
      // The client may have been closed during a server switch.
      handler.next(err);
    }
  }
}
