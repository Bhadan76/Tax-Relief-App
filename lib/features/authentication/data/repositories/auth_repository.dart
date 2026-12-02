import '../models/user_profile_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository encapsulating authentication and recovery operations.
///
/// Returns mock responses until
/// [ApiClient.isConfigured] points to live endpoints.
class AuthRepository {
  AuthRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  Future<UserProfileModel> login({
    required String email,
    required String password,
  }) async {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getDefaultProfile();
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String phoneCode,
    required String phoneNumber,
    required String password,
  }) async {
    if (_apiClient.isConfigured) {}
  }

  Future<bool> verifyEmailOtp({
    required String email,
    required String code,
  }) async {
    return code.length == 6;
  }

  Future<void> sendRecoveryCode({required String email}) async {
    if (_apiClient.isConfigured) {}
  }

  Future<void> resetPassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (_apiClient.isConfigured) {}
  }
}
