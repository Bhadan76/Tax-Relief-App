import 'package:get/get.dart';

import '../../core/network/api_client.dart';
import '../../core/services/token_store.dart';
import '../routes/app_routes.dart';

abstract final class AppBinding {
  static void ensureRegistered() {
    if (!Get.isRegistered<TokenStore>()) {
      Get.put<TokenStore>(SecureTokenStore(), permanent: true);
    }
    if (!Get.isRegistered<ApiClient>()) {
      final apiClient = ApiClient(
        tokenStore: Get.find<TokenStore>(),
        allowMockData: Get.testMode,
      );
      apiClient.onSessionExpired = () {
        if (Get.currentRoute != Routes.login &&
            Get.currentRoute != Routes.welcome) {
          Get.offAllNamed<void>(Routes.login);
        }
      };
      Get.put<ApiClient>(apiClient, permanent: true);
    }
  }
}
