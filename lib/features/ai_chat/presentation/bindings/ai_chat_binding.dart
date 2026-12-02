import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../../data/repositories/chat_repository.dart';
import '../../../home/data/repositories/home_repository.dart';
import '../controllers/ai_chat_controller.dart';

/// Dependency binding for AI Tax Assistant chat hub, history, disclaimer, and conversation.
class AiChatBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }
    if (!Get.isRegistered<MockDataProvider>()) {
      Get.put<MockDataProvider>(MockDataProvider(), permanent: true);
    }
    if (!Get.isRegistered<HomeRepository>()) {
      Get.lazyPut<HomeRepository>(
        () => HomeRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
        ),
        fenix: true,
      );
    }
    if (!Get.isRegistered<ChatRepository>()) {
      Get.lazyPut<ChatRepository>(
        () => ChatRepository(
          apiClient: Get.find<ApiClient>(),
          mockProvider: Get.find<MockDataProvider>(),
        ),
        fenix: true,
      );
    }
    if (!Get.isRegistered<AiChatController>()) {
      Get.lazyPut<AiChatController>(
        () => AiChatController(
          chatRepository: Get.find<ChatRepository>(),
          homeRepository: Get.find<HomeRepository>(),
        ),
        fenix: true,
      );
    }
  }
}
