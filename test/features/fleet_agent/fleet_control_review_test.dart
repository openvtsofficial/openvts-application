import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:open_vts/core/storage/token_storage.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/fleet_agent/fleet_agent_api.dart';
import 'package:open_vts/features/fleet_agent/fleet_control_review.dart';
import 'package:open_vts/features/fleet_agent/fleet_conversation.dart';
import 'package:open_vts/shared/models/user_role.dart';

void main() {
  for (final action in FleetControl.values) {
    testWidgets(
        '${action.name} needs an unlocked screen and a separate manual confirmation',
        (tester) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      final requests = <String>[];
      var parked = false;
      const session = RoleSession(
          role: UserRole.user,
          accessToken: 'synthetic',
          refreshToken: 'unused',
          user: CurrentUser(
              id: '42', role: UserRole.user, name: 'Test', email: ''));
      final api = FleetAgentApi(
          baseUrl: 'https://server.example/api',
          activeSession: () => session,
          client: MockClient((req) async {
            requests.add(req.url.pathSegments.last);
            expect(req.url.toString(),
                'https://server.example/api/user/commands/relay/${requests.last}');
            expect(req.method, 'POST');
            final data = jsonDecode(req.body);
            expect(data['action'], action.name);
            expect(data.containsKey('command'), isFalse);
            expect(data.containsKey('token'), requests.last == 'confirm');
            if (!parked) {
              return http.Response(
                  jsonEncode({
                    'status': 'success',
                    'data': {'ready': false, 'reason': 'parked'}
                  }),
                  200);
            }
            return http.Response(
                jsonEncode({
                  'status': 'success',
                  'data': requests.last == 'review'
                      ? {
                          'ready': true,
                          'label': 'Test car',
                          'token': 'a' * 48,
                          'action': action.name
                        }
                      : {'submitted': true}
                }),
                200);
          }));
      addTearDown(api.close);
      var unlocked = false;
      const c = MethodChannel('openvts/fleet_voice');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(
          c, (call) async => call.method == 'canReview' && unlocked);
      addTearDown(() => messenger.setMockMethodCallHandler(c, null));
      await tester.pumpWidget(ProviderScope(
          overrides: [fleetAgentApiProvider.overrideWithValue(api)],
          child: MaterialApp(
              home: Scaffold(
                  body: FleetControlReview(
                      action: action, hindi: false, enabled: true)))));
      final open = find.textContaining('Review ·');
      await tester.tap(open);
      await tester.pumpAndSettle();
      expect(requests, isEmpty);
      unlocked = true;
      await tester.tap(open);
      await tester.pumpAndSettle();
      expect(requests, ['review']);
      expect(find.textContaining('Fresh GPS'), findsOneWidget);
      expect(find.text('Confirm and send'), findsNothing);
      expect(find.byType(AlertDialog), findsNothing);
      requests.clear();
      parked = true;
      await tester.tap(open);
      await tester.pumpAndSettle();
      expect(requests, ['review']);
      expect(find.textContaining('Test car'), findsOneWidget);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pumpAndSettle();
      expect(find.text('Confirm and send'), findsNothing);
      expect(requests, ['review']);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      requests.clear();
      await tester.tap(open);
      await tester.pumpAndSettle();
      expect(find.textContaining('Test car'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(requests, ['review']);
      await tester.tap(open);
      await tester.pumpAndSettle();
      unlocked = false;
      await tester.tap(find.text('Confirm and send'));
      await tester.pumpAndSettle();
      expect(requests, ['review', 'review']);
      unlocked = true;
      await tester.tap(open);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirm and send'));
      await tester.pumpAndSettle();
      expect(requests, ['review', 'review', 'review', 'confirm']);
      expect(open, findsNothing);
      expect(find.textContaining('acknowledgment'), findsOneWidget);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));
  }
}
