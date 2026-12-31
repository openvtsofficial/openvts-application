import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/api_exception.dart';
import '../../../core/api/api_options.dart';
import '../../../core/config/app_config.dart';
import '../../../shared/models/user_role.dart';
import '../models/current_user.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/mfa_challenge.dart';

class AuthService {
  AuthService(this._apiClient);

  final ApiClient _apiClient;

  Future<LoginResponse> login(LoginRequest request) async {
    if (AppConfig.useMockData) {
      final role = request.identifier.toLowerCase().contains('superadmin')
          ? UserRole.superadmin
          : request.identifier.toLowerCase().contains('admin')
              ? UserRole.admin
              : UserRole.user;

      return LoginResponse(
        accessToken: 'mock-access-token-${role.apiValue}',
        refreshToken: 'mock-refresh-token-${role.apiValue}',
        user: CurrentUser(
          id: '1',
          name: role == UserRole.superadmin
              ? 'Super Admin'
              : role == UserRole.admin
                  ? 'Admin'
                  : 'User',
          email: request.identifier.contains('@')
              ? request.identifier
              : '${request.identifier}@openvts.local',
          role: role,
          username: request.identifier,
          profileUrl: 'https://i.pravatar.cc/300?u=${role.apiValue}',
          mobilePrefix: '+1',
          mobileNumber: '5559876543',
          phoneNumber: '+1 5559876543',
          accountStatus: 'active',
          isVerified: true,
          addressLine: '221 Fleet Street',
          countryCode: 'US',
          stateCode: 'CA',
          cityName: 'San Francisco',
          pincode: '94107',
        ),
      );
    }

    final response = await _apiClient.post<Map<String, dynamic>>(
        ApiEndpoints.auth.login,
        options: sessionOptions(),
        data: request.toJson(),
        parser: _mapPayload);
    if (response.data['mfaRequired'] == true) {
      throw MfaRequiredException(MfaChallenge.fromJson(response.data));
    }
    return _validatedLogin(response.data);
  }

  Future<LoginResponse> verifyMfaLogin(
      MfaChallenge challenge, String code) async {
    if (challenge.isExpired) {
      throw const ApiException(
          message: 'Sign-in expired. Enter your password again.');
    }
    final response = await _apiClient.post<Map<String, dynamic>>(
        AuthSecurityEndpoints.verifyLogin,
        options: sessionOptions(),
        data: {'challengeToken': challenge.token, 'code': code.trim()},
        parser: _mapPayload);
    return _validatedLogin(response.data);
  }

  LoginResponse _validatedLogin(Map<String, dynamic> payload) {
    final result = LoginResponse.fromJson(payload);
    if (result.accessToken.isEmpty ||
        result.refreshToken.isEmpty ||
        result.user.id.isEmpty ||
        result.user.role == UserRole.unknown) {
      throw const ApiException(
          message: 'The server returned an invalid account session.');
    }
    return result;
  }

  Future<String> requestPasswordReset(String identifier) async {
    final normalized = identifier.trim();
    if (normalized.isEmpty) {
      throw const ApiException(
        message: 'Enter your email address or username.',
      );
    }
    if (AppConfig.useMockData) {
      return 'If an account with that identifier exists, a password reset link has been sent.';
    }

    final response = await _apiClient.post<Map<String, dynamic>>(
      ApiEndpoints.auth.forgotPassword,
      data: <String, dynamic>{'identifier': normalized},
      parser: _mapPayload,
    );
    return response.message?.trim().isNotEmpty == true
        ? response.message!.trim()
        : 'If an account with that identifier exists, a password reset link has been sent.';
  }

  Future<String> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    final normalizedToken = _extractResetToken(token);
    if (normalizedToken.isEmpty) {
      throw const ApiException(message: 'Enter a valid password reset token.');
    }
    if (newPassword.length < 6 ||
        newPassword.length > 35 ||
        newPassword.runes.any((r) => r > 127)) {
      throw const ApiException(
        message: 'Password must contain between 6 and 35 English characters.',
      );
    }
    if (AppConfig.useMockData) {
      return 'Password has been reset successfully.';
    }

