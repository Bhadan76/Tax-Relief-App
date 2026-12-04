import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> getMe() async {
    final response = await _apiClient.get('users/me');
    return response.data;
  }

  Future<Object?> updateProfile({
    required String fullName,
    required String phoneCode,
    required String phone,
    String? avatarPath,
  }) async {
    final form = FormData.fromMap({
      'fullName': fullName,
      'phoneCode': phoneCode,
      'phone': phone,
      if (avatarPath != null)
        'avatar': await MultipartFile.fromFile(
          avatarPath,
          filename: avatarPath.split(RegExp(r'[\\/]')).last,
        ),
    });
    final response = await _apiClient.patch('users/me', data: form);
    return response.data;
  }

  Future<void> updatePrivacy({
    required bool saveChatHistory,
    required bool usageAnalytics,
    required bool marketingEmails,
  }) async {
    await _apiClient.patch(
      'users/me/privacy',
      data: {
        'saveChatHistory': saveChatHistory,
        'usageAnalytics': usageAnalytics,
        'marketingEmails': marketingEmails,
      },
    );
  }

  Future<void> updateNotificationSettings({
    required bool fax,
    required bool billing,
    required bool deadlines,
    required bool articles,
    required bool appUpdates,
  }) async {
    await _apiClient.patch(
      'users/me/notification-settings',
      data: {
        'fax': fax,
        'billing': billing,
        'deadlines': deadlines,
        'articles': articles,
        'appUpdates': appUpdates,
      },
    );
  }

  Future<void> acceptAiDisclaimer() async {
    await _apiClient.post('users/me/accept-ai-disclaimer');
  }

  Future<void> requestDataExport() async {
    await _apiClient.post('users/me/export');
  }

  Future<void> registerDeviceToken({
    required String token,
    required String platform,
  }) async {
    await _apiClient.post(
      'users/me/device-token',
      data: {'token': token, 'platform': platform},
    );
  }

  Future<void> deleteAllChats() async {
    await _apiClient.delete('users/me/chats');
  }

  Future<void> deleteAllDocuments() async {
    await _apiClient.delete('users/me/documents');
  }

  Future<void> deleteAccount({
    required String confirm,
    required String reason,
  }) async {
    await _apiClient.delete(
      'users/me',
      data: {'confirm': confirm, 'reason': reason},
    );
  }
}
