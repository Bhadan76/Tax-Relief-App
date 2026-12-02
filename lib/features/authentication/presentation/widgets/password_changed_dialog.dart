import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/primary_pill_button.dart';

/// Success confirmation modal.
class PasswordChangedDialog extends StatelessWidget {
  const PasswordChangedDialog({super.key, required this.onGoHome});

  final VoidCallback onGoHome;

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onGoHome,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: const Color(0x70000000),
      builder: (_) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
        child: PasswordChangedDialog(onGoHome: onGoHome),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 21),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppDimensions.radiusModal),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppAssets.successCheckBadge,
              width: 118,
              height: 132,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 24),
            Text(
              AppStrings.passwordChangedTitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.48,
                color: const Color(0xFF151515),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 240,
              child: Text(
                AppStrings.passwordChangedSubtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.35,
                  color: const Color(0xFFA4A3A3),
                ),
              ),
            ),
            const SizedBox(height: 24),
            PrimaryPillButton(
              label: AppStrings.goToHomepage,
              showArrow: false,
              backgroundColor: AppColors.buttonModalDark,
              onPressed: onGoHome,
            ),
          ],
        ),
      ),
    );
  }
}
