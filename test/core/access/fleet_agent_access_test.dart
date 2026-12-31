import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/access/fleet_agent_access.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/router/route_paths.dart';
import 'package:open_vts/core/storage/token_storage.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/shared/models/user_role.dart';

void main() {
  const route = RoutePaths.userFleetAgent;
  const maps = MobileAccess(loaded: true, features: {'maps': true});
  const user = CurrentUser(
    id: '7',
    name: 'Driver manager',
    email: '',
    role: UserRole.user,
    access: maps,
  );

  RoleSession session({
    CurrentUser account = user,
    String? origin = 'direct',
    String? token,
  }) {
    final claims = jsonEncode({
      'tokenUse': 'access',
      'sid': 'session-7',
      if (origin != null) 'signInOrigin': origin,
    });
    final payload = base64Url.encode(utf8.encode(claims)).replaceAll('=', '');
    return RoleSession(
      role: account.role,
      user: account,
      accessToken: token ?? 'header.$payload.signature',
      refreshToken: '',
    );
  }

  test('only direct user and subuser sessions can open Fleet Agent', () {
    for (final role in UserRole.values) {
      final account = user.copyWith(role: role);
      expect(
        canOpenFleetAgent(
          AuthState.authenticated(account),
          session(account: account),
        ),
        role == UserRole.user || role == UserRole.subuser,
        reason: role.name,
      );
    }
  });

  test('hide the microphone during demo, delegation and session changes', () {
    const auth = AuthState.authenticated(user);
    for (final blocked in [
      null,
      session(origin: 'delegated'),
      session(origin: null),
      session(token: 'opaque'),
      session(token: 'header.!.signature'),
      session(account: user.copyWith(id: '8')),
      session(account: user.copyWith(role: UserRole.subuser)),
    ]) {
      expect(canOpenFleetAgent(auth, blocked), isFalse);
    }
    expect(
      canOpenFleetAgent(
          const AuthState.authenticated(user, isDemo: true), session()),
      isFalse,
    );
    expect(canOpenFleetAgent(const AuthState.loading(), session()), isFalse);
  });

  test('grant access for at least one eligible backend tool', () {
    for (final role in [UserRole.user, UserRole.subuser]) {
      bool eligible(String report,
              {bool landmarks = false, bool reports = true}) =>
          MobileAccess(
            loaded: true,
            features: {'landmarks': landmarks, 'reports': reports},
            reports: {report: true},
          ).canAccessPath(role, route);
      expect(
          const MobileAccess.unavailable().canAccessPath(role, route), isFalse);
      expect(maps.canAccessPath(role, route), isTrue);
      expect(eligible('r01'), isTrue);
      expect(eligible('r04'), isTrue);
      expect(eligible('r03', landmarks: true), isTrue);
      expect(eligible('r03'), isFalse);
      expect(eligible('r01', reports: false), isFalse);
      expect(eligible('r02'), isFalse);
    }
  });
}
