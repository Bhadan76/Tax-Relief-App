import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/repositories/auth_repository.dart';
import '../controllers/auth_controller.dart';

/// Dependency binding for Authentication & Account Recovery views.
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<AuthRemoteDataSource>()) {
      Get.lazyPut<AuthRemoteDataSource>(
        () => AuthRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<AuthRepository>()) {
      Get.put<AuthRepository>(
        AuthRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<AuthRemoteDataSource>(),
        ),
        permanent: true,
      );
    }
    if (!Get.isRegistered<AuthController>()) {
      Get.put<AuthController>(
        AuthController(authRepository: Get.find<AuthRepository>()),
        permanent: true,
      );
    }
  }
}
