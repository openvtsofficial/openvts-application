import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/api_exception.dart';
import '../../../core/api/api_options.dart';
import '../../../core/localization/app_language.dart';
import '../../../shared/utils/localization_patch.dart';
import '../models/user_settings_model.dart';

class UserSettingsService {
  UserSettingsService(this._apiClient);

  final ApiClient _apiClient;

  static final Options _readOptions = normalReadOptions();

  static final Options _mutationOptions = normalWriteOptions();

  static final Options _multipartOptions = uploadOptions().copyWith(
    contentType: Headers.multipartFormDataContentType,
  );

  Future<UserSettingsProfile> getProfile() async {
    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.user.profile,
      options: _readOptions,
      parser: (json) => json,
    );

    if (_apiClient.isDemoMode) {
      final companyResponse = await _apiClient.get<dynamic>(
        '/demo/companydetails',
        options: _readOptions,
        parser: (json) => json,
      );
      return UserSettingsProfile.fromDynamic(
        _mergeDemoProfile(response.data, companyResponse.data),
      );
    }

    return UserSettingsProfile.fromDynamic(response.data);
  }

  Future<UserSettingsProfile> updateProfile(
    UserUpdateProfileRequest request,
  ) async {
    await _apiClient.patch<void>(
      ApiEndpoints.user.profile,
      data: request.toJson(),
      options: _mutationOptions,
      parser: (_) {},
    );

    return getProfile();
  }

  Future<void> updateCompany(UserUpdateCompanyRequest request) async {
    await _apiClient.patch<void>(
      ApiEndpoints.user.companyDetails,
      data: request.toJson(),
      options: _mutationOptions,
      parser: (_) {},
    );
  }

  Future<void> changePassword(UserChangePasswordRequest request) async {
    await _apiClient.patch<void>(
      ApiEndpoints.user.updatePassword,
      data: request.toJson(),
      options: _mutationOptions,
      parser: (_) {},
    );
  }

  Future<UserSettingsProfile> uploadProfilePhoto({
    required List<int> bytes,
    required String fileName,
  }) async {
    final formData = FormData();
    formData.fields.add(const MapEntry('type', 'PROFILE'));
    formData.files.add(
      MapEntry(
        'file',
        MultipartFile.fromBytes(
          bytes,
          filename: fileName,
          contentType: _guessContentType(fileName),
        ),
      ),
    );

    await _apiClient.post<void>(
      ApiEndpoints.user.uploadProfile,
      data: formData,
      options: _multipartOptions,
      parser: (_) {},
    );

    return getProfile();
  }

  Future<void> requestEmailOtp() async {
    await _apiClient.post<void>(
      ApiEndpoints.user.profileVerifyEmailRequest,
      options: _mutationOptions,
      parser: (_) {},
    );
  }

  Future<void> confirmEmailOtp(String otp) async {
    await _apiClient.post<void>(
      ApiEndpoints.user.profileVerifyEmailConfirm,
      data: UserOtpConfirmRequest(otp: otp).toJson(),
      options: _mutationOptions,
      parser: (_) {},
    );
  }

  Future<void> requestWhatsAppOtp() async {
    await _apiClient.post<void>(
      ApiEndpoints.user.profileVerifyWhatsAppRequest,
      options: _mutationOptions,
      parser: (_) {},
    );
  }

  Future<void> confirmWhatsAppOtp(String otp) async {
    await _apiClient.post<void>(
      ApiEndpoints.user.profileVerifyWhatsAppConfirm,
      data: UserOtpConfirmRequest(otp: otp).toJson(),
      options: _mutationOptions,
      parser: (_) {},
    );
  }

  Future<UserEmailSubscriptionStatus> getEmailSubscription() async {
    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.user.profileEmailSubscription,
      options: _readOptions,
      parser: (json) => json,
    );

    return UserEmailSubscriptionStatus.fromDynamic(response.data);
  }

  Future<UserEmailSubscriptionStatus> subscribeEmail() async {
    final response = await _apiClient.post<dynamic>(
      ApiEndpoints.user.profileEmailSubscribe,
      options: _mutationOptions,
      parser: (json) => json,
    );

    final parsed = UserEmailSubscriptionStatus.fromDynamic(response.data);
    if (parsed.isSubscribed) {
      return parsed;
    }

    return getEmailSubscription();
  }

  Future<UserLocalizationSettings> getLocalization() async {
    try {
      final response = await _apiClient.get<dynamic>(
        ApiEndpoints.user.localization,
        options: _readOptions,
        parser: (json) => json,
      );

      return UserLocalizationSettings.fromDynamic(response.data);
    } catch (error) {
      if (_isLocalizationMissingError(error)) {
        return UserLocalizationSettings.defaults;
      }
      rethrow;
    }
  }

  Future<UserLocalizationSettings> updateLocalization(
    UserLocalizationSettings settings, {
    UserLocalizationSettings? previous,
  }) async {
    final patch = changedLocalizationFields(
        settings.toPatchJson(), previous?.toPatchJson());
    if (patch.isEmpty) return settings;
    final response = await _apiClient.patch<dynamic>(
      ApiEndpoints.user.localization,
      data: patch,
      options: _mutationOptions,
      parser: (json) => json,
    );

    if (response.data == null) {
      return settings;
    }

    final saved = UserLocalizationSettings.fromDynamic(response.data);
    return AppLanguage.find(settings.language)?.deviceOnly == true
        ? saved.copyWith(language: settings.language)
        : saved;
  }

  Future<List<UserLanguageOption>> getLanguages() async {
    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.public.languages,
      options: _readOptions,
      parser: (json) => json,
    );

    return UserLanguageOption.listFromDynamic(response.data);
  }

  Future<List<UserDateFormatOption>> getDateFormats() async {
    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.public.dateFormats,
      options: _readOptions,
      parser: (json) => json,
    );

    return UserDateFormatOption.listFromDynamic(response.data);
  }

  Future<List<String>> getTimezones() async {
    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.public.timezones,
      options: _readOptions,
      parser: (json) => json,
    );

    return _coerceStringList(response.data);
  }

  Future<List<UserCountryOption>> getCountries() async {
    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.public.countries,
      options: _readOptions,
      parser: (json) => json,
    );

    return UserCountryOption.listFromDynamic(response.data);
  }

  Future<List<UserMobilePrefixOption>> getMobilePrefixes() async {
    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.public.mobilePrefix,
      options: _readOptions,
      parser: (json) => json,
    );

    return UserMobilePrefixOption.listFromDynamic(response.data);
  }

  Future<List<UserStateOption>> getStates(String countryCode) async {
    final normalizedCountryCode = countryCode.trim().toUpperCase();
    if (normalizedCountryCode.isEmpty) {
      return const <UserStateOption>[];
    }

    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.public.states(normalizedCountryCode),
      options: _readOptions,
      parser: (json) => json,
    );

    return UserStateOption.listFromDynamic(response.data);
  }

  Future<List<UserCityOption>> getCities(
    String countryCode,
    String stateCode,
  ) async {
    final normalizedCountryCode = countryCode.trim().toUpperCase();
    final normalizedStateCode = stateCode.trim().toUpperCase();
    if (normalizedCountryCode.isEmpty || normalizedStateCode.isEmpty) {
      return const <UserCityOption>[];
    }

    final response = await _apiClient.get<dynamic>(
      ApiEndpoints.public.cities(normalizedCountryCode, normalizedStateCode),
      options: _readOptions,
      parser: (json) => json,
    );

    return UserCityOption.listFromDynamic(response.data);
  }

  bool _isLocalizationMissingError(Object error) {
    if (error is ApiException) {
      final message = error.message.trim().toLowerCase();
      if (message.contains('localization') && message.contains('not found')) {
        return true;
      }

      final detailsMessage = _extractErrorMessage(error.details)?.toLowerCase();
      if (detailsMessage != null &&
          detailsMessage.contains('localization') &&
          detailsMessage.contains('not found')) {
        return true;
      }
    }

    if (error is DioException) {
      final message = _extractErrorMessage(error.response?.data)?.toLowerCase();
      if (message != null &&
          message.contains('localization') &&
          message.contains('not found')) {
        return true;
      }
    }

    return false;
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map) {
      final map = data.map((key, value) => MapEntry(key.toString(), value));

      for (final key in const ['message', 'error']) {
        final value = map[key];
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }

      final nested = map['data'];
      if (!identical(nested, data)) {
        return _extractErrorMessage(nested);
      }
    }

    if (data is String && data.trim().isNotEmpty) {
      return data.trim();
    }

    return null;
  }

  List<String> _coerceStringList(dynamic data) {
    List<dynamic>? list;

    if (data is List) {
      list = data;
    } else if (data is Map) {
      final map = data.map((key, value) => MapEntry(key.toString(), value));
      for (final key in const ['data', 'items', 'timezones', 'list']) {
        final value = map[key];
        if (value is List) {
          list = value;
          break;
        }

        if (value is Map) {
          final nested = value.map(
            (key, value) => MapEntry(key.toString(), value),
          );
          for (final nestedKey in const ['data', 'items', 'list']) {
            final nestedValue = nested[nestedKey];
            if (nestedValue is List) {
              list = nestedValue;
              break;
            }
          }
          if (list != null) {
            break;
          }
        }
      }
    }

    if (list == null) {
      return const <String>[];
    }

    return list
        .map((entry) {
          if (entry is String) {
            return entry;
          }
          if (entry is Map) {
            final map = entry.map(
              (key, value) => MapEntry(key.toString(), value),
            );
            for (final key in const ['value', 'name', 'code', 'label']) {
              final value = map[key];
              if (value is String && value.trim().isNotEmpty) {
                return value;
              }
            }
          }
          return entry?.toString() ?? '';
        })
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .toList(growable: false);
  }

  Map<String, dynamic> _mergeDemoProfile(
    dynamic profilePayload,
    dynamic companyPayload,
  ) {
    final profile = _asMap(profilePayload);
    final company = _asMap(companyPayload);
    final address = _asMap(company['address']);
    final line1 = address['line1']?.toString().trim() ?? '';
    final line2 = address['line2']?.toString().trim() ?? '';

    return <String, dynamic>{
      ...profile,
      'uid': 1,
      'mobilePrefix': '+1',
      'mobileNumber': '5550100000',
      'isEmailVerified': true,
      'isMobileVerified': true,
      'company': <String, dynamic>{
        'id': 1,
        'name': company['companyName'],
        'websiteUrl': company['website'],
      },
      'address': <String, dynamic>{
        'id': 1,
        'addressLine': <String>[
          if (line1.isNotEmpty) line1,
          if (line2.isNotEmpty) line2,
        ].join(', '),
        'countryCode': 'US',
        'stateCode': address['state'] ?? 'NY',
        'cityName': address['city'] ?? 'New York City',
        'pincode': address['postalCode'] ?? '10001',
        'fullAddress': <String>[
          if (line1.isNotEmpty) line1,
          if (line2.isNotEmpty) line2,
          if (address['city'] != null) address['city'].toString(),
          if (address['state'] != null) address['state'].toString(),
          if (address['postalCode'] != null) address['postalCode'].toString(),
        ].join(', '),
      },
    };
  }

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return value.map((key, item) => MapEntry(key.toString(), item));
    }
    return const <String, dynamic>{};
  }

  static MediaType? _guessContentType(String fileName) {
    final lower = fileName.toLowerCase();
    final dot = lower.lastIndexOf('.');
    if (dot < 0 || dot == lower.length - 1) {
      return null;
    }

    final ext = lower.substring(dot + 1);
    switch (ext) {
      case 'png':
        return MediaType('image', 'png');
      case 'jpg':
      case 'jpeg':
        return MediaType('image', 'jpeg');
      case 'gif':
        return MediaType('image', 'gif');
      case 'webp':
        return MediaType('image', 'webp');
      default:
        return null;
    }
  }
}
