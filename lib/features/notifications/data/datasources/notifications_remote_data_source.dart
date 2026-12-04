import '../../../../core/network/api_client.dart';

class NotificationsRemoteDataSource {
  const NotificationsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> getNotifications({
    String type = 'all',
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      'notifications',
      queryParameters: {'type': type, 'page': page, 'limit': limit},
    );
    return response.data;
  }

  Future<void> markRead(String notificationId) async {
    await _apiClient.patch(
      'notifications/${Uri.encodeComponent(notificationId)}/read',
    );
  }

  Future<void> markAllRead() async {
    await _apiClient.post('notifications/read-all');
  }
}
