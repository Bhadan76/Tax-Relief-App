import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/notification_repository.dart';
import '../controllers/notifications_controller.dart';

/// Dependency binding for the Notification center.
class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<NotificationRepository>()) {
      Get.lazyPut<NotificationRepository>(
        () => NotificationRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
        ),
      );
    }
    if (!Get.isRegistered<NotificationsController>()) {
      Get.lazyPut<NotificationsController>(
        () => NotificationsController(
          repository: Get.find<NotificationRepository>(),
        ),
      );
    }
  }
}
