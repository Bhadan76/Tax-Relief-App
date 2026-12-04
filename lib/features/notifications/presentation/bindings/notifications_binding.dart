import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/notifications_remote_data_source.dart';
import '../../data/repositories/notification_repository.dart';
import '../controllers/notifications_controller.dart';

/// Dependency binding for the Notification center.
class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<NotificationsRemoteDataSource>()) {
      Get.lazyPut<NotificationsRemoteDataSource>(
        () => NotificationsRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<NotificationRepository>()) {
      Get.lazyPut<NotificationRepository>(
        () => NotificationRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<NotificationsRemoteDataSource>(),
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
