import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../datasources/profile_remote_data_source.dart';

class ProfileRepository {
  const ProfileRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required ProfileRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final ProfileRemoteDataSource _remoteDataSource;

  Future<UserProfileModel> getMe() async {
    if (_apiClient.allowMockData) return _mockProvider.getDefaultProfile();
    final data = requireJsonMap(await _remoteDataSource.getMe(), '/users/me');
    final user = data['user'] ?? data['profile'] ?? data;
    return UserProfileModel.fromJson(requireJsonMap(user, '/users/me user'));
  }

  Future<UserProfileModel> updateProfile({
    required String fullName,
    required String phoneCode,
    required String phone,
    String? avatarPath,
  }) async {
    if (_apiClient.allowMockData) {
      final current = _mockProvider.getDefaultProfile();
      return UserProfileModel(
        id: current.id,
        fullName: fullName,
        firstName: fullName.split(' ').first,
        email: current.email,
        phoneCode: phoneCode,
        phoneNumber: phone,
        avatarAsset: current.avatarAsset,
        isTrialActive: current.isTrialActive,
        trialTimeRemaining: current.trialTimeRemaining,
      );
    }
    final data = await _remoteDataSource.updateProfile(
      fullName: fullName,
      phoneCode: phoneCode,
      phone: phone,
      avatarPath: avatarPath,
    );
    if (data == null) return getMe();
    final response = requireJsonMap(data, '/users/me');
    return UserProfileModel.fromJson(
      requireJsonMap(
        response['user'] ?? response['profile'] ?? response,
        '/users/me user',
      ),
    );
  }

  Future<void> updatePrivacy({
    required bool saveChatHistory,
    required bool usageAnalytics,
    required bool marketingEmails,
  }) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.updatePrivacy(
      saveChatHistory: saveChatHistory,
      usageAnalytics: usageAnalytics,
      marketingEmails: marketingEmails,
    );
  }

  Future<void> updateNotificationSettings({
    required bool fax,
    required bool billing,
    required bool deadlines,
    required bool articles,
    required bool appUpdates,
  }) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.updateNotificationSettings(
      fax: fax,
      billing: billing,
      deadlines: deadlines,
      articles: articles,
      appUpdates: appUpdates,
    );
  }

  Future<void> acceptAiDisclaimer() async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.acceptAiDisclaimer();
  }

  Future<void> requestDataExport() async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.requestDataExport();
  }

  Future<void> registerDeviceToken({
    required String token,
    required String platform,
  }) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.registerDeviceToken(
      token: token,
      platform: platform,
    );
  }

  Future<void> deleteAllChats() async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.deleteAllChats();
  }

  Future<void> deleteAllDocuments() async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.deleteAllDocuments();
  }

  Future<void> deleteAccount({required String reason}) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.deleteAccount(confirm: 'DELETE', reason: reason);
    await _apiClient.clearTokens();
  }
}
