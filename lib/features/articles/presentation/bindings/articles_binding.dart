import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/articles_remote_data_source.dart';
import '../../data/repositories/articles_repository.dart';
import '../controllers/articles_controller.dart';

/// Dependency binding for Tax Articles browse and article details screens.
class ArticlesBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<ArticlesRemoteDataSource>()) {
      Get.lazyPut<ArticlesRemoteDataSource>(
        () => ArticlesRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<ArticlesRepository>()) {
      Get.lazyPut<ArticlesRepository>(
        () => ArticlesRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<ArticlesRemoteDataSource>(),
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
