import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/subscription_repository.dart';
import '../controllers/subscription_controller.dart';

/// Dependency binding for Subscription selection, upgrade, and management views.
class SubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<SubscriptionRepository>()) {
      Get.lazyPut<SubscriptionRepository>(
        () => SubscriptionRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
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
