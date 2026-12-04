import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/network/api_exception.dart';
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
  final RxString loginEmailError = ''.obs;
  final RxString registerEmailError = ''.obs;
  final RxString registerNameError = ''.obs;
  final RxString registerPhoneError = ''.obs;
  final RxString registerPhoneCodeError = ''.obs;
  final RxString registerPasswordError = ''.obs;

  final RxString selectedCountryCode = '+27'.obs;
  final List<String> countryCodes = const ['+27', '+1', '+44', '+880', '+91'];

  final RxString verifyTargetEmail = ''.obs;
  final RxString recoveryEmail = ''.obs;
  final RxString resetToken = ''.obs;
  final RxInt verifySecondsLeft = 0.obs;
  final RxInt recoverySecondsLeft = 0.obs;

  final RxString verifyOtpCode = ''.obs;
  final RxString recoveryOtpCode = ''.obs;

  Timer? _verifyTimer;
  Timer? _recoveryTimer;
  bool _isRecoveryPasswordReset = false;

  void startVerifyCountdown([int seconds = 60]) {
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

  void startRecoveryCountdown([int seconds = 60]) {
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
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  void setCountryCode(String code) {
    selectedCountryCode.value = code;
    registerPhoneCodeError.value = '';
  }

  Future<void> submitLogin({
    required String email,
    required String password,
  }) async {
    if (isLoading.value) return;
    loginEmailError.value = '';
    _cancelCountdowns();
    isLoading.value = true;
    try {
      await _authRepository.login(email: email.trim(), password: password);
      Get.offAllNamed<void>(Routes.mainShell);
    } on ApiException catch (error) {
      if (error.code == 'EMAIL_NOT_VERIFIED') {
        verifyTargetEmail.value = email.trim();
        verifyOtpCode.value = '';
        startVerifyCountdown();
        Get.toNamed<void>(Routes.verifyEmail);
      } else {
        _showApiError(error, login: true);
      }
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
    if (isLoading.value) return;
    registerEmailError.value = '';
    registerNameError.value = '';
    registerPhoneError.value = '';
    registerPhoneCodeError.value = '';
    registerPasswordError.value = '';
    isLoading.value = true;
    try {
      final cleanEmail = email.trim();
      await _authRepository.register(
        fullName: fullName.trim(),
        email: cleanEmail,
        phoneCode: selectedCountryCode.value,
        phone: phoneNumber.trim(),
        password: password,
      );
      verifyTargetEmail.value = cleanEmail;
      verifyOtpCode.value = '';
      startVerifyCountdown();
      Get.toNamed<void>(Routes.verifyEmail);
    } on ApiException catch (error) {
      _showApiError(error, registration: true);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitVerifyEmail() async {
    if (!RegExp(r'^\d{6}$').hasMatch(verifyOtpCode.value)) {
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
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendRecoveryEmail({required String email}) async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final cleanEmail = email.trim();
      recoveryEmail.value = cleanEmail;
      await _authRepository.sendRecoveryCode(email: cleanEmail);
      startRecoveryCountdown();
      Get.toNamed<void>(Routes.forgotPasswordOtp);
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendVerificationCode() async {
    if (verifySecondsLeft.value > 0 || isLoading.value) return;
    isLoading.value = true;
    try {
      await _authRepository.resendOtp(
        email: verifyTargetEmail.value,
        purpose: 'verify',
      );
      startVerifyCountdown();
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendRecoveryCode() async {
    if (recoverySecondsLeft.value > 0 || isLoading.value) return;
    isLoading.value = true;
    try {
      await _authRepository.resendOtp(
        email: recoveryEmail.value,
        purpose: 'reset',
      );
      startRecoveryCountdown();
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitRecoveryOtp() async {
    if (!RegExp(r'^\d{6}$').hasMatch(recoveryOtpCode.value)) {
      Get.snackbar(
        'Verification Code',
        'Please enter the 6-digit recovery code.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      resetToken.value = await _authRepository.verifyPasswordResetOtp(
        email: recoveryEmail.value,
        code: recoveryOtpCode.value,
      );
      _isRecoveryPasswordReset = true;
      _recoveryTimer?.cancel();
      Get.toNamed<void>(Routes.resetPassword);
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitResetPassword({
    required String currentPassword,
    required String newPassword,
    required VoidCallback onSuccess,
  }) async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      if (resetToken.value.isNotEmpty) {
        await _authRepository.resetPassword(
          resetToken: resetToken.value,
          password: newPassword,
        );
        resetToken.value = '';
      } else {
        await _authRepository.changePassword(
          currentPassword: currentPassword,
          newPassword: newPassword,
        );
      }
      _cancelCountdowns();
      onSuccess();
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  void goToHomepageFromReset() {
    _cancelCountdowns();
    final wasRecoveryReset = _isRecoveryPasswordReset;
    _isRecoveryPasswordReset = false;
    Get.offAllNamed<void>(wasRecoveryReset ? Routes.login : Routes.mainShell);
  }

  void _showApiError(
    ApiException error, {
    bool login = false,
    bool registration = false,
  }) {
    if (login) loginEmailError.value = '';
    if (registration) {
      registerEmailError.value = '';
      registerNameError.value = '';
      registerPhoneError.value = '';
      registerPhoneCodeError.value = '';
      registerPasswordError.value = '';
    }
    final emailMessage = error.fieldMessage('email');
    final nameMessage =
        error.fieldMessage('fullName') ?? error.fieldMessage('full_name');
    final phoneMessage = error.fieldMessage('phone');
    final phoneCodeMessage =
        error.fieldMessage('phoneCode') ?? error.fieldMessage('phone_code');
    final passwordMessage = error.fieldMessage('password');
    if (login && emailMessage != null) {
      loginEmailError.value = emailMessage;
    }
    if (registration && emailMessage != null) {
      registerEmailError.value = emailMessage;
    }
    if (registration && error.code == 'EMAIL_TAKEN' && emailMessage == null) {
      registerEmailError.value = 'This email is already in use.';
    }
    if (registration && nameMessage != null) {
      registerNameError.value = nameMessage;
    }
    if (registration && phoneMessage != null) {
      registerPhoneError.value = phoneMessage;
    }
    if (registration && phoneCodeMessage != null) {
      registerPhoneCodeError.value = phoneCodeMessage;
    }
    if (registration && passwordMessage != null) {
      registerPasswordError.value = passwordMessage;
    }
    final message = emailMessage ?? error.message;
    Get.snackbar(
      'Request failed',
      message,
      snackPosition: SnackPosition.BOTTOM,
    );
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
