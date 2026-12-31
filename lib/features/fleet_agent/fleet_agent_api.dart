import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart' show Options;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:unorm_dart/unorm_dart.dart' as unorm;

import '../../core/providers/core_providers.dart';
import '../../core/storage/token_storage.dart';
import '../auth/controllers/auth_controller.dart';

final fleetAgentApiProvider = Provider<FleetAgentApi>((ref) {
  final storage = ref.watch(tokenStorageProvider);
  final generation = storage.sessionGeneration;
  final owner = ref.watch(authControllerProvider.select((state) {
    final user = state.user;
    if (!state.hasVerifiedAccess ||
        user == null ||
        !user.role.isUserWorkspace) {
      return null;
    }
    return (user.id, user.role);
  }));
  final api = FleetAgentApi(
    baseUrl: ref.watch(apiBaseUrlProvider),
    renew: () async {
      // Only public discovery metadata goes through the app's single-flight
      // refresh interceptor. Never give it transcripts or one-use selections.
      if (generation != storage.sessionGeneration) return;
      final dio = ref.read(dioProvider);
      await dio.get<dynamic>('/user/ai-agent/v1/availability',
          options: Options(
              followRedirects: false, headers: {'Cache-Control': 'no-store'}));
    },
    activeSession: () {
      final session = storage.cachedActiveSession;
      if (generation != storage.sessionGeneration ||
          session == null ||
          owner != (session.user.id, session.role)) {
        return null;
      }
      return session;
    },
  );
  // A new login by the same user also retires any pending voice conversation.
  final unsubscribe = storage.listenToSession(() {
    if (generation != storage.sessionGeneration) ref.invalidateSelf();
  });
  ref.onDispose(unsubscribe);
  ref.onDispose(api.close);
  return api;
});

enum FleetFailure { disabled, invalid, session, quota, busy, network, unknown }

class FleetAgentException implements Exception {
  const FleetAgentException(this.reason);
  final FleetFailure reason;
}

class FleetChoice {
  const FleetChoice({required this.label, required this.token});

  final String label;
  final String token;
}

final _token = RegExp(r'^[a-f0-9]{32}$');
final _locale = RegExp(r'^[a-zA-Z]{2,3}(?:-[a-zA-Z]{2,8}){0,2}$');
final _unsafeText = RegExp(
  r'[\u0000-\u0008\u000b-\u001f\u007f\u202a-\u202e\u2066-\u2069]',
);
final _unsafeLabel = RegExp(
  r'[\p{Cc}\p{Cf}\p{Cs}\p{Default_Ignorable_Code_Point}\u2028\u2029]',
  unicode: true,
);
const _malformed = FleetAgentException(FleetFailure.unknown);

class FleetReply {
  const FleetReply({
    required this.kind,
    required this.language,
    required this.message,
    this.contextToken,
    this.choices = const [],
  });

  final String kind;
  final String language;
  final String message;
  final String? contextToken;
  final List<FleetChoice> choices;

  factory FleetReply.fromJson(Map<String, dynamic> data) {
    final kind = data['kind'];
    final language = data['language'];
    final message = data['message'];
    final context = data['contextToken'];
    final options = data['choices'];
    if (kind is! String ||
        !const {'answer', 'clarify', 'unsupported', 'unavailable'}
            .contains(kind) ||
        language is! String ||
        !_locale.hasMatch(language) ||
        message is! String ||
        message.trim().isEmpty ||
        (context != null &&
            (kind != 'clarify' ||
                context is! String ||
                !_token.hasMatch(context)))) {
      throw _malformed;
    }
    final choices = <FleetChoice>[];
    if (options != null) {
      if (context == null ||
          options is! List ||
          options.isEmpty ||
          options.length > 5) {
        throw _malformed;
      }
      // Never ask the user to select one of two indistinguishable options.
      final labels = <String>{};
      final tokens = <String>{context};
      for (final option in options) {
        if (option is! Map) throw _malformed;
        final label = option['label'];
        final token = option['token'];
        if (label is! String ||
            label.isEmpty ||
            label.length > 140 ||
            label != label.trim() ||
            _unsafeLabel.hasMatch(label) ||
            token is! String ||
            !_token.hasMatch(token) ||
            !tokens.add(token)) {
          throw _malformed;
        }
        final key =
            unorm.nfkc(label).toLowerCase().replaceAll(RegExp(r'\s'), '');
        if (key.isEmpty || !labels.add(key)) throw _malformed;
        choices.add(FleetChoice(label: label, token: token));
      }
    }
    return FleetReply(
      kind: kind,
      language: language,
      message: message.trim(),
      contextToken: context,
      choices: List.unmodifiable(choices),
    );
  }
}

