import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../../home/data/repositories/home_repository.dart';
import '../../../notifications/data/repositories/notification_repository.dart';
import '../../../documents/presentation/bindings/documents_binding.dart';
import '../../../home/presentation/controllers/home_controller.dart';
import '../../../notifications/presentation/controllers/notifications_controller.dart';
import '../../../profile/presentation/bindings/profile_binding.dart';
import '../../../tax_services/presentation/bindings/tax_services_binding.dart';
import '../controllers/main_shell_controller.dart';

/// Dependency binding for the authenticated shell, tabs, and Notification badge.
class MainShellBinding extends Bindings {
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
    Get.lazyPut<HomeController>(
      () => HomeController(
        homeRepository: Get.find<HomeRepository>(),
        notificationsController: Get.find<NotificationsController>(),
      ),
    );
    TaxServicesBinding().dependencies();
    DocumentsBinding().dependencies();
    ProfileBinding().dependencies();
    Get.lazyPut<MainShellController>(MainShellController.new);
  }
}
