import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../authentication/data/repositories/auth_repository.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../../home/data/repositories/home_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/network/api_exception.dart';
import '../../data/repositories/profile_repository.dart';

/// MVC controller managing Profile, Edit Profile, Data & Privacy, and Delete Account state.
class ProfileController extends GetxController {
  ProfileController({
    required HomeRepository homeRepository,
    required ProfileRepository profileRepository,
  }) : _homeRepository = homeRepository,
       _profileRepository = profileRepository;

  final HomeRepository _homeRepository;
  final ProfileRepository _profileRepository;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final Rx<UserProfileModel> profile = const UserProfileModel(
    id: 'usr_01',
    fullName: 'Keira',
    firstName: 'Shahzaib',
    email: 'keira@example.com',
    phoneCode: '+27',
    phoneNumber: '82 555 1234',
    avatarAsset: '',
    isTrialActive: true,
    trialTimeRemaining: '23h 45m left',
  ).obs;

  final RxString phoneCode = '+27'.obs;
  final RxnString selectedAvatarPath = RxnString();
  final RxBool saveChatHistory = true.obs;
  final RxBool usageAnalytics = false.obs;
  final RxBool marketingEmails = true.obs;
  final RxString deleteReason = 'Select a reason'.obs;

  static const List<String> availablePhoneCodes = ['+27', '+1', '+44', '+880'];

  static const List<String> leaveReasons = [
    'Select a reason',
    'No longer need tax filing help',
    'Using another service',
    'Privacy concerns',
    'Too expensive',
  ];

  @override
  void onInit() {
    super.onInit();
    _applyProfile(_homeRepository.getUserProfile());
    unawaited(_loadProfile());
  }