/// Dedicated transport: a one-use selection cannot be replayed by the app's
/// normal retry/refresh interceptors. Keep all transcripts out of diagnostics.
class FleetAgentApi {
  FleetAgentApi({
    required String baseUrl,
    required RoleSession? Function() activeSession,
    Future<void> Function()? renew,
    http.Client? client,
  })  : _base = '${baseUrl.replaceFirst(RegExp(r'/+$'), '')}/user/ai-agent/v1',
        _renew = renew,
        _activeSession = activeSession,
        _client = client ?? http.Client();

  final String _base;
  final Future<void> Function()? _renew;
  final RoleSession? Function() _activeSession;
  final http.Client _client;
  Completer<void>? _pending;
  bool _closed = false;

  Future<bool> available() async {
    final data = await _request();
    final tools = data['tools'];
    if (data['enabled'] is! bool || tools is! List) throw _malformed;
    return data['enabled'] == true &&
        tools.any(const {
          'location',
          'distance',
          'overspeedCount',
          'visitCount',
          'eta',
        }.contains);
  }

  Future<FleetReply> query({
    required String text,
    required String timeZone,
    required String uiLocale,
    String? contextToken,
    String? choiceToken,
  }) async {
    text = text.trim();
    uiLocale = uiLocale.replaceAll('_', '-');
    if (text.runes.length > 1000 ||
        _unsafeText.hasMatch(text) ||
        (choiceToken == null ? text.isEmpty : text.isNotEmpty) ||
        timeZone.isEmpty ||
        timeZone.length > 80 ||
        !_locale.hasMatch(uiLocale) ||
        (contextToken != null && !_token.hasMatch(contextToken)) ||
        (choiceToken != null &&
            (contextToken == null || !_token.hasMatch(choiceToken)))) {
      throw const FleetAgentException(FleetFailure.invalid);
    }
    final data = await _request({
      'text': text,
      'timeZone': timeZone,
      'uiLocale': uiLocale,
      if (contextToken != null) 'contextToken': contextToken,
      if (choiceToken != null) 'choiceToken': choiceToken,
    });
    return FleetReply.fromJson(data);
  }

  RoleSession _session() {
    final session = _closed ? null : _activeSession();
    if (session == null ||
        !session.role.isUserWorkspace ||
        session.accessToken.isEmpty) {
      throw const FleetAgentException(FleetFailure.session);
    }
    return session;
  }

  Future<Map<String, dynamic>> _request(
      [Map<String, String>? question, bool retried = false]) async {
    final session = _session();
    if (_pending != null) throw const FleetAgentException(FleetFailure.busy);
    final abort = Completer<void>();
    _pending = abort;
    try {
      final request = http.AbortableRequest(
        question == null ? 'GET' : 'POST',
        Uri.parse('$_base/${question == null ? 'availability' : 'query'}'),
        abortTrigger: abort.future,
      )..followRedirects = false;
      request.headers.addAll({
        'Authorization': 'Bearer ${session.accessToken}',
        'Accept': 'application/json',
        'Cache-Control': 'no-store',
      });
      if (question != null) {
        request.headers['Content-Type'] = 'application/json';
        request.bodyBytes = utf8.encode(jsonEncode(question));
        if (request.bodyBytes.length > 8192) {
          throw const FleetAgentException(FleetFailure.invalid);
        }
      }
      final data = await _send(request).timeout(
        Duration(seconds: question == null ? 4 : 13),
        onTimeout: () {
          if (!abort.isCompleted) abort.complete();
          throw const FleetAgentException(FleetFailure.network);
        },
      );
      final current = _session();
      if (current.role != session.role || current.user.id != session.user.id) {
        throw const FleetAgentException(FleetFailure.session);
      }
      // A response can already be buffered when the user presses Stop.
      if (abort.isCompleted) {
        throw const FleetAgentException(FleetFailure.network);
      }
      return data;
    } on _Unauthorized {
      if (retried || _renew == null || abort.isCompleted) {
        throw const FleetAgentException(FleetFailure.session);
      }
      try {
        if (_session().accessToken == session.accessToken) {
          await _renew().timeout(const Duration(seconds: 12));
        }
      } on FleetAgentException {
        rethrow;
      } catch (_) {
        _session();
        throw const FleetAgentException(FleetFailure.network);
      }
      final active = _session();
      if (abort.isCompleted ||
          active.role != session.role ||
          active.user.id != session.user.id ||
          active.accessToken == session.accessToken) {
        throw const FleetAgentException(FleetFailure.session);
      }
      if (question?['contextToken'] != null) {
        throw const FleetAgentException(FleetFailure.invalid);
      }
      _pending = null;
      return _request(question, true);
    } on FleetAgentException {
      rethrow;
    } on FormatException {
      throw _malformed;
    } catch (_) {
      throw FleetAgentException(
          _closed ? FleetFailure.session : FleetFailure.network);
    } finally {
      if (identical(_pending, abort)) _pending = null;
    }
  }

