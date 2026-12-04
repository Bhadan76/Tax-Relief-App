import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/home_remote_data_source.dart';
import '../../data/repositories/home_repository.dart';
import '../../../notifications/data/datasources/notifications_remote_data_source.dart';
import '../../../notifications/data/repositories/notification_repository.dart';
import '../../../notifications/presentation/controllers/notifications_controller.dart';
import '../controllers/home_controller.dart';

/// Dependency binding for the Home dashboard module.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<HomeRemoteDataSource>()) {
      Get.lazyPut<HomeRemoteDataSource>(
        () => HomeRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<NotificationsRemoteDataSource>()) {
      Get.lazyPut<NotificationsRemoteDataSource>(
        () => NotificationsRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    Get.lazyPut<HomeRepository>(
      () => HomeRepository(
        apiClient: Get.find<ApiClient>(),
        mockProvider: Get.find<MockDataProvider>(),
        remoteDataSource: Get.find<HomeRemoteDataSource>(),
      ),
    );
    if (!Get.isRegistered<NotificationsController>()) {
      Get.lazyPut<NotificationRepository>(
        () => NotificationRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<NotificationsRemoteDataSource>(),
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
