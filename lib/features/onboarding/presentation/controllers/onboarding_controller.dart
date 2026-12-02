import 'dart:async';

import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';

/// Controller managing Splash auto-navigation and Welcome CTA routing.
class OnboardingController extends GetxController {
  OnboardingController({this.autoNavigateFromSplash = true});

  final bool autoNavigateFromSplash;
  Timer? _splashTimer;

  void startSplashSequence() {
    if (!autoNavigateFromSplash) return;
    _splashTimer?.cancel();
    _splashTimer = Timer(const Duration(milliseconds: 1600), () {
      if (Get.currentRoute == Routes.splash) {
        Get.offNamed<void>(Routes.welcome);
      }
    });
  }

  void goToRegister() {
    Get.toNamed<void>(Routes.register);
  }

  void goToLogin() {
    Get.toNamed<void>(Routes.login);
  }

  @override
  void onClose() {
    _splashTimer?.cancel();
    super.onClose();
  }
}