    final response = await _apiClient.post<Map<String, dynamic>>(
      ApiEndpoints.auth.resetPassword,
      data: <String, dynamic>{
        'token': normalizedToken,
        'newPassword': newPassword,
      },
      parser: _mapPayload,
    );
    return response.message?.trim().isNotEmpty == true
        ? response.message!.trim()
        : 'Password has been reset successfully.';
  }

  Future<void> logout() async {
    // Role logout is handled by local session removal.
    // Keep this method as a no-op to mirror web behavior.
    return;
  }

  static Map<String, dynamic> _mapPayload(dynamic json) {
    if (json is Map<String, dynamic>) {
      return json;
    }
    if (json is Map) {
      return json.map(
        (key, value) => MapEntry(key.toString(), value),
      );
    }
    return const <String, dynamic>{};
  }

  static String _extractResetToken(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return '';
    }

    final uri = Uri.tryParse(trimmed);
    if (uri != null) {
      for (final key in const ['reset-password', 'token']) {
        final value = uri.queryParameters[key]?.trim();
        if (value != null && value.isNotEmpty) {
          return value;
        }
      }
    }
    return trimmed;
  }

  Future<CurrentUser> getProfile(CurrentUser currentUser) async {
    if (AppConfig.useMockData) {
      return _mockProfile(currentUser);
    }

    final response = await _apiClient.get<CurrentUser>(
      _profileEndpoint(currentUser.role),
      options: sessionOptions(),
      parser: (json) {
        final payload = _extractProfilePayload(json);
        if (payload == null) {
          return currentUser;
        }

        final incoming =
            CurrentUser.fromJson(payload).copyWith(role: currentUser.role);
        return _mergeProfile(incoming, currentUser);
      },
    );

    return _mergeProfile(response.data, currentUser);
  }

  Future<CurrentUser> uploadProfilePhoto(
    CurrentUser currentUser, {
    required List<int> bytes,
    required String fileName,
  }) async {
    if (AppConfig.useMockData) {
      return _mockProfile(
        currentUser.copyWith(
          profileUrl:
              'https://i.pravatar.cc/300?u=${DateTime.now().millisecondsSinceEpoch}',
        ),
      );
    }

    final uploadResponse = await _apiClient.post<CurrentUser?>(
      _uploadEndpoint(currentUser),
      data: FormData.fromMap({
        'type': 'PROFILE',
        'file': MultipartFile.fromBytes(
          bytes,
          filename: fileName,
          contentType: _contentTypeForFileName(fileName),
        ),
      }),
      parser: (json) => _parseUploadedProfile(json, currentUser),
    );

    final uploadedUser = uploadResponse.data;

    final refreshed = await getProfile(uploadedUser ?? currentUser);
    final profileUrl = _firstNonEmptyString([
      uploadedUser?.profileUrl,
      refreshed.profileUrl,
      currentUser.profileUrl,
    ]);
    if (profileUrl == null || profileUrl.trim().isEmpty) {
      return refreshed;
    }

    return refreshed.copyWith(profileUrl: _appendCacheBust(profileUrl));
  }

  String _profileEndpoint(UserRole role) {
    switch (role) {
      case UserRole.superadmin:
        return ApiEndpoints.superadmin.profile;
      case UserRole.admin:
        return ApiEndpoints.admin.profile;
      case UserRole.team:
        return AuthSecurityEndpoints.teamProfile;
      case UserRole.driver:
        return AuthSecurityEndpoints.driverProfile;
      case UserRole.subuser:
      case UserRole.user:
        return ApiEndpoints.user.profile;
      case UserRole.unknown:
        throw const ApiException(message: 'Unsupported account role.');
    }
  }

  String _uploadEndpoint(CurrentUser currentUser) {
    switch (currentUser.role) {
      case UserRole.superadmin:
        return ApiEndpoints.superadmin.uploadProfile(currentUser.id);
      case UserRole.admin:
        return ApiEndpoints.admin.uploadProfile;
      case UserRole.subuser:
      case UserRole.user:
        return ApiEndpoints.user.uploadProfile;
      case UserRole.team:
      case UserRole.driver:
      case UserRole.unknown:
        throw const ApiException(
            message: 'Profile photo upload is unavailable for this role.');
    }
  }

  CurrentUser _mockProfile(CurrentUser currentUser) {
    return currentUser.copyWith(
      mobilePrefix: currentUser.mobilePrefix ?? '+1',
      mobileNumber: currentUser.mobileNumber ?? '5559876543',
      phoneNumber: currentUser.resolvedPhoneNumber ?? '+1 5559876543',
      accountStatus: currentUser.accountStatus ?? 'active',
      isVerified: currentUser.isVerified ?? true,
      addressLine: currentUser.addressLine ?? '221 Fleet Street',
      countryCode: currentUser.countryCode ?? 'US',
      stateCode: currentUser.stateCode ?? 'CA',
      cityName: currentUser.cityName ?? 'San Francisco',
      pincode: currentUser.pincode ?? '94107',
      profileUrl: currentUser.profileUrl ??
          'https://i.pravatar.cc/300?u=${currentUser.role.apiValue}',
    );
  }

  CurrentUser _mergeProfile(CurrentUser incoming, CurrentUser fallback) {
    return fallback.copyWith(
      id: incoming.id.isNotEmpty ? incoming.id : fallback.id,
      name: incoming.name.isNotEmpty ? incoming.name : fallback.name,
      email: incoming.email.isNotEmpty ? incoming.email : fallback.email,
      role: fallback.role,
      username:
          incoming.username.isNotEmpty ? incoming.username : fallback.username,
      profileUrl: incoming.profileUrl ?? fallback.profileUrl,
      phoneNumber: incoming.resolvedPhoneNumber ?? fallback.resolvedPhoneNumber,
      accountStatus: incoming.accountStatus ?? fallback.accountStatus,
      isVerified: incoming.isVerified ?? fallback.isVerified,
      mobilePrefix: incoming.mobilePrefix ?? fallback.mobilePrefix,
      mobileNumber: incoming.mobileNumber ?? fallback.mobileNumber,
      addressLine: incoming.addressLine ?? fallback.addressLine,
      countryCode: incoming.countryCode ?? fallback.countryCode,
      stateCode: incoming.stateCode ?? fallback.stateCode,
      cityName: incoming.cityName ?? fallback.cityName,
      pincode: incoming.pincode ?? fallback.pincode,
    );
  }

  CurrentUser? _parseUploadedProfile(dynamic json, CurrentUser currentUser) {
    final payload = _extractProfilePayload(json);
    if (payload != null) {
      final incoming =
          CurrentUser.fromJson(payload).copyWith(role: currentUser.role);
      return _mergeProfile(incoming, currentUser);
    }

    final uploadedProfileUrl = _extractUploadedProfileUrl(json);
    if (uploadedProfileUrl == null) {
      return null;
    }

    return currentUser.copyWith(profileUrl: uploadedProfileUrl);
  }

  Map<String, dynamic>? _extractProfilePayload(dynamic json) {
    if (json is! Map<String, dynamic>) {
      return null;
    }

    if (_looksLikeProfilePayload(json)) {
      return json;
    }

    for (final key in const ['data', 'user', 'profile', 'result']) {
      final nested = _extractProfilePayload(json[key]);
      if (nested != null) {
        return nested;
      }
    }

    return null;
  }

  bool _looksLikeProfilePayload(Map<String, dynamic> json) {
    for (final key in const [
      'id',
      'userId',
      'user_id',
      'uid',
      'name',
      'displayName',
      'display_name',
      'fullName',
      'full_name',
      'email',
      'profileUrl',
      'profile_url',
      'avatar',
      'avatar_url',
      'image',
      'image_url',
    ]) {
      if (json.containsKey(key)) {
        return true;
      }
    }

    return false;
  }

  String? _extractUploadedProfileUrl(dynamic json) {
    if (json is String) {
      final normalized = json.trim();
      if (_looksLikeProfileUrl(normalized)) {
        return normalized;
      }
      return null;
    }

    if (json is List) {
      for (final item in json) {
        final nested = _extractUploadedProfileUrl(item);
        if (nested != null) {
          return nested;
        }
      }
      return null;
    }

    if (json is! Map<String, dynamic>) {
      return null;
    }

    final direct = _firstNonEmptyString([
      json['profileUrl'],
      json['profileURL'],
      json['profile_url'],
      json['profileImage'],
      json['profileImageUrl'],
      json['profile_image_url'],
      json['profile_image'],
      json['profilePicture'],
      json['profile_picture'],
      json['profilePhoto'],
      json['profile_photo'],
      json['profilePath'],
      json['profile_path'],
      json['avatar'],
      json['avatarPath'],
      json['avatar_path'],
      json['avatarUrl'],
      json['avatar_url'],
      json['image'],
      json['imagePath'],
      json['image_path'],
      json['imageUrl'],
      json['image_url'],
      json['photo'],
      json['photoPath'],
      json['photo_path'],
      json['photoUrl'],
      json['photo_url'],
      json['url'],
      json['path'],
      json['location'],
      json['storedName'],
      json['stored_name'],
      json['fileName'],
      json['file_name'],
      json['filePath'],
      json['file_path'],
      json['filepath'],
      json['fileUrl'],
      json['file_url'],
    ]);
    if (direct != null && _looksLikeProfileUrl(direct)) {
      return direct;
    }

    for (final key in const [
      'data',
      'result',
      'user',
      'profile',
      'file',
      'image',
      'photo',
      'avatar',
    ]) {
      final nested = _extractUploadedProfileUrl(json[key]);
      if (nested != null) {
        return nested;
      }
    }

    return null;
  }

  bool _looksLikeProfileUrl(String value) {
    final normalized = value.trim();
    if (normalized.isEmpty) {
      return false;
    }

    if (normalized.startsWith('data:image/')) {
      return true;
    }

    if (normalized.startsWith('http://') ||
        normalized.startsWith('https://') ||
        normalized.startsWith('/')) {
      return true;
    }

    if (!normalized.contains(RegExp(r'\s')) &&
        (normalized.contains('/') || normalized.contains('\\'))) {
      return true;
    }

    return RegExp(
      r'\.(png|jpg|jpeg|gif|webp|bmp|svg)(\?|$)',
      caseSensitive: false,
    ).hasMatch(normalized);
  }

  MediaType _contentTypeForFileName(String fileName) {
    final normalized = fileName.trim().toLowerCase();
    if (normalized.endsWith('.png')) {
      return MediaType('image', 'png');
    }
    if (normalized.endsWith('.webp')) {
      return MediaType('image', 'webp');
    }
    if (normalized.endsWith('.gif')) {
      return MediaType('image', 'gif');
    }
    if (normalized.endsWith('.bmp')) {
      return MediaType('image', 'bmp');
    }
    if (normalized.endsWith('.svg')) {
      return MediaType('image', 'svg+xml');
    }

    return MediaType('image', 'jpeg');
  }

  String? _firstNonEmptyString(List<dynamic> values) {
    for (final value in values) {
      final normalized = value?.toString().trim();
      if (normalized != null && normalized.isNotEmpty) {
        return normalized;
      }
    }

    return null;
  }

  String _appendCacheBust(String url) {
    final uri = Uri.tryParse(url);
    final version = DateTime.now().millisecondsSinceEpoch.toString();
    if (uri == null) {
      final separator = url.contains('?') ? '&' : '?';
      return '$url${separator}v=$version';
    }

    final parameters = Map<String, String>.from(uri.queryParameters);
    parameters['v'] = version;
    return uri.replace(queryParameters: parameters).toString();
  }
}
