import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/articles_repository.dart';
import '../controllers/articles_controller.dart';

/// Dependency binding for Tax Articles browse and article details screens.
class ArticlesBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<ArticlesRepository>()) {
      Get.lazyPut<ArticlesRepository>(
        () => ArticlesRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
        ),
      );
    }
    if (!Get.isRegistered<ArticlesController>()) {
      Get.lazyPut<ArticlesController>(
        () => ArticlesController(repository: Get.find<ArticlesRepository>()),
      );
    }
  }
}
