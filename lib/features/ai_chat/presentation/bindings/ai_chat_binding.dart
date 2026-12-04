import 'package:get/get.dart';
import '../../../../app/bindings/app_binding.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/chat_repository.dart';
import '../../../home/data/datasources/home_remote_data_source.dart';
import '../../../home/data/repositories/home_repository.dart';
import '../../../profile/data/repositories/profile_repository.dart';
import '../../../profile/presentation/bindings/profile_binding.dart';
import '../../../support/presentation/bindings/support_binding.dart';
import '../../data/datasources/chat_remote_data_source.dart';
import '../controllers/ai_chat_controller.dart';

/// Dependency binding for AI Tax Assistant chat hub, history, disclaimer, and conversation.
class AiChatBinding extends Bindings {
  @override
  void dependencies() {
    AppBinding.ensureRegistered();
    ProfileBinding().dependencies();
    SupportBinding().dependencies();
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<HomeRemoteDataSource>()) {
      Get.lazyPut<HomeRemoteDataSource>(
        () => HomeRemoteDataSource(Get.find<ApiClient>()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<HomeRepository>()) {
      Get.lazyPut<HomeRepository>(
        () => HomeRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<HomeRemoteDataSource>(),
        ),
        fenix: true,
      );
    }
    if (!Get.isRegistered<ChatRepository>()) {
      if (!Get.isRegistered<ChatRemoteDataSource>()) {
        Get.lazyPut<ChatRemoteDataSource>(
          () => ChatRemoteDataSource(Get.find<ApiClient>()),
          fenix: true,
        );
      }
      Get.lazyPut<ChatRepository>(
        () => ChatRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
          remoteDataSource: Get.find<ChatRemoteDataSource>(),
        ),
        fenix: true,
      );
    }
    if (!Get.isRegistered<AiChatController>()) {
      Get.lazyPut<AiChatController>(
        () => AiChatController(
          chatRepository: Get.find<ChatRepository>(),
          homeRepository: Get.find<HomeRepository>(),
          profileRepository: Get.find<ProfileRepository>(),
        ),
        fenix: true,
      );
    }
  }
}
