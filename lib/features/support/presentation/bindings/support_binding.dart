import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/support_remote_data_source.dart';
import '../../data/repositories/support_repository.dart';
import '../controllers/support_controller.dart';

/// Dependency binding for Help & FAQs screen.
class SupportBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<SupportRemoteDataSource>()) {
      Get.lazyPut<SupportRemoteDataSource>(
        () => SupportRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<SupportRepository>()) {
      Get.lazyPut<SupportRepository>(
        () => SupportRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<SupportRemoteDataSource>(),
        ),
        fenix: true,
      );
    }
    if (!Get.isRegistered<SupportController>()) {
      Get.lazyPut<SupportController>(
        () => SupportController(repository: Get.find<SupportRepository>()),
        fenix: true,
      );
    }
  }
}
