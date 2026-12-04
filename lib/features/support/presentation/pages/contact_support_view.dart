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
import '../controllers/support_controller.dart';

/// Contact Support ticket submission form.
class ContactSupportView extends GetView<SupportController> {
  const ContactSupportView({super.key});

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
                Text('Contact Support', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'How can we help?',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "Send us a message and we'll reply by email within 24 hours.",
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 18),
            Text('Topic', style: AppTextStyles.fieldLabel),
            const SizedBox(height: 6),
            Obx(
              () => Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: AppDimensions.cardShadow,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value:
                        SupportController.supportTopics.contains(
                          controller.selectedTopic.value,
                        )
                        ? controller.selectedTopic.value
                        : null,
                    icon: SvgPicture.asset(
                      AppAssets.faqChevronDown,
                      width: 14,
                      height: 14,
                    ),
                    style: AppTextStyles.fieldInput,
                    items: SupportController.supportTopics
                        .map(
                          (topic) => DropdownMenuItem<String>(
                            value: topic,
                            child: Text(topic),
                          ),
                        )
                        .toList(),
                    onChanged: controller.selectTopic,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text('Email', style: AppTextStyles.fieldLabel),
            const SizedBox(height: 6),
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(999),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Row(
                children: [
                  SvgPicture.asset(AppAssets.mailGrey, width: 17, height: 17),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: AppTextStyles.fieldInput,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text('Message', style: AppTextStyles.fieldLabel),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.primaryTeal, width: 1.4),
              ),
              child: TextField(
                controller: controller.messageController,
                onChanged: controller.updateMessageCount,
                maxLines: 4,
                maxLength: 1000,
                style: AppTextStyles.fieldInput,
                decoration: const InputDecoration(
                  isDense: true,
                  counterText: '',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Align(
              alignment: Alignment.centerRight,
              child: Obx(
                () => Text(
                  '${controller.messageLength.value}/1000',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11.5,
                    color: AppColors.textSubtle,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Obx(
              () => InkWell(
                onTap: controller.toggleAttachment,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primaryTeal.withValues(alpha: 0.45),
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.uploadCloudTeal,
                        width: 18,
                        height: 18,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          controller.hasAttachment.value
                              ? controller.screenshotName.value.isEmpty
                                    ? 'screenshot_fax_error.png attached'
                                    : '${controller.screenshotName.value} attached'
                              : 'Attach a screenshot (optional)',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: controller.hasAttachment.value
                                ? AppColors.primaryTeal
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
                  onTap: controller.submitSupportRequest,
                  borderRadius: BorderRadius.circular(999),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppAssets.sendWhite,
                        width: 16,
                        height: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Send Message',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(16),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.mailTeal,
                        width: 16,
                        height: 16,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'support@taxreliefgpt.com',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.clockSky,
                        width: 16,
                        height: 16,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Mon–Fri, 9 AM – 6 PM ET',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
