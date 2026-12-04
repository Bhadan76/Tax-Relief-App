import '../models/notification_item_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/notifications_remote_data_source.dart';

/// Repository managing notification center feeds and read states.
class NotificationRepository {
  NotificationRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required NotificationsRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final NotificationsRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;

  List<NotificationItemModel> fetchNotifications() {
    return _apiClient.allowMockData
        ? _mockProvider.getNotifications()
        : const [];
  }

  Future<Object?> loadNotifications({
    String type = 'all',
    int page = 1,
    int limit = 20,
  }) =>
      _remoteDataSource.getNotifications(type: type, page: page, limit: limit);

  Future<void> markRead(String notificationId) =>
      _remoteDataSource.markRead(notificationId);

  Future<void> markAllRead() => _remoteDataSource.markAllRead();
}
