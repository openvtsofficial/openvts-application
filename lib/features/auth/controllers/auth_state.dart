import '../../../shared/models/user_role.dart';
import '../models/current_user.dart';
import '../models/mfa_challenge.dart';

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  mfaRequired
}

class AuthState {
  const AuthState({
    required this.status,
    this.user,
    this.errorMessage,
    this.isDemo = false,
    this.checkingAccess = false,
    this.previewRoutes = const {},
    this.mfaChallenge,
    this.isVerifyingMfa = false,
  });

  const AuthState.initial() : this(status: AuthStatus.initial);
  const AuthState.loading() : this(status: AuthStatus.loading);
  const AuthState.unauthenticated({String? errorMessage})
      : this(status: AuthStatus.unauthenticated, errorMessage: errorMessage);
  const AuthState.authenticated(
    CurrentUser user, {
    bool isDemo = false,
    bool checkingAccess = false,
    Set<String> previewRoutes = const {},
  }) : this(
          status: AuthStatus.authenticated,
          user: user,
          isDemo: isDemo,
          checkingAccess: checkingAccess,
          previewRoutes: previewRoutes,
        );

  const AuthState.mfaRequired(
    MfaChallenge challenge, {
    String? errorMessage,
    bool isVerifying = false,
  }) : this(
            status: AuthStatus.mfaRequired,
            mfaChallenge: challenge,
            errorMessage: errorMessage,
            isVerifyingMfa: isVerifying);
  final MfaChallenge? mfaChallenge;
  final bool isVerifyingMfa;
  final AuthStatus status;
  final CurrentUser? user;
  final String? errorMessage;
  final bool isDemo;
  final bool checkingAccess;
  // Only used to draw disabled home tiles. Never consulted by the router.
  final Set<String> previewRoutes;

  bool get isAuthenticated =>
      status == AuthStatus.authenticated && user != null;
  bool get isRealSession => isAuthenticated && !isDemo;

  bool get hasVerifiedAccess => isRealSession && user?.accessLoaded == true;
  UserRole? get activeRole => user?.role;
  UserRole? get role => user?.role;
}
