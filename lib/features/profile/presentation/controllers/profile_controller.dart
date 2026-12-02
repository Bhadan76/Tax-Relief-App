import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../../home/data/repositories/home_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// MVC controller managing Profile, Edit Profile, Data & Privacy, and Delete Account state.
class ProfileController extends GetxController {
  ProfileController({required HomeRepository homeRepository})
    : _homeRepository = homeRepository;

  final HomeRepository _homeRepository;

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
    final loaded = _homeRepository.getUserProfile();
    profile.value = loaded;
    phoneCode.value = loaded.phoneCode;
    phoneController.text = loaded.phoneNumber;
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

  void selectPhoneCode(String? code) {
    if (code != null) phoneCode.value = code;
  }

  void selectDeleteReason(String? reason) {
    if (reason != null) deleteReason.value = reason;
  }

  void saveProfileChanges() {
    final nextName = fullNameController.text.trim();
    final nextEmail = emailController.text.trim();
    final nextPhone = phoneController.text.trim();

    final current = profile.value;
    profile.value = UserProfileModel(
      id: current.id,
      fullName: nextName.isNotEmpty ? nextName : current.fullName,
      firstName: nextName.isNotEmpty
          ? nextName.split(' ').first
          : current.firstName,
      email: nextEmail.isNotEmpty ? nextEmail : current.email,
      phoneCode: phoneCode.value,
      phoneNumber: nextPhone.isNotEmpty ? nextPhone : current.phoneNumber,
      avatarAsset: current.avatarAsset,
      isTrialActive: current.isTrialActive,
      trialTimeRemaining: current.trialTimeRemaining,
    );

    Get.back<void>();
    Get.snackbar(
      'Profile Updated',
      'Your account details have been saved.',
      snackPosition: SnackPosition.BOTTOM,
    );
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

  void executeDeleteAccount({required String confirmationText}) {
    if (confirmationText.trim().toUpperCase() != 'DELETE') {
      Get.snackbar(
        'Confirmation Required',
        'Please type DELETE in the confirmation box.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    Get.offNamed<void>(Routes.accountDeleted);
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
            onPressed: () {
              Get.back<void>();
              Get.offAllNamed<void>(Routes.welcome);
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

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
