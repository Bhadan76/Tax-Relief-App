import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/documents_remote_data_source.dart';
import '../../data/repositories/documents_repository.dart';
import '../controllers/documents_controller.dart';

/// Dependency binding for Documents hub and Folder Categories views.
class DocumentsBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<DocumentsRemoteDataSource>()) {
      Get.lazyPut<DocumentsRemoteDataSource>(
        () => DocumentsRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<DocumentsRepository>()) {
      Get.lazyPut<DocumentsRepository>(
        () => DocumentsRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<DocumentsRemoteDataSource>(),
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
