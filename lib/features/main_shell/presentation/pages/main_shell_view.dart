import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/tax_bottom_nav_bar.dart';
import '../../../documents/presentation/pages/documents_view.dart';
import '../../../home/presentation/pages/home_view.dart';
import '../../../profile/presentation/pages/profile_view.dart';
import '../../../tax_services/presentation/pages/tax_services_view.dart';
import '../controllers/main_shell_controller.dart';

/// Persistent navigation shell holding the 4 main tabs and centered AI Chat FAB.
class MainShellView extends GetView<MainShellController> {
  const MainShellView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Obx(
            () => IndexedStack(
              index: controller.currentIndex.value,
              children: const [
                HomeView(),
                TaxServicesView(),
                DocumentsView(),
                ProfileView(),
              ],
            ),
          ),
          Obx(
            () => TaxBottomNavBar(
              currentIndex: controller.currentIndex.value,
              onTabSelected: controller.selectTab,
              onChatFabTap: controller.openAiChat,
            ),
          ),
        ],
      ),
    );
  }
}
