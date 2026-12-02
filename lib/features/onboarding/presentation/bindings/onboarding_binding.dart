import 'package:get/get.dart';
import '../controllers/onboarding_controller.dart';

/// Dependency binding for Onboarding screens (Splash and Welcome).
class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingController>(OnboardingController.new);
  }
}
