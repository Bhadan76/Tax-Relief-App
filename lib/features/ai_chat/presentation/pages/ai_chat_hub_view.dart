import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/tax_bottom_nav_bar.dart';
import '../../data/models/chat_models.dart';
import '../../../home/data/models/tax_activity_model.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../home/presentation/widgets/recent_activity_tile.dart';
import '../../../main_shell/presentation/controllers/main_shell_controller.dart';
import '../../../onboarding/presentation/widgets/tax_brand_logo.dart';
import '../controllers/ai_chat_controller.dart';

/// AI Tax Assistant Hub.
class AiChatHubView extends GetView<AiChatController> {
  const AiChatHubView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      bottomOverlay: TaxBottomNavBar(
        currentIndex: -1,
        isChatActive: true,
        onTabSelected: (index) {
          if (Get.isRegistered<MainShellController>()) {
            Get.find<MainShellController>().selectTab(index);
            Get.back<void>();
          } else {
            Get.offAllNamed<void>(Routes.mainShell);
          }
        },
        onChatFabTap: () {},
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 120),
        children: [
          _buildTopHeader(),
          const SizedBox(height: 18),
          Text(
            'Tell Us Your Tax Problem?',
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.6,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Describe your tax concerns, and our AI assistant will help you find the right guidance.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 22),
          _NewChatButton(onTap: controller.startNewChatFlow),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Recent activities',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: controller.openHistory,
                child: Text(
                  'See All',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...List.generate(controller.recentHubSessions.length, (index) {
            final session = controller.recentHubSessions[index];
            return Padding(
              padding: EdgeInsets.only(
                bottom: index == controller.recentHubSessions.length - 1
                    ? 0
                    : 10,
              ),
              child: RecentActivityTile(
                activity: TaxActivityModel(
                  id: session.id,
                  title: session.title,
                  preview: session.preview,
                  relativeTime: session.relativeTime,
                ),
                onTap: () => controller.openExistingSession(session),
              ),
            );
          }),
          const SizedBox(height: 18),
          GridView.builder(
            itemCount: controller.featureCards.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 146,
            ),
            itemBuilder: (context, index) {
              final card = controller.featureCards[index];
              return _FeatureShortcutCard(
                card: card,
                onTap: () =>
                    controller.openConversationWithPreset(card.presetPrompt),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTopHeader() {
    return SizedBox(
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Center(child: TaxBrandLogo.authHeader()),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: controller.openUpgradeSubscription,
              child: Obx(
                () => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: AppDimensions.cardShadow,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppAssets.coinStar,
                        width: 16,
                        height: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${controller.creditsRemaining.value}',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewChatButton extends StatelessWidget {
  const _NewChatButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.buttonDarkAlt,
        borderRadius: BorderRadius.circular(999),
        boxShadow: AppDimensions.primaryButtonShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppAssets.newChatEdit, width: 17, height: 17),
              const SizedBox(width: 8),
              Text(
                'New Chat',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(width: 8),
              SvgPicture.asset(
                AppAssets.arrowRightWhite,
                width: 14,
                height: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureShortcutCard extends StatelessWidget {
  const _FeatureShortcutCard({required this.card, required this.onTap});

  final ChatFeatureCardModel card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: AppDimensions.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6F1F8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      card.iconAsset,
                      width: 17,
                      height: 17,
                    ),
                  ),
                ),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        card.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13.5,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSlateDark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        card.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          height: 1.35,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
