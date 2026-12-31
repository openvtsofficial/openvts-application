import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:open_vts/core/storage/token_storage.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_api.dart';
import 'package:open_vts/shared/models/user_role.dart';

const _context = '0123456789abcdef0123456789abcdef';
const _choice = '11111111111111111111111111111111';
const _question = 'मेरी गाड़ी कल कितने किलोमीटर चली थी?';
const _reply = {
  'kind': 'answer',
  'message': 'कल गाड़ी ने 12 किमी का सफर किया।',
  'language': 'hi-Deva',
};

RoleSession _session({UserRole role = UserRole.user, String id = '1'}) =>
    RoleSession(
      role: role,
      accessToken: 'test-token',
      refreshToken: 'unused',
      user: CurrentUser(id: id, name: 'Test', email: '', role: role),
    );

http.Response _ok(Map<String, dynamic> data) => http.Response.bytes(
      utf8.encode(jsonEncode({'status': 'success', 'data': data})),
      200,
    );

Matcher _fails(FleetFailure reason) => throwsA(
    isA<FleetAgentException>().having((e) => e.reason, 'reason', reason));

void main() {
  RoleSession? active;
  setUp(() => active = _session());

  test('only plain reads can retry once after token rotation', () async {
    var count = 0;
    final api = FleetAgentApi(
        baseUrl: 'https://server.example/api',
        activeSession: () => active,
        renew: () async {
          active = RoleSession(
              role: UserRole.user,
              user: active!.user,
              accessToken: 'renewed',
              refreshToken: 'unused');
        },
        client: MockClient((req) async {
          if (++count == 1) return http.Response('', 401);
          expect(req.headers['Authorization'], 'Bearer renewed');
          return _ok(_reply);
        }));
    addTearDown(api.close);
    final answer = await api.query(
        text: _question, timeZone: 'Asia/Kolkata', uiLocale: 'hi');
    expect(answer.kind, 'answer');
    expect(count, 2);
  });

  test(
      'no refresh or replay of a confirmed control, exact separate HTTPS endpoint',
      () async {
    var calls = 0;
    final api = FleetAgentApi(
        baseUrl: 'https://server.example/api',
        activeSession: () => active,
        renew: () async => fail('must not refresh'),
        client: MockClient((req) async {
          calls++;
          expect(req.followRedirects, isFalse);
          expect(req.url.path, '/api/user/commands/relay/confirm');
          expect(
              jsonDecode(req.body), {'action': 'restore', 'token': 'a' * 48});
          return http.Response('', 401);
        }));
    addTearDown(api.close);
    await expectLater(
        api.confirmControl('restore', 'a' * 48), throwsA(anything));
    expect(calls, 1);
  });

  test('a selection token is never sent again after a 401', () async {
    var count = 0;
    final api = FleetAgentApi(
        baseUrl: 'https://server.example/api',
        activeSession: () => active,
        renew: () async {
          active = RoleSession(
              role: UserRole.user,
              user: active!.user,
              accessToken: 'renewed',
              refreshToken: 'unused');
        },
        client: MockClient((req) async {
          count++;
          return http.Response('', 401);
        }));
    addTearDown(api.close);
    await expectLater(
        api.query(
            text: '',
            timeZone: 'Asia/Kolkata',
            uiLocale: 'hi',
            contextToken: _context,
            choiceToken: _choice),
        _fails(FleetFailure.invalid));
    expect(count, 1);
  });

  FleetAgentApi agent(http.Client client) {
    final api = FleetAgentApi(
      baseUrl: 'https://server.example/api/',
      activeSession: () => active,
      client: client,
    );
    addTearDown(api.close);
    return api;
  }

  Future<FleetReply> ask(
    FleetAgentApi api, {
    String text = _question,
    String? context,
    String? choice,
  }) =>
      api.query(
        text: text,
        timeZone: 'Asia/Kolkata',
        uiLocale: 'hi-IN',
        contextToken: context,
        choiceToken: choice,
      );

  test('subuser discovery, Hindi question and explicit vehicle selection',
      () async {
    active = _session(role: UserRole.subuser);
    final sent = <http.Request>[];
    final api = agent(MockClient((request) async {
      sent.add(request);
      return switch (sent.length) {
        1 => _ok({
            'enabled': true,
            'tools': ['distance']
          }),
        2 => _ok({
            'kind': 'clarify',
            'message': 'कौन सी गाड़ी?',
            'language': 'hi',
            'contextToken': _context,
            'choices': [
              {'label': 'Bus 01', 'token': _choice}
            ],
          }),
        _ => _ok(_reply),
      };
    }));
    expect(await api.available(), isTrue);
    final selection = await ask(api);
    expect(selection.kind, 'clarify');
    expect(selection.choices.single.label, 'Bus 01');
    final answer = await ask(api,
        text: '',
        context: selection.contextToken,
        choice: selection.choices.single.token);
    expect(answer.kind, 'answer');
    expect(answer.message, _reply['message']);
    expect(answer.language, 'hi-Deva');
    expect(answer.contextToken, isNull);
    expect(answer.choices, isEmpty);

    expect(sent, hasLength(3));
    for (final request in sent) {
      expect(request.headers['Authorization'], 'Bearer test-token');
      expect(request.headers['Cache-Control'], 'no-store');
      expect(request.followRedirects, isFalse);
      expect(request.url.query, isEmpty);
    }
    const path = '/api/user/ai-agent/v1';
    expect(sent.first.method, 'GET');
    expect(sent.first.url.path, '$path/availability');
    expect(sent.first.bodyBytes, isEmpty);
    for (final request in sent.skip(1)) {
      expect(request.method, 'POST');
      expect(request.url.path, '$path/query');
      expect(request.headers['Content-Type'], 'application/json');
    }
    const fields = {'timeZone': 'Asia/Kolkata', 'uiLocale': 'hi-IN'};
    expect(jsonDecode(sent[1].body), {...fields, 'text': _question});
    expect(jsonDecode(sent[2].body), {
      ...fields,
      'text': '',
      'contextToken': _context,
      'choiceToken': _choice,
    });
  });

  test('disabled discovery and missing data have separate outcomes', () async {
    final api = agent(MockClient((request) async => request.method == 'GET'
        ? _ok({'enabled': false, 'tools': []})
        : _ok(
            {..._reply, 'kind': 'unavailable', 'message': 'GPS unavailable'})));
    expect(await api.available(), isFalse);
    expect((await ask(api)).kind, 'unavailable');
  });

  test('invalid questions and ineligible sessions never leave the device',
      () async {
    var calls = 0;
    final api = agent(MockClient((_) async {
      calls++;
      return _ok(_reply);
    }));
    await expectLater(ask(api, text: ' '), _fails(FleetFailure.invalid));
    await expectLater(
        ask(api, text: '🚙' * 1001), _fails(FleetFailure.invalid));
    await expectLater(
        ask(api, text: '', choice: _choice), _fails(FleetFailure.invalid));
    await expectLater(ask(api, context: _context, choice: _choice),
        _fails(FleetFailure.invalid));
    active = _session(role: UserRole.admin);
    await expectLater(ask(api), _fails(FleetFailure.session));
    active = null;
    await expectLater(api.available(), _fails(FleetFailure.session));
    expect(calls, 0);
  });

  test('no retries or refresh on HTTP errors, no error payloads spoken',
      () async {
    const statuses = {
      400: FleetFailure.invalid,
      401: FleetFailure.session,
      403: FleetFailure.session,
      404: FleetFailure.disabled,
      429: FleetFailure.quota,
      503: FleetFailure.busy,
      307: FleetFailure.unknown,
    };
    var calls = 0;
    for (final entry in statuses.entries) {
      final api = agent(MockClient((_) async {
        calls++;
        return http.Response('untrusted service error', entry.key);
      }));
      await expectLater(ask(api), _fails(entry.value));
    }
    expect(calls, statuses.length);
  });

  test(
      'a concurrent request and a late answer after account change are discarded',
      () async {
    final release = Completer<http.Response>();
    final api = agent(MockClient((_) => release.future));
    final answer = ask(api);
    await expectLater(ask(api), _fails(FleetFailure.busy));
    active = _session(id: '2');
    release.complete(_ok(_reply));
    await expectLater(answer, _fails(FleetFailure.session));
  });

  test('close aborts a pending request and rejects further requests', () async {
    final started = Completer<void>();
    final api = agent(MockClient.streaming((request, _) async {
      started.complete();
      await (request as http.AbortableRequest).abortTrigger;
      throw http.RequestAbortedException(request.url);
    }));
    final answer = ask(api);
    await started.future;
    api.close();
    await expectLater(answer, _fails(FleetFailure.session));
    await expectLater(ask(api), _fails(FleetFailure.session));
  });

  test(
      'stop permits immediate restart and a late response cannot release the new turn',
      () async {
    final firstStarted = Completer<void>();
    final firstAborted = Completer<void>();
    final releaseOld = Completer<void>();
    final releaseNew = Completer<void>();
    var calls = 0;
    final api = agent(MockClient.streaming((request, _) async {
      if (++calls == 1) {
        firstStarted.complete();
        await (request as http.AbortableRequest).abortTrigger;
        firstAborted.complete();
        // Simulate a buffered reply arriving after cancellation.
        await releaseOld.future;
      } else {
        await releaseNew.future;
      }
      return http.StreamedResponse(Stream.value(_ok(_reply).bodyBytes), 200);
    }));
    final first = ask(api);
    await firstStarted.future;
    api.cancelPending();
    final next = ask(api, text: 'Where is my vehicle?');
    await firstAborted.future;
    releaseOld.complete();
    await expectLater(first, _fails(FleetFailure.network));
    await expectLater(api.available(), _fails(FleetFailure.busy));
    expect(calls, 2);
    releaseNew.complete();
    expect((await next).message, _reply['message']);
  });

  test('truncated, oversized chunked, and ambiguous replies cannot be used',
      () async {
    final bytes = List.filled(8192, 32);
    final oversized = agent(MockClient.streaming((_, __) async =>
        http.StreamedResponse(
            Stream.fromIterable([bytes, bytes, _ok(_reply).bodyBytes]), 200)));
    await expectLater(ask(oversized), _fails(FleetFailure.unknown));
    final malformed =
        agent(MockClient((_) async => http.Response('{"status":', 200)));
    await expectLater(ask(malformed), _fails(FleetFailure.unknown));
    for (final label in ['Bus01', 'BUS 01', 'Bus\u202e02', '   ']) {
      final api = agent(MockClient((_) async => _ok({
            ..._reply,
            'kind': 'clarify',
            'contextToken': _context,
            'choices': [
              {'label': 'Bus 01', 'token': _choice},
              {'label': label, 'token': '22222222222222222222222222222222'},
            ],
          })));
      await expectLater(ask(api), _fails(FleetFailure.unknown));
    }
  });
}
