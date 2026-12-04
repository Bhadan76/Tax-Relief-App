import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../controllers/auth_controller.dart';
import '../widgets/otp_input_row.dart';

/// Account recovery 6-digit grouped OTP screen.
class ForgotPasswordOtpView extends GetView<AuthController> {
  const ForgotPasswordOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.auth,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 20, 32, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBackButton(),
            const SizedBox(height: 28),
            Text(AppStrings.accountRecoveryKicker, style: AppTextStyles.kicker),
            const SizedBox(height: 4),
            Text(
              AppStrings.resetYourPassword,
              style: AppTextStyles.recoveryHeadline,
            ),
            const SizedBox(height: 4),
            Text(
              AppStrings.otpSentSubtitle,
              style: AppTextStyles.bodyMuted.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 38),
            OtpInputRow(
              initialValue: controller.recoveryOtpCode.value,
              style: OtpBoxStyle.groupedWithDash,
              onChanged: (code) => controller.recoveryOtpCode.value = code,
            ),
            const SizedBox(height: 36),
            Center(
              child: Obx(() {
                final seconds = controller.recoverySecondsLeft.value;
                return GestureDetector(
                  onTap: seconds == 0 ? controller.resendRecoveryCode : null,
                  child: Text(
                    seconds > 0
                        ? 'Send code again ${controller.formatCountdown(seconds)}'
                        : 'Send code again',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.12,
                      color: seconds > 0
                          ? const Color(0xFF191A1F)
                          : AppColors.primaryTeal,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 28),
            Obx(
              () => PrimaryPillButton(
                label: AppStrings.sendCode,
                height: AppDimensions.buttonHeight,
                isLoading: controller.isLoading.value,
                onPressed: controller.submitRecoveryOtp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
