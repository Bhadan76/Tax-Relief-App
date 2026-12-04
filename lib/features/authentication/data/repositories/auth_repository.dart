import '../models/user_profile_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/api_response.dart';
import '../datasources/auth_remote_data_source.dart';
import '../../../../data/datasources/mock_data_provider.dart';

class AuthRepository {
  AuthRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required AuthRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _remoteDataSource = remoteDataSource,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final AuthRemoteDataSource _remoteDataSource;
  final MockDataProvider _mockProvider;

  Future<UserProfileModel> login({
    required String email,
    required String password,
  }) async {
    if (_apiClient.allowMockData) return _mockProvider.getDefaultProfile();
    final data = requireJsonMap(
      await _remoteDataSource.login(email: email, password: password),
      '/auth/login',
    );
    await _saveSession(data, '/auth/login');
    final user = requireJsonMap(data['user'], '/auth/login user');
    return UserProfileModel.fromJson(user);
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String phoneCode,
    required String phone,
    required String password,
  }) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.register(
      fullName: fullName,
      email: email,
      phoneCode: phoneCode,
      phone: phone,
      password: password,
    );
  }

  Future<bool> verifyEmailOtp({
    required String email,
    required String code,
  }) async {
    if (_apiClient.allowMockData) return code.length == 6;
    final data = requireJsonMap(
      await _remoteDataSource.verifyEmail(email: email, otp: code),
      '/auth/verify-email',
    );
    await _saveSession(data, '/auth/verify-email');
    return true;
  }

  Future<void> sendRecoveryCode({required String email}) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.requestPasswordReset(email: email);
  }

  Future<void> resendOtp({
    required String email,
    required String purpose,
  }) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.resendOtp(email: email, purpose: purpose);
  }

  Future<String> verifyPasswordResetOtp({
    required String email,
    required String code,
  }) async {
    if (_apiClient.allowMockData) {
      throw const ApiException(
        message: 'Password reset is unavailable in widget-test mode.',
        code: 'MOCK_API_UNAVAILABLE',
      );
    }
    final data = requireJsonMap(
      await _remoteDataSource.verifyPasswordResetOtp(email: email, otp: code),
      '/auth/verify-reset-otp',
    );
    return requireJsonString(data, 'resetToken', '/auth/verify-reset-otp');
  }

  Future<void> resetPassword({
    required String resetToken,
    required String password,
  }) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.resetPassword(
      resetToken: resetToken,
      password: password,
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (_apiClient.allowMockData) return;
    final data = requireJsonMap(
      await _remoteDataSource.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      ),
      '/auth/change-password',
    );
    await _saveSession(data, '/auth/change-password');
  }

  Future<void> logout() async {
    if (_apiClient.allowMockData) return;
    try {
      await _remoteDataSource.logout();
    } finally {
      await _apiClient.clearTokens();
    }
  }

  Future<void> _saveSession(JsonMap data, String endpoint) async {
    final accessToken = requireJsonString(data, 'accessToken', endpoint);
    final refreshToken = requireJsonString(data, 'refreshToken', endpoint);
    await _apiClient.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}
