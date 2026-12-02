import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../controllers/auth_controller.dart';
import '../widgets/otp_input_row.dart';

/// Email verification OTP screen.
class VerifyEmailView extends GetView<AuthController> {
  const VerifyEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.authHorizontalPadding,
          18,
          AppDimensions.authHorizontalPadding,
          32,
        ),
        child: Column(
          children: [
            Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 32),
                Text(
                  AppStrings.verifyEmailAppBar,
                  style: AppTextStyles.appBarTitle,
                ),
              ],
            ),
            const SizedBox(height: 38),
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: AppColors.softTealCircle,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(AppAssets.mail, width: 37, height: 37),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.checkYourInbox,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  'We sent a 6-digit code to ${controller.verifyTargetEmail.value}. Enter it below to activate your account.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            OtpInputRow(
              initialValue: controller.verifyOtpCode.value,
              style: OtpBoxStyle.standaloneCards,
              onChanged: (code) => controller.verifyOtpCode.value = code,
            ),
            const SizedBox(height: 18),
            Obx(() {
              final seconds = controller.verifySecondsLeft.value;
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Didn't get it? ",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  GestureDetector(
                    onTap: seconds == 0
                        ? () => controller.startVerifyCountdown()
                        : null,
                    child: Text(
                      seconds > 0
                          ? 'Resend in ${controller.formatCountdown(seconds)}'
                          : 'Resend code',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: seconds > 0
                            ? AppColors.textSlateDark
                            : AppColors.primaryTeal,
                      ),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 26),
            Obx(
              () => PrimaryPillButton(
                label: AppStrings.verifyEmailAction,
                height: AppDimensions.buttonCompactHeight,
                backgroundColor: AppColors.buttonDarkAlt,
                isLoading: controller.isLoading.value,
                onPressed: controller.submitVerifyEmail,
              ),
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () => Get.back<void>(),
              child: Text(
                AppStrings.wrongEmailChangeIt,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryTeal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
