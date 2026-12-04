import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  static final _withoutAuth = Options(
    extra: {ApiClient.skipAuthenticationExtra: true},
  );

  Future<Object?> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      'auth/login',
      data: {'email': email, 'password': password},
      options: _withoutAuth,
    );
    return response.data;
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String phoneCode,
    required String phone,
    required String password,
  }) async {
    await _apiClient.post(
      'auth/register',
      data: {
        'fullName': fullName,
        'email': email,
        'phoneCode': phoneCode,
        'phone': phone,
        'password': password,
      },
      options: _withoutAuth,
    );
  }

  Future<Object?> verifyEmail({
    required String email,
    required String otp,
  }) async {
    final response = await _apiClient.post(
      'auth/verify-email',
      data: {'email': email, 'otp': otp},
      options: _withoutAuth,
    );
    return response.data;
  }

  Future<void> resendOtp({
    required String email,
    required String purpose,
  }) async {
    await _apiClient.post(
      'auth/resend-otp',
      data: {'email': email, 'purpose': purpose},
      options: _withoutAuth,
    );
  }

  Future<void> requestPasswordReset({required String email}) async {
    await _apiClient.post(
      'auth/forgot-password',
      data: {'email': email},
      options: _withoutAuth,
    );
  }

  Future<Object?> verifyPasswordResetOtp({
    required String email,
    required String otp,
  }) async {
    final response = await _apiClient.post(
      'auth/verify-reset-otp',
      data: {'email': email, 'otp': otp},
      options: _withoutAuth,
    );
    return response.data;
  }

  Future<void> resetPassword({
    required String resetToken,
    required String password,
  }) async {
    await _apiClient.post(
      'auth/reset-password',
      data: {'resetToken': resetToken, 'password': password},
      options: _withoutAuth,
    );
  }

  Future<Object?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await _apiClient.post(
      'auth/change-password',
      data: {'currentPassword': currentPassword, 'newPassword': newPassword},
    );
    return response.data;
  }

  Future<void> logout() async {
    await _apiClient.post('auth/logout');
  }
}
