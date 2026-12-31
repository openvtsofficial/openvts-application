import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/core/access/home_navigation_cache.dart';
import 'package:open_vts/core/access/mobile_access.dart';
import 'package:open_vts/core/access/mobile_access_service.dart';
import 'package:open_vts/core/api/api_client.dart';
import 'package:open_vts/core/api/api_exception.dart';
import 'package:open_vts/core/demo/demo_mode_store.dart';
import 'package:open_vts/core/demo/demo_session.dart';
import 'package:open_vts/core/demo/demo_session_service.dart';
import 'package:open_vts/core/notifications/mobile_push_controller.dart';
import 'package:open_vts/core/providers/app_preferences_provider.dart';
import 'package:open_vts/core/router/route_paths.dart';
import 'package:open_vts/core/storage/local_cache.dart';
import 'package:open_vts/core/storage/token_storage.dart';
import 'package:open_vts/features/auth/controllers/auth_controller.dart';
import 'package:open_vts/features/auth/controllers/auth_state.dart';
import 'package:open_vts/features/auth/models/current_user.dart';
import 'package:open_vts/features/auth/models/login_request.dart';
import 'package:open_vts/features/auth/models/login_response.dart';
import 'package:open_vts/features/auth/models/mfa_challenge.dart';
import 'package:open_vts/features/auth/services/auth_service.dart';
import 'package:open_vts/shared/models/user_role.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late TokenStorage storage;
  late _AuthService service;
  late _Access access;
  late _Push push;
  late AuthController controller;
  late HomeNavigationCache home;
  late LocalCache local;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    local = LocalCache(await SharedPreferences.getInstance());
    home = HomeNavigationCache(local, 'server-one');
    FlutterSecureStorage.setMockInitialValues({});
    storage = TokenStorage(const FlutterSecureStorage());
    service = _AuthService();
    access = _Access();
    push = _Push();
    controller = AuthController(
      authService: service,
      navigationCache: home,
      accessService: access,
      tokenStorage: storage,
      mobilePushController: push,
      demoModeStore: _DemoStore(),
      demoSessionService: _DemoService(),
      appPreferencesCtrl: _Preferences(),
    );
  });
  tearDown(() => controller.dispose());

  test(
      'new login shows the home shell while permissions are slow, then recovers without a relaunch',
      () async {
    final login = _loginForRole(UserRole.user);
    final permissions = Completer<CurrentUser>();
    access.pending = permissions;
    final signingIn = controller.setSession(login);
    await service.profileStarted.future;
    expect(controller.state.isRealSession, isTrue);
    expect(controller.state.checkingAccess, isTrue);
    expect(controller.state.hasVerifiedAccess, isFalse);
    expect(controller.state.previewRoutes, isEmpty);
    expect(access.reads, 1);
    permissions.completeError(DioException(
        requestOptions: RequestOptions(path: '/user/permissions'),
        type: DioExceptionType.receiveTimeout));
    await signingIn;
    expect(controller.state.checkingAccess, isFalse);
    expect(controller.state.hasVerifiedAccess, isFalse);
    access.pending = Completer<CurrentUser>();
    await access.secondRead.future.timeout(const Duration(seconds: 5));
    expect(controller.state.checkingAccess, isTrue);
    await controller.refreshAccess();
    expect(access.reads, 2);
    access.pending!.complete(login.user.copyWith(
      access: const MobileAccess(loaded: true, features: {'maps': true}),
    ));
    await pumpEventQueue();
    expect(controller.state.hasVerifiedAccess, isTrue);
    expect(
        controller.currentUser!.access
            .canAccessPath(UserRole.user, RoutePaths.userMap),
        isTrue);
    expect(push.authenticated, isTrue);
    expect(access.reads, 2);
    await controller.logoutAllRoles(deregisterPush: false);
  });

  test('manual recovery supersedes backoff and logout cancels a pending retry',
      () async {
    service.profileError = TimeoutException('offline');
    await controller.setSession(_login);
    service.profileError = null;
    await controller.refreshAccess();
    expect(access.reads, 2);
    expect(controller.state.hasVerifiedAccess, isTrue);
    service.profileError = TimeoutException('offline');
    await controller.refreshAccess();
    await controller.logoutAllRoles(deregisterPush: false);
    await Future<void>.delayed(const Duration(milliseconds: 2200));
    expect(access.reads, 3);
    expect(controller.state.isAuthenticated, isFalse);
  });

  test(
      'slow profile renders only matching local navigation and never grants access',
      () async {
    final user = _user.copyWith(
        role: UserRole.driver, access: const MobileAccess.account());
    await home.remember(user);
    expect(home.read(user), contains(RoutePaths.driverTrips));
    expect(HomeNavigationCache(local, 'server-two').read(user), isEmpty);
    expect(home.read(user.copyWith(id: 'other')), isEmpty);
    expect(home.read(user.copyWith(role: UserRole.admin)), isEmpty);
    await storage.saveSessionForRole(
        role: user.role,
        accessToken: 'saved',
        refreshToken: 'refresh',
        currentUserJson: jsonEncode(user.toJson()));
    service.profile = Completer<CurrentUser>();
    final restore = controller.restoreSession();
    await service.profileStarted.future;
    final preview = controller.state;
    expect(preview.checkingAccess, isTrue);
    expect(preview.previewRoutes, contains(RoutePaths.driverTrips));
    expect(preview.hasVerifiedAccess, isFalse);
    expect(
        preview.user!.access.canAccessPath(user.role, RoutePaths.driverTrips),
        isFalse);
    service.profile!.complete(user);
    await restore;
    expect(controller.state.checkingAccess, isFalse);
    expect(controller.state.hasVerifiedAccess, isTrue);
    expect(controller.state.previewRoutes, isEmpty);
  });
  test(
    'logout during profile bootstrap cannot resurrect the prior account',
    () async {
      service.profile = Completer<CurrentUser>();
      final session = controller.setSession(_login);
      await service.profileStarted.future;
      await controller.logoutAllRoles(deregisterPush: false);
      service.profile!.complete(_user);
      await session;
      expect(controller.state.status, AuthStatus.unauthenticated);
      expect(await storage.getActiveSession(), isNull);
    },
  );
  test(
    'MFA challenge remains unauthenticated and stores no password session',
    () async {
      service.needsMfa = true;
      await controller.login(identifier: 'driver', password: 'example');
      expect(controller.state.status, AuthStatus.mfaRequired);
      expect(controller.state.isAuthenticated, false);
      expect(await storage.getActiveSession(), isNull);
      await controller.verifyMfa('123456');
      expect(controller.state.role, UserRole.driver);
      expect(controller.state.user?.accessLoaded, true);
      expect((await storage.getActiveSession())?.accessToken, 'access');
      expect(
        push.authenticated,
        false,
        reason: 'Driver IDs are not User push-token owners',
      );
    },
  );
  for (final role in UserRole.values.where((r) => r != UserRole.unknown)) {
    test(
      'offline startup preserves the $role login and retries verification',
      () async {
        final user = _user.copyWith(role: role);
        await storage.saveSessionForRole(
          role: role,
          accessToken: 'saved-access',
          refreshToken: 'saved-refresh',
          currentUserJson: jsonEncode(user.toJson()),
        );
        service.profileError = DioException(
          requestOptions: RequestOptions(path: '/profile'),
          type: DioExceptionType.connectionTimeout,
        );
        await controller.restoreSession();
        expect(controller.state.isRealSession, true);
        expect(controller.state.role, role);
        expect(controller.state.user?.accessLoaded, false);
        expect(
          (await storage.getActiveSession())?.refreshToken,
          'saved-refresh',
        );
        service.profileError = null;
        await controller.refreshAccess();
        expect(controller.state.role, role);
        expect(controller.state.user?.accessLoaded, true);
        expect(storage.cachedActiveUser?.accessLoaded, true);
      },
    );
  }

  test(
    'nested impersonation logout restores admin then superadmin',
    () async {
      await controller.setSession(_loginForRole(UserRole.superadmin));
      await controller.switchToChildSession(_loginForRole(UserRole.admin));
      await controller.switchToChildSession(_loginForRole(UserRole.user));

      expect(controller.state.role, UserRole.user);
      expect((await storage.getActiveSession())?.role, UserRole.user);

      await controller.logoutActiveRole();
      expect(controller.state.role, UserRole.admin);
      expect((await storage.getActiveSession())?.role, UserRole.admin);

      await controller.logoutActiveRole();
      expect(controller.state.role, UserRole.superadmin);
      expect((await storage.getActiveSession())?.role, UserRole.superadmin);
    },
  );

  test('declared account hierarchy can traverse every supported role',
      () async {
    await controller.setSession(_loginForRole(UserRole.superadmin));
    await controller.switchToChildSession(_loginForRole(UserRole.admin));
    await controller.switchToChildSession(_loginForRole(UserRole.team));
    await controller.switchToChildSession(_loginForRole(UserRole.user));
    await controller.switchToChildSession(_loginForRole(UserRole.subuser));

    expect(controller.state.role, UserRole.subuser);
    await controller.logoutActiveRole();
    expect(controller.state.role, UserRole.user);

    await controller.switchToChildSession(_loginForRole(UserRole.driver));
    expect(controller.state.role, UserRole.driver);
    await controller.logoutActiveRole();
    expect(controller.state.role, UserRole.user);
    await controller.logoutActiveRole();
    expect(controller.state.role, UserRole.team);
    await controller.logoutActiveRole();
    expect(controller.state.role, UserRole.admin);
    await controller.logoutActiveRole();
    expect(controller.state.role, UserRole.superadmin);
  });

  test(
    'revoked child during account switch restores the parent session',
    () async {
      await controller.setSession(_loginForRole(UserRole.superadmin));
      service.invalidatedRoles.add(UserRole.admin);

      await expectLater(
        controller.switchToChildSession(_loginForRole(UserRole.admin)),
        throwsA(isA<ApiException>()),
      );

      expect(controller.state.isRealSession, true);
      expect(controller.state.role, UserRole.superadmin);
      expect((await storage.getActiveSession())?.role, UserRole.superadmin);
    },
  );

  test(
    'external child invalidation automatically resumes the stored parent',
    () async {
      await controller.setSession(_loginForRole(UserRole.superadmin));
      await controller.switchToChildSession(_loginForRole(UserRole.admin));
      final child = (await storage.getActiveSession())!;

      await storage.clearSessionIfCurrent(child, storage.sessionGeneration);
      await pumpEventQueue(times: 10);

      expect(controller.state.isRealSession, true);
      expect(controller.state.role, UserRole.superadmin);
      expect((await storage.getActiveSession())?.role, UserRole.superadmin);
    },
  );

  test(
    'temporary profile permission denial retains login and fails closed',
    () async {
      await controller.setSession(_login);
      service.profileError = DioException(
        requestOptions: RequestOptions(path: '/profile'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/profile'),
          statusCode: 403,
        ),
      );
      await controller.refreshAccess();
      expect(controller.state.isAuthenticated, true);
      expect(controller.state.user?.accessLoaded, false);
      expect(await storage.getActiveSession(), isNotNull);
    },
  );

  test(
    'confirmed server revocation returns to Login without recreating a session',
    () async {
      await controller.setSession(_login);
      final session = (await storage.getActiveSession())!;
      await storage.clearSessionIfCurrent(session, storage.sessionGeneration);
      service.profileError = DioException(
        requestOptions: RequestOptions(
          path: '/auth/refresh-token',
          extra: {'sessionInvalidated': true},
        ),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/auth/refresh-token'),
          statusCode: 401,
        ),
      );
      await controller.refreshAccess();
      expect(controller.state.status, AuthStatus.unauthenticated);
      expect(await storage.getActiveSession(), isNull);
    },
  );

  test('cancel MFA clears the in-memory challenge', () async {
    service.needsMfa = true;
    await controller.login(identifier: 'driver', password: 'example');
    controller.cancelMfa();
    expect(controller.state.mfaChallenge, isNull);
    expect(controller.state.status, AuthStatus.unauthenticated);
  });
}

