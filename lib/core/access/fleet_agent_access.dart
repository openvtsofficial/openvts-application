import 'dart:convert';

import '../../features/auth/controllers/auth_state.dart';
import '../router/route_paths.dart';
import '../storage/token_storage.dart';

/// UI eligibility only. The server verifies the token and each requested tool.
/// A delegated session can have the same role and grants as a direct sign-in.
bool canOpenFleetAgent(AuthState auth, RoleSession? session) {
  final user = auth.user;
  if (!auth.hasVerifiedAccess ||
      user == null ||
      session == null ||
      session.role != user.role ||
      session.user.id != user.id ||
      !user.access.canAccessPath(user.role, RoutePaths.userFleetAgent)) {
    return false;
  }

  final parts = session.accessToken.split('.');
  if (parts.length != 3 || parts.any((part) => part.isEmpty)) return false;
  try {
    final claims = jsonDecode(utf8.decode(base64Url.decode(
      base64Url.normalize(parts[1]),
    )));
    return claims is Map &&
        claims['tokenUse'] == 'access' &&
        claims['signInOrigin'] == 'direct' &&
        claims['sid'] is String &&
        (claims['sid'] as String).isNotEmpty;
  } on FormatException {
    return false;
  }
}
