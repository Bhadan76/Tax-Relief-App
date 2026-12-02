import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/tax_brand_logo.dart';

/// Welcome onboarding screen.
class WelcomeView extends GetView<OnboardingController> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.welcome,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final isCompactHeight = constraints.maxHeight < 820;
          final headlineSize = width < 380 ? 33.0 : 38.0;

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              28,
              isCompactHeight ? 16 : 22,
              28,
              isCompactHeight ? 20 : 28,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - (isCompactHeight ? 36 : 50),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      const TaxBrandLogo.welcome(),
                      SizedBox(height: isCompactHeight ? 22 : 52),
                      _OverlappingPhotoStack(availableWidth: width - 56),
                    ],
                  ),
                  SizedBox(height: isCompactHeight ? 18 : 36),
                  Column(
                    children: [
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${AppStrings.welcomeHeadlineLine1}\n',
                              style: AppTextStyles.editorialDisplay.copyWith(
                                fontSize: headlineSize,
                              ),
                            ),
                            TextSpan(
                              text: AppStrings.welcomeHeadlineLine2,
                              style: AppTextStyles.editorialDisplayItalic
                                  .copyWith(fontSize: headlineSize),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppStrings.welcomeSubtitle,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w400,
                          height: 1.68,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 30),
                      PrimaryPillButton(
                        label: AppStrings.getStarted,
                        onPressed: controller.goToRegister,
                      ),
                      const SizedBox(height: 14),
                      TextButton(
                        onPressed: controller.goToLogin,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.textSubtle,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                        ),
                        child: Text(
                          AppStrings.alreadyHaveAccountLink,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                            color: AppColors.textSubtle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _OverlappingPhotoStack extends StatelessWidget {
  const _OverlappingPhotoStack({required this.availableWidth});

  final double availableWidth;

  @override
  Widget build(BuildContext context) {
    final scale = (availableWidth / 380).clamp(0.82, 1.0);
    final sideWidth = 146 * scale;
    final sideHeight = 195 * scale;
    final centerWidth = 178 * scale;
    final centerHeight = 211 * scale;

    return SizedBox(
      height: 228 * scale,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: (availableWidth / 2) - (sideWidth * 1.18),
            top: 4 * scale,
            child: Transform.rotate(
              angle: -9 * math.pi / 180,
              child: _PhotoCard(
                imagePath: AppAssets.onboardingLeftSkyline,
                width: sideWidth,
                height: sideHeight,
                shadows: const [
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 6,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: (availableWidth / 2) - (sideWidth * 1.18),
            top: 4 * scale,
            child: Transform.rotate(
              angle: 9 * math.pi / 180,
              child: _PhotoCard(
                imagePath: AppAssets.onboardingRightFriends,
                width: sideWidth,
                height: sideHeight,
                shadows: const [
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 6,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
            ),
          ),
          _PhotoCard(
            imagePath: AppAssets.onboardingCenterSelfie,
            width: centerWidth,
            height: centerHeight,
            borderWidth: 3.0,
            shadows: const [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 15,
                offset: Offset(0, 10),
                spreadRadius: -3,
              ),
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 6,
                offset: Offset(0, 4),
                spreadRadius: -4,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PhotoCard extends StatelessWidget {
  const _PhotoCard({
    required this.imagePath,
    required this.width,
    required this.height,
    required this.shadows,
    this.borderWidth = 0,
  });

  final String imagePath;
  final double width;
  final double height;
  final List<BoxShadow> shadows;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.2),
        border: borderWidth > 0
            ? Border.all(color: AppColors.white, width: borderWidth)
            : null,
        boxShadow: shadows,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.2 - borderWidth),
        child: Image.asset(imagePath, fit: BoxFit.cover),
      ),
    );
  }
}
