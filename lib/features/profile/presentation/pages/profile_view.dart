import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../controllers/profile_controller.dart';

/// Profile & Account menu tab.
class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 118),
        children: [
          Text(
            'Profile',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            final user = controller.profile.value;
            final initial = user.fullName.isNotEmpty
                ? user.fullName[0].toUpperCase()
                : 'K';
            return Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: ListTile(
                onTap: controller.openEditProfile,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                leading: CircleAvatar(
                  radius: 23,
                  backgroundColor: const Color(0xFFF59E0B),
                  child: Text(
                    initial,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
                title: Text(
                  user.fullName,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                subtitle: Text(
                  user.email,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: AppColors.textSubtle,
                  ),
                ),
                trailing: SvgPicture.asset(
                  AppAssets.iconRightChevron,
                  width: 14,
                  height: 14,
                ),
              ),
            );
          }),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF14151A),
              borderRadius: BorderRadius.circular(18),
              boxShadow: AppDimensions.cardShadow,
            ),
            child: Row(
              children: [
                const Text('👑', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Premium Monthly · Active',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Renews Dec 16, 2026',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                ),
                Material(
                  color: const Color(0xFF2D2F38),
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: controller.openSubscriptionDetails,
                    borderRadius: BorderRadius.circular(999),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      child: Text(
                        'Manage',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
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
            child: Column(
              children: [
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconLock,
                  label: 'Change Password',
                  onTap: controller.openChangePassword,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconFile,
                  label: 'Saved Articles',
                  onTap: controller.openSavedArticles,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconPrinter,
                  label: 'Fax History',
                  onTap: controller.openFaxHistory,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconCrownOutline,
                  label: 'Subscription',
                  onTap: controller.openSubscriptionDetails,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconHelp,
                  label: 'Help & FAQs',
                  onTap: controller.openHelpFaqs,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconSupport,
                  label: 'Contact Support',
                  onTap: controller.openContactSupport,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconBot,
                  label: 'AI Disclaimer',
                  onTap: controller.openAiDisclaimer,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconShield,
                  label: 'Data & Privacy',
                  onTap: controller.openDataPrivacy,
                ),
                const _MenuDivider(),
                _ProfileMenuRow(
                  iconAsset: AppAssets.iconFile,
                  label: 'Terms & Conditions',
                  onTap: controller.openTermsConditions,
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
              onTap: controller.confirmLogOut,
              leading: SvgPicture.asset(
                AppAssets.iconLogout,
                width: 19,
                height: 19,
              ),
              title: Text(
                'Log Out',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.badgeRedFg,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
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

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      indent: 48,
      endIndent: 16,
      color: AppColors.borderLight,
    );
  }
}
