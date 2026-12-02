import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/tax_services_repository.dart';
import '../controllers/tax_services_controller.dart';

/// Dependency binding for Tax Services, IRS Contact, Nearby Map, and State Agency views.
class TaxServicesBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<TaxServicesRepository>()) {
      Get.lazyPut<TaxServicesRepository>(
        () => TaxServicesRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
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
