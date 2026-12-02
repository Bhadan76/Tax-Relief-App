import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/repositories/auth_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// Shared MVC controller managing Login, Sign-up, Email Verification,
/// and Forgot/Reset Password states.
class AuthController extends GetxController {
  AuthController({required AuthRepository authRepository})
    : _authRepository = authRepository;

  final AuthRepository _authRepository;

  final RxBool isLoading = false.obs;
  final RxBool obscureLoginPassword = true.obs;
  final RxBool obscureRegisterPassword = true.obs;
  final RxBool obscureRegisterConfirmPassword = true.obs;
  final RxBool obscureCurrentPassword = true.obs;
  final RxBool obscureNewPassword = true.obs;
  final RxBool obscureResetConfirmPassword = true.obs;

  final RxString selectedCountryCode = '+27'.obs;
  final List<String> countryCodes = const ['+27', '+1', '+44', '+880', '+91'];

  final RxString verifyTargetEmail = 'keira@example.com'.obs;
  final RxString recoveryEmail = 'tanzidaqwe@gmail.com'.obs;
  final RxInt verifySecondsLeft = 34.obs;
  final RxInt recoverySecondsLeft = 34.obs;

  final RxString verifyOtpCode = '482'.obs;
  final RxString recoveryOtpCode = '021000'.obs;

  Timer? _verifyTimer;
  Timer? _recoveryTimer;

  void startVerifyCountdown([int seconds = 34]) {
    _verifyTimer?.cancel();
    verifySecondsLeft.value = seconds;
    _verifyTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (verifySecondsLeft.value <= 1) {
        verifySecondsLeft.value = 0;
        timer.cancel();
      } else {
        verifySecondsLeft.value--;
      }
    });
  }

  void startRecoveryCountdown([int seconds = 34]) {
    _recoveryTimer?.cancel();
    recoverySecondsLeft.value = seconds;
    _recoveryTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (recoverySecondsLeft.value <= 1) {
        recoverySecondsLeft.value = 0;
        timer.cancel();
      } else {
        recoverySecondsLeft.value--;
      }
    });
  }

  String formatCountdown(int seconds) {
    final padded = seconds.toString().padLeft(2, '0');
    return '00:$padded';
  }

  void setCountryCode(String code) {
    selectedCountryCode.value = code;
  }

  Future<void> submitLogin({
    required String email,
    required String password,
  }) async {
    _cancelCountdowns();
    isLoading.value = true;
    try {
      await _authRepository.login(email: email.trim(), password: password);
      Get.offAllNamed<void>(Routes.mainShell);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitRegister({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    isLoading.value = true;
    try {
      final cleanEmail = email.trim();
      await _authRepository.register(
        fullName: fullName.trim(),
        email: cleanEmail,
        phoneCode: selectedCountryCode.value,
        phoneNumber: phoneNumber.trim(),
        password: password,
      );
      verifyTargetEmail.value = cleanEmail.isEmpty
          ? 'keira@example.com'
          : cleanEmail;
      startVerifyCountdown();
      Get.toNamed<void>(Routes.verifyEmail);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitVerifyEmail() async {
    if (verifyOtpCode.value.length < 6) {
      Get.snackbar(
        'Verification Code',
        'Please enter all 6 digits sent to ${verifyTargetEmail.value}.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    isLoading.value = true;
    try {
      final isVerified = await _authRepository.verifyEmailOtp(
        email: verifyTargetEmail.value,
        code: verifyOtpCode.value,
      );
      if (isVerified) {
        _cancelCountdowns();
        Get.offAllNamed<void>(Routes.mainShell);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendRecoveryEmail({required String email}) async {
    isLoading.value = true;
    try {
      final cleanEmail = email.trim();
      recoveryEmail.value = cleanEmail;
      await _authRepository.sendRecoveryCode(email: cleanEmail);
      startRecoveryCountdown();
      Get.toNamed<void>(Routes.forgotPasswordOtp);
    } finally {
      isLoading.value = false;
    }
  }

  void submitRecoveryOtp() {
    if (recoveryOtpCode.value.length < 6) {
      Get.snackbar(
        'Verification Code',
        'Please enter the 6-digit recovery code.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    _recoveryTimer?.cancel();
    Get.toNamed<void>(Routes.resetPassword);
  }

  Future<void> submitResetPassword({
    required String currentPassword,
    required String newPassword,
    required VoidCallback onSuccess,
  }) async {
    isLoading.value = true;
    try {
      await _authRepository.resetPassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      _cancelCountdowns();
      onSuccess();
    } finally {
      isLoading.value = false;
    }
  }

  void goToHomepageFromReset() {
    _cancelCountdowns();
    Get.offAllNamed<void>(Routes.mainShell);
  }

  void _cancelCountdowns() {
    _verifyTimer?.cancel();
    _recoveryTimer?.cancel();
  }

  @override
  void onClose() {
    _cancelCountdowns();
    super.onClose();
  }
}