  Future<Map<String, dynamic>> _send(http.Request request) async {
    final response = await _client.send(request);
    if (!kReleaseMode && const bool.fromEnvironment('FLEET_TRACE')) {
      // The two-device test must distinguish the public API from a local
      // fixture. Never print the configured URL, account or request body.
      final live = _base == 'https://app.openvts.io/api/user/ai-agent/v1';
      debugPrint(
          '[FleetHttp] ${live ? 'live' : 'other'} ${request.method} ${response.statusCode}');
    }
    if (response.statusCode != 200) {
      await response.stream.listen(null).cancel();
      if (response.statusCode == 401) throw const _Unauthorized();
      throw FleetAgentException(switch (response.statusCode) {
        400 || 413 || 415 => FleetFailure.invalid,
        401 || 403 => FleetFailure.session,
        404 || 405 => FleetFailure.disabled,
        429 => FleetFailure.quota,
        502 || 503 || 504 => FleetFailure.busy,
        _ => FleetFailure.unknown,
      });
    }
    final bytes = BytesBuilder(copy: false);
    await for (final chunk in response.stream) {
      if (bytes.length + chunk.length > 16384) throw _malformed;
      bytes.add(chunk);
    }
    final envelope = jsonDecode(utf8.decode(bytes.takeBytes()));
    if (envelope is! Map ||
        envelope['status'] != 'success' ||
        envelope['data'] is! Map<String, dynamic>) {
      throw _malformed;
    }
    return envelope['data'];
  }

  /// Release the request slot immediately, even if the transport is still
  /// unwinding. The next microphone session can start on the same client.
  void cancelPending() {
    final abort = _pending;
    _pending = null;
    if (abort != null && !abort.isCompleted) abort.complete();
  }

  void close() {
    if (_closed) return;
    _closed = true;
    cancelPending();
    _client.close();
  }
}

// Separate endpoints, explicit actions only. No command, target ID, transcript,
// retry or provider-selected data can cross this boundary.
extension FleetManualControls on FleetAgentApi {
  Future<Map<String, dynamic>> reviewControl(String action) =>
      _control('review', action, null);
  Future<Map<String, dynamic>> confirmControl(String action, String token) =>
      _control('confirm', action, token);
  Future<Map<String, dynamic>> _control(
      String step, String action, String? token) async {
    final session = _session();
    final url = Uri.parse(_base).resolve('../commands/relay/$step');
    if (url.scheme != 'https' ||
        session.role.apiValue != 'user' ||
        !const {'immobilize', 'restore'}.contains(action) ||
        (token != null && !RegExp(r'^[a-f0-9]{48}$').hasMatch(token))) {
      throw const FleetAgentException(FleetFailure.invalid);
    }
    final request = http.Request('POST', url)..followRedirects = false;
    request.headers.addAll({
      'Authorization': 'Bearer ${session.accessToken}',
      'Content-Type': 'application/json',
      'Cache-Control': 'no-store'
    });
    request.bodyBytes = utf8.encode(
        jsonEncode({'action': action, if (token != null) 'token': token}));
    final result = await _send(request).timeout(const Duration(seconds: 8));
    final active = _session();
    if (active.user.id != session.user.id || active.role != session.role) {
      throw const FleetAgentException(FleetFailure.session);
    }
    return result;
  }
}

class _Unauthorized implements Exception {
  const _Unauthorized();
}
