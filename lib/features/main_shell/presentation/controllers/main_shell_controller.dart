import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';

/// Controller governing active bottom tab navigation and center AI Chat FAB.
class MainShellController extends GetxController {
  final RxInt currentIndex = 0.obs;

  void selectTab(int index) {
    currentIndex.value = index;
  }

  void openAiChat() {
    Get.toNamed<void>(Routes.aiChatHub);
  }
}
