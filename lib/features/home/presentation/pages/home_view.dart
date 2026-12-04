import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../controllers/home_controller.dart';
import '../widgets/free_trial_card.dart';
import '../widgets/recent_activity_tile.dart';
import '../widgets/tax_prompt_box.dart';
import '../widgets/tax_resource_card.dart';

/// Homepage dashboard.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.homeHorizontalPadding,
            16,
            AppDimensions.homeHorizontalPadding,
            120,
          ),
          children: [
            _buildHeaderRow(),
            const SizedBox(height: 24),
            FreeTrialCard(
              timeLeft: controller.profile.value.trialTimeRemaining,
              onUpgradeTap: controller.openUpgradePlan,
            ),
            const SizedBox(height: 22),
            TaxPromptBox(
              suggestions: controller.promptSuggestions,
              onSubmit: controller.submitPrompt,
              onMoreTap: () => controller.submitPrompt(null),
            ),
            const SizedBox(height: 36),
            _SectionHeader(
              title: AppStrings.recentActivities,
              onSeeAllTap: controller.openChatHistory,
            ),
            const SizedBox(height: 12),
            ...List.generate(controller.recentActivities.length, (index) {
              final item = controller.recentActivities[index];
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == controller.recentActivities.length - 1
                      ? 0
                      : 10,
                ),
                child: RecentActivityTile(
                  activity: item,
                  onTap: () => controller.submitPrompt(item.title),
                ),
              );
            }),
            const SizedBox(height: 22),
            _SectionHeader(
              title: AppStrings.taxResources,
              onSeeAllTap: controller.openArticlesHub,
            ),
            const SizedBox(height: 14),
            _buildResourceCategoryChips(),
            const SizedBox(height: 13),
            Obx(() {
              final articles = controller.filteredArticles;
              if (articles.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'No articles in ${controller.selectedCategory.value} yet.',
                    style: AppTextStyles.bodyMuted,
                  ),
                );
              }
              return Column(
                children: List.generate(articles.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == articles.length - 1 ? 0 : 10,
                    ),
                    child: TaxResourceCard(
                      article: articles[index],
                      onTap: () =>
                          controller.openArticlesHub(articles[index].id),
                    ),
                  );
                }),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.badgeSlateBg),
          ),
          child: ClipOval(
            child: Image.asset(
              controller.profile.value.avatarAsset,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.welcomeBackGreeting,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.325,
                  color: AppColors.textMuted,
                ),
              ),
              Text(
                'Hey, ${controller.profile.value.firstName}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.55,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.6)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            child: InkWell(
              onTap: controller.openNotifications,
              borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(AppAssets.bell, width: 16, height: 16),
                    const SizedBox(width: 6),
                    Obx(
                      () => Text(
                        '${controller.unreadNotifications}',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResourceCategoryChips() {
    return Obx(
      () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: controller.resourceCategories.map((category) {
            final isSelected = controller.selectedCategory.value == category;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => controller.selectCategory(category),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.chipActiveDark
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusPill,
                    ),
                    border: isSelected
                        ? null
                        : Border.all(
                            color: AppColors.borderChip.withValues(alpha: 0.9),
                          ),
                  ),
                  child: Text(
                    category,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12.5,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      letterSpacing: isSelected ? -0.31 : 0,
                      color: isSelected
                          ? AppColors.white
                          : const Color(0xFF525252),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.onSeeAllTap});

  final String title;
  final VoidCallback onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.sectionTitle,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onSeeAllTap,
            child: Text(
              AppStrings.seeAll,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
