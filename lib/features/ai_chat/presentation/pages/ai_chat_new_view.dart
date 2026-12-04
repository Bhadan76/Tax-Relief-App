import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../onboarding/presentation/widgets/tax_brand_logo.dart';
import '../controllers/ai_chat_controller.dart';
import '../widgets/ai_composer_bar.dart';

/// Empty new AI conversation composer screen.
class AiChatNewView extends GetView<AiChatController> {
  const AiChatNewView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _CircleHeaderButton(
                  iconAsset: AppAssets.chatCloseX,
                  onTap: () => Get.back<void>(),
                ),
                const TaxBrandLogo.authHeader(),
                _CircleHeaderButton(
                  iconAsset: AppAssets.clock,
                  onTap: controller.openHistory,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Obx(
                  () => Text(
                    'Hi, ${controller.profile.value.firstName}! ✨',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'How can I assist you?',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your smart financial assistant is ready',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    color: AppColors.textSubtle,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Obx(
            () => SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: controller.promptSuggestions.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final suggestion = controller.promptSuggestions[index];
                  final prefixAsset = index == 0
                      ? AppAssets.searchGrey
                      : AppAssets.sparkle;
                  return ActionChip(
                    onPressed: () => controller.sendComposerMessage(suggestion),
                    backgroundColor: AppColors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    side: const BorderSide(color: AppColors.borderLight),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                    avatar: SvgPicture.asset(
                      prefixAsset,
                      width: 14,
                      height: 14,
                    ),
                    label: Text(
                      suggestion,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          AiComposerBar(
            onSendText: (text) => controller.sendComposerMessage(text),
            onAttach: controller.pickAttachment,
            attachmentLabel: controller.attachmentName,
            onClearAttachment: controller.clearAttachment,
            onCreditBadgeTap: controller.showOutOfCreditsDialog,
          ),
        ],
      ),
    );
  }
}

class _CircleHeaderButton extends StatelessWidget {
  const _CircleHeaderButton({required this.iconAsset, required this.onTap});

  final String iconAsset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      elevation: 2,
      shadowColor: const Color(0x12000000),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 36,
          height: 36,
          child: Center(
            child: SvgPicture.asset(iconAsset, width: 16, height: 16),
          ),
        ),
      ),
    );
  }
}