LoginResponse _loginForRole(UserRole role) {
  return LoginResponse(
    accessToken: 'access-${role.apiValue}',
    refreshToken: 'refresh-${role.apiValue}',
    user: CurrentUser(
      id: '${role.apiValue}-id',
      name: role.displayLabel,
      email: '${role.apiValue}@openvts.local',
      role: role,
    ),
  );
}

const _user = CurrentUser(
  id: '7',
  name: 'Driver',
  email: '',
  role: UserRole.driver,
);
const _login = LoginResponse(
  accessToken: 'access',
  refreshToken: 'refresh',
  user: _user,
);

class _AuthService extends AuthService {
  _AuthService() : super(ApiClient(Dio()));
  bool needsMfa = false;
  Object? profileError;
  final Set<UserRole> invalidatedRoles = <UserRole>{};
  Completer<CurrentUser>? profile;
  final profileStarted = Completer<void>();
  @override
  Future<LoginResponse> login(LoginRequest request) async {
    if (needsMfa) {
      throw MfaRequiredException(
        MfaChallenge(
          token: 'a' * 64,
          expiresAt: DateTime.now().add(const Duration(minutes: 5)),
        ),
      );
    }
    return _login;
  }

  @override
  Future<LoginResponse> verifyMfaLogin(
    MfaChallenge challenge,
    String code,
  ) async =>
      _login;
  @override
  Future<CurrentUser> getProfile(CurrentUser user) {
    if (!profileStarted.isCompleted) profileStarted.complete();
    if (invalidatedRoles.remove(user.role)) {
      return Future.error(
        DioException(
          requestOptions: RequestOptions(
            path: '/auth/refresh-token',
            extra: const <String, dynamic>{'sessionInvalidated': true},
          ),
          type: DioExceptionType.badResponse,
          response: Response<void>(
            requestOptions: RequestOptions(path: '/auth/refresh-token'),
            statusCode: 401,
          ),
        ),
      );
    }
    if (profileError != null) return Future.error(profileError!);
    return profile?.future ?? Future.value(user);
  }
}

class _Access extends MobileAccessService {
  _Access() : super(ApiClient(Dio()));
  Completer<CurrentUser>? pending;
  final secondRead = Completer<void>();
  int reads = 0;
  @override
  Future<CurrentUser> loadAccess(CurrentUser user) async {
    reads++;
    if (reads == 2) secondRead.complete();
    if (pending != null) return pending!.future;
    return user.copyWith(access: const MobileAccess.account());
  }
}

class _Push extends Fake implements MobilePushController {
  bool authenticated = false;
  @override
  void updateAuthenticationState({required bool isAuthenticated}) {
    authenticated = isAuthenticated;
  }

  @override
  Future<bool> deregisterCurrentToken() async => true;
}

class _DemoStore extends Fake implements DemoModeStore {
  @override
  bool get isEnabled => false;
  @override
  DemoSession? get cachedSession => null;
  @override
  Future<void> clear() async {}
}

class _DemoService extends Fake implements DemoSessionService {}

class _Preferences extends Fake
    implements AppLocalizationPreferencesController {
  @override
  void rehydrate() {}
}
