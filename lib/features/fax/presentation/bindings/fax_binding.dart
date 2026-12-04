import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../../documents/data/datasources/documents_remote_data_source.dart';
import '../../../documents/data/repositories/documents_repository.dart';
import '../../data/datasources/fax_remote_data_source.dart';
import '../../data/repositories/fax_repository.dart';
import '../controllers/fax_controller.dart';

/// Dependency binding for Send a Fax workflow overview.
class FaxBinding extends Bindings {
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
    if (!Get.isRegistered<FaxRemoteDataSource>()) {
      Get.lazyPut<FaxRemoteDataSource>(
        () => FaxRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<FaxRepository>()) {
      Get.lazyPut<FaxRepository>(
        () => FaxRepository(
          apiClient: Get.find<ApiClient>(),
          remoteDataSource: Get.find<FaxRemoteDataSource>(),
        ),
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
    if (!Get.isRegistered<FaxController>()) {
      Get.lazyPut<FaxController>(
        () => FaxController(
          repository: Get.find<DocumentsRepository>(),
          faxRepository: Get.find<FaxRepository>(),
        ),
        fenix: true,
      );
    }
  }
}
