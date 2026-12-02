import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/documents_repository.dart';
import '../controllers/documents_controller.dart';

/// Dependency binding for Documents hub and Folder Categories views.
class DocumentsBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<DocumentsRepository>()) {
      Get.lazyPut<DocumentsRepository>(
        () => DocumentsRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
        ),
        fenix: true,
      );
    }
    if (!Get.isRegistered<DocumentsController>()) {
      Get.lazyPut<DocumentsController>(
        () => DocumentsController(repository: Get.find<DocumentsRepository>()),
        fenix: true,
      );
    }
  }
}
