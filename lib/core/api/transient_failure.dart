import 'dart:async';

import 'package:dio/dio.dart';

import 'api_exception.dart';

/// Temporary transport failures only. Never retry a rejected credential,
/// permission denial, cancellation, bad certificate or malformed response.
bool isTransientFailure(Object error) {
  if (error is TimeoutException) return true;
  if (error is DioException) {
    if (error.requestOptions.extra['sessionInvalidated'] == true ||
        error.response?.headers['retry-after'] != null) {
      return false;
    }
    return switch (error.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        true,
      DioExceptionType.badResponse =>
        _temporaryStatus(error.response?.statusCode),
      _ => false,
    };
  }
  return error is ApiException && _temporaryStatus(error.statusCode);
}

bool _temporaryStatus(int? status) =>
    const {408, 502, 503, 504}.contains(status);
