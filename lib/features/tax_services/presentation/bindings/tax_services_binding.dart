import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/tax_services_remote_data_source.dart';
import '../../data/repositories/tax_services_repository.dart';
import '../controllers/tax_services_controller.dart';

/// Dependency binding for Tax Services, IRS Contact, Nearby Map, and State Agency views.
class TaxServicesBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<TaxServicesRemoteDataSource>()) {
      Get.lazyPut<TaxServicesRemoteDataSource>(
        () => TaxServicesRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<TaxServicesRepository>()) {
      Get.lazyPut<TaxServicesRepository>(
        () => TaxServicesRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<TaxServicesRemoteDataSource>(),
        ),
        fenix: true,
      );
    }
    if (!Get.isRegistered<TaxServicesController>()) {
      Get.lazyPut<TaxServicesController>(
        () => TaxServicesController(
          repository: Get.find<TaxServicesRepository>(),
        ),
        fenix: true,
      );
    }
  }
}
