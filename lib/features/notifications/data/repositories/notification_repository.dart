import '../models/notification_item_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository managing notification center feeds and read states.
class NotificationRepository {
  NotificationRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  List<NotificationItemModel> fetchNotifications() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getNotifications();
  }
}
