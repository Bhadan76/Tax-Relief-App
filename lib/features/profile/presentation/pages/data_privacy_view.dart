import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../controllers/profile_controller.dart';

/// Data & Privacy screen.
class DataPrivacyView extends GetView<ProfileController> {
  const DataPrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 24),
                Text('Data & Privacy', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              'PRIVACY CONTROLS',
              style: GoogleFonts.manrope(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.9,
                color: AppColors.textSubtle,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Obx(
                () => Column(
                  children: [
                    _PrivacyToggleTile(
                      title: 'Save chat history',
                      subtitle:
                          'Keep your AI conversations so you can continue them later.',
                      value: controller.saveChatHistory.value,
                      onChanged: (v) => controller.saveChatHistory.value = v,
                    ),
                    const Divider(height: 1, color: AppColors.borderLight),
                    _PrivacyToggleTile(
                      title: 'Usage analytics',
                      subtitle:
                          'Share anonymous usage data to help us improve the app.',
                      value: controller.usageAnalytics.value,
                      onChanged: (v) => controller.usageAnalytics.value = v,
                    ),
                    const Divider(height: 1, color: AppColors.borderLight),
                    _PrivacyToggleTile(
                      title: 'Marketing emails',
                      subtitle: 'Tips, tax deadlines and product news.',
                      value: controller.marketingEmails.value,
                      onChanged: (v) => controller.marketingEmails.value = v,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'YOUR DATA',
              style: GoogleFonts.manrope(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.9,
                color: AppColors.textSubtle,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Column(
                children: [
                  _PrivacyActionRow(
                    iconAsset: AppAssets.downloadTealBg,
                    label: 'Download my data',
                    onTap: () => Get.snackbar(
                      'Export Queued',
                      'Your archive will be emailed shortly.',
                      snackPosition: SnackPosition.BOTTOM,
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.borderLight),
                  _PrivacyActionRow(
                    iconAsset: AppAssets.chatHistoryRow,
                    label: 'Delete all chats',
                    onTap: () => Get.snackbar(
                      'Chats Cleared',
                      'AI conversation history removed.',
                      snackPosition: SnackPosition.BOTTOM,
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.borderLight),
                  _PrivacyActionRow(
                    iconAsset: AppAssets.iconFile,
                    label: 'Delete all documents',
                    onTap: () => Get.snackbar(
                      'Vault Cleared',
                      'All uploaded documents removed.',
                      snackPosition: SnackPosition.BOTTOM,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: ListTile(
                onTap: controller.openDeleteAccount,
                leading: SvgPicture.asset(
                  AppAssets.trashRedRow,
                  width: 19,
                  height: 19,
                ),
                title: Text(
                  'Delete Account',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.badgeRedFg,
                  ),
                ),
                trailing: SvgPicture.asset(
                  AppAssets.iconRightChevron,
                  width: 14,
                  height: 14,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: controller.openPrivacyPolicy,
                  child: Text(
                    'Privacy Policy',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryTeal,
                    ),
                  ),
                ),
                const SizedBox(width: 22),
                GestureDetector(
                  onTap: controller.openTermsConditions,
                  child: Text(
                    'Terms & Conditions',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryTeal,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PrivacyToggleTile extends StatelessWidget {
  const _PrivacyToggleTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: AppColors.primaryTeal,
            activeThumbColor: AppColors.white,
          ),
        ],
      ),
    );
  }
}

class _PrivacyActionRow extends StatelessWidget {
  const _PrivacyActionRow({
    required this.iconAsset,
    required this.label,
    required this.onTap,
  });

  final String iconAsset;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: SvgPicture.asset(iconAsset, width: 19, height: 19),
      title: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
          color: AppColors.textSlateDark,
        ),
      ),
      trailing: SvgPicture.asset(
        AppAssets.iconRightChevron,
        width: 14,
        height: 14,
      ),
    );
  }
}
