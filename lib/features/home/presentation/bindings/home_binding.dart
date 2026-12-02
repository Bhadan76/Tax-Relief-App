import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/home_repository.dart';
import '../../../notifications/data/repositories/notification_repository.dart';
import '../../../notifications/presentation/controllers/notifications_controller.dart';
import '../controllers/home_controller.dart';

/// Dependency binding for the Home dashboard module.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    Get.lazyPut<HomeRepository>(
      () => HomeRepository(
        apiClient: Get.find<ApiClient>(),
        mockProvider: Get.find<MockDataProvider>(),
      ),
    );
    if (!Get.isRegistered<NotificationsController>()) {
      Get.lazyPut<NotificationRepository>(
        () => NotificationRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
        ),
      );
      Get.lazyPut<NotificationsController>(
        () => NotificationsController(
          repository: Get.find<NotificationRepository>(),
        ),
      );
    }
    Get.lazyPut<HomeController>(
      () => HomeController(
        homeRepository: Get.find<HomeRepository>(),
        notificationsController: Get.find<NotificationsController>(),
      ),
    );
  }
}