  void _confirmDestructiveAction({
    required String title,
    required String message,
    required Future<void> Function() onConfirm,
  }) {
    Get.dialog<void>(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back<void>(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back<void>();
              unawaited(onConfirm());
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _loadProfile() async {
    try {
      _applyProfile(await _profileRepository.getMe());
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void _applyProfile(UserProfileModel value) {
    profile.value = value;
    phoneCode.value = value.phoneCode;
    phoneController.text = value.phoneNumber;
    fullNameController.text = value.fullName;
    emailController.text = value.email;
  }

  void openEditProfile() => Get.toNamed<void>(Routes.editProfile);

  void openSubscriptionDetails() =>
      Get.toNamed<void>(Routes.subscriptionDetails);

  void openChangePassword() => Get.toNamed<void>(Routes.resetPassword);

  void openSavedArticles() =>
      Get.toNamed<void>(Routes.articles, arguments: const {'savedOnly': true});

  void openFaxHistory() => Get.toNamed<void>(Routes.faxHistory);

  void openHelpFaqs() => Get.toNamed<void>(Routes.helpFaqs);

  void openAiDisclaimer() => Get.toNamed<void>(Routes.aiDisclaimer);

  void openDataPrivacy() => Get.toNamed<void>(Routes.dataPrivacy);

  void openDeleteAccount() => Get.toNamed<void>(Routes.deleteAccount);

  void confirmDeleteAllChats() {
    _confirmDestructiveAction(
      title: 'Delete all chats?',
      message: 'This will permanently remove your chat history.',
      onConfirm: deleteAllChats,
    );
  }

  void confirmDeleteAllDocuments() {
    _confirmDestructiveAction(
      title: 'Delete all documents?',
      message: 'This will permanently remove your uploaded documents.',
      onConfirm: deleteAllDocuments,
    );
  }

  void selectPhoneCode(String? code) {
    if (code != null) phoneCode.value = code;
  }

  Future<void> pickAvatar() async {
    try {
      final result = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['jpg', 'jpeg', 'png'],
      );
      final path = result?.path;
      final size = await result?.length();
      if (size != null && size > 5 * 1024 * 1024) {
        Get.snackbar(
          'Profile Photo',
          'Choose an image that is 5 MB or smaller.',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else if (path != null) {
        selectedAvatarPath.value = path;
      } else if (result != null) {
        Get.snackbar(
          'Profile Photo',
          'Unable to access the selected image on this device.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } on PlatformException catch (error) {
      Get.snackbar(
        'Profile Photo',
        error.message ?? 'Unable to select a profile photo.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void selectDeleteReason(String? reason) {
    if (reason != null) deleteReason.value = reason;
  }

  Future<void> saveProfileChanges() async {
    final nextName = fullNameController.text.trim();
    final nextPhone = phoneController.text.trim();
    if (nextName.isEmpty || nextPhone.isEmpty) {
      Get.snackbar(
        'Profile',
        'Full name and phone number are required.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    try {
      _applyProfile(
        await _profileRepository.updateProfile(
          fullName: nextName,
          phoneCode: phoneCode.value,
          phone: nextPhone,
          avatarPath: selectedAvatarPath.value,
        ),
      );
      Get.back<void>();
      Get.snackbar(
        'Profile Updated',
        'Your account details have been saved.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> updateSaveChatHistory(bool value) async {
    final previous = saveChatHistory.value;
    saveChatHistory.value = value;
    try {
      await _profileRepository.updatePrivacy(
        saveChatHistory: value,
        usageAnalytics: usageAnalytics.value,
        marketingEmails: marketingEmails.value,
      );
    } on ApiException catch (error) {
      saveChatHistory.value = previous;
      _showApiError(error);
    }
  }

  Future<void> updateUsageAnalytics(bool value) async {
    final previous = usageAnalytics.value;
    usageAnalytics.value = value;
    try {
      await _profileRepository.updatePrivacy(
        saveChatHistory: saveChatHistory.value,
        usageAnalytics: value,
        marketingEmails: marketingEmails.value,
      );
    } on ApiException catch (error) {
      usageAnalytics.value = previous;
      _showApiError(error);
    }
  }

  Future<void> updateMarketingEmails(bool value) async {
    final previous = marketingEmails.value;
    marketingEmails.value = value;
    try {
      await _profileRepository.updatePrivacy(
        saveChatHistory: saveChatHistory.value,
        usageAnalytics: usageAnalytics.value,
        marketingEmails: value,
      );
    } on ApiException catch (error) {
      marketingEmails.value = previous;
      _showApiError(error);
    }
  }

  Future<void> exportMyData() async {
    try {
      await _profileRepository.requestDataExport();
      Get.snackbar(
        'Export Requested',
        'Your data export request has been submitted.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> deleteAllChats() async {
    try {
      await _profileRepository.deleteAllChats();
      Get.snackbar(
        'Chats Deleted',
        'Your chat history has been removed.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> deleteAllDocuments() async {
    try {
      await _profileRepository.deleteAllDocuments();
      Get.snackbar(
        'Documents Deleted',
        'Your uploaded documents have been removed.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void openContactSupport() {
    Get.toNamed<void>(Routes.contactSupport);
  }

  void openTermsConditions() {
    Get.toNamed<void>(Routes.termsConditions);
  }

  void openPrivacyPolicy() {
    Get.toNamed<void>(Routes.privacyPolicy);
  }

  Future<void> executeDeleteAccount({required String confirmationText}) async {
    if (confirmationText.trim().toUpperCase() != 'DELETE') {
      Get.snackbar(
        'Confirmation Required',
        'Please type DELETE in the confirmation box.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    try {
      await _profileRepository.deleteAccount(
        reason: deleteReason.value == 'Select a reason'
            ? ''
            : deleteReason.value,
      );
      Get.offNamed<void>(Routes.accountDeleted);
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void confirmLogOut() {
    Get.dialog<void>(
      AlertDialog(
        title: const Text('Log Out'),
        content: const Text(
          'Are you sure you want to log out of your TaxRelief account?',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back<void>(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Get.back<void>();
              try {
                await Get.find<AuthRepository>().logout();
              } on ApiException catch (error) {
                _showApiError(error);
              } finally {
                Get.offAllNamed<void>(Routes.welcome);
              }
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFEF4444),
            ),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  void _showApiError(ApiException error) {
    Get.snackbar(
      'Request failed',
      error.fieldMessage('fullName') ??
          error.fieldMessage('phone') ??
          error.message,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
