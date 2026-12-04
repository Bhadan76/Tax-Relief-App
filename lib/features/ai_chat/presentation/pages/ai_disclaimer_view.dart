import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../controllers/ai_chat_controller.dart';
import '../../../support/presentation/controllers/support_controller.dart';

/// First-chat AI Disclaimer consent screen.
class AiDisclaimerView extends GetView<AiChatController> {
  const AiDisclaimerView({super.key});

  @override
  Widget build(BuildContext context) {
    final supportController = Get.find<SupportController>();
    if (!supportController.isMockMode) {
      unawaited(supportController.loadLegalContent('ai-disclaimer'));
    }
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
        child: Column(
          children: [
            Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 24),
                Text('AI Tax Assistant', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: AppColors.softTealCircle,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.botTeal,
                  width: 34,
                  height: 34,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Before you start',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 300,
              child: Text(
                'TaxRelief gpt. uses AI to give general tax information.',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  height: 1.4,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0D0F172A),
                    blurRadius: 12,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  _DisclaimerPointRow(
                    iconAsset: AppAssets.helpTeal,
                    title: 'Not professional advice',
                    description:
                        'Answers are general guidance, not legal, financial or tax advice.',
                  ),
                  SizedBox(height: 16),
                  _DisclaimerPointRow(
                    iconAsset: AppAssets.checkTeal,
                    title: 'Double-check important decisions',
                    description:
                        'Confirm with a licensed tax professional or the IRS.',
                  ),
                  SizedBox(height: 16),
                  _DisclaimerPointRow(
                    iconAsset: AppAssets.shieldTeal,
                    title: 'Keep sensitive info private',
                    description:
                        'Never share your SSN, bank or card numbers in chat.',
                  ),
                  SizedBox(height: 16),
                  _DisclaimerPointRow(
                    iconAsset: AppAssets.clockTeal,
                    title: 'Rules change',
                    description:
                        'Tax laws change and your situation may differ.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: controller.toggleDisclaimerAgreement,
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  Obx(
                    () => AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: controller.disclaimerAgreed.value
                            ? AppColors.primaryTeal
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: controller.disclaimerAgreed.value
                              ? AppColors.primaryTeal
                              : AppColors.borderSlate,
                        ),
                      ),
                      child: controller.disclaimerAgreed.value
                          ? Center(
                              child: SvgPicture.asset(
                                AppAssets.checkWhite,
                                width: 12,
                                height: 12,
                              ),
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'I understand and agree to the AI Disclaimer',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF364153),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: Material(
                color: AppColors.buttonDarkAlt,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  onTap: controller.acceptDisclaimerAndStart,
                  borderRadius: BorderRadius.circular(999),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Start Chatting',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      SvgPicture.asset(
                        AppAssets.arrowRightWhite,
                        width: 16,
                        height: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () {
                Get.dialog<void>(
                  AlertDialog(
                    title: const Text('Full AI Disclaimer'),
                    content: supportController.isMockMode
                        ? const Text(
                            'TaxRelief gpt. is designed strictly for educational and organizational assistance. Responses are synthesized from public IRS tax documentation and must not replace guidance from a licensed CPA, tax attorney, or IRS representative.',
                          )
                        : Obx(
                            () => Text(
                              supportController.isLegalContentLoading.value
                                  ? 'Loading the current disclaimer...'
                                  : supportController.legalContentError.value,
                            ),
                          ),
                    actions: [
                      TextButton(
                        onPressed: () => Get.back<void>(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
              child: Text(
                'Read full disclaimer',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryTeal,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primaryTeal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DisclaimerPointRow extends StatelessWidget {
  const _DisclaimerPointRow({
    required this.iconAsset,
    required this.title,
    required this.description,
  });

  final String iconAsset;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.softTealCircle,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: SvgPicture.asset(iconAsset, width: 18, height: 18),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSlateDark,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12.5,
                  height: 1.44,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
