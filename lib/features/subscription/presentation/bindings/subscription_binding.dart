import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/subscription_remote_data_source.dart';
import '../../data/repositories/subscription_repository.dart';
import '../controllers/subscription_controller.dart';

/// Dependency binding for Subscription selection, upgrade, and management views.
class SubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<SubscriptionRemoteDataSource>()) {
      Get.lazyPut<SubscriptionRemoteDataSource>(
        () => SubscriptionRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<SubscriptionRepository>()) {
      Get.lazyPut<SubscriptionRepository>(
        () => SubscriptionRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<SubscriptionRemoteDataSource>(),
        ),
      );
    }
    if (!Get.isRegistered<SubscriptionController>()) {
      Get.lazyPut<SubscriptionController>(
        () => SubscriptionController(
          repository: Get.find<SubscriptionRepository>(),
        ),
      );
    }
  }
}
