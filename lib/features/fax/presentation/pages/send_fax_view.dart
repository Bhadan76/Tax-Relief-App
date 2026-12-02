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
import '../../../../core/widgets/primary_pill_button.dart';
import '../../../documents/data/models/document_models.dart';
import '../controllers/fax_controller.dart';

/// Send a Fax overview screen.
class SendFaxView extends GetView<FaxController> {
  const SendFaxView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        child: Column(
          children: [
            Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 24),
                Text('Send a Fax', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 18),
            Image.asset(
              AppAssets.faxHeroIllustration,
              height: 152,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 22),
            ...List.generate(controller.steps.length, (index) {
              final step = controller.steps[index];
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == controller.steps.length - 1 ? 0 : 12,
                ),
                child: _FaxStepCard(
                  step: step,
                  onTap: () => controller.openStep(step),
                ),
              );
            }),
            const SizedBox(height: 24),
            PrimaryPillButton(
              label: 'Start Sending Fax',
              backgroundColor: AppColors.buttonDarkAlt,
              onPressed: controller.startSendingFax,
            ),
          ],
        ),
      ),
    );
  }
}

class _FaxStepCard extends StatelessWidget {
  const _FaxStepCard({required this.step, required this.onTap});

  final FaxStepItemModel step;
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: AppColors.softTealCircle,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      step.iconAsset,
                      width: 18,
                      height: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        step.subtitle,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                SvgPicture.asset(
                  AppAssets.chevronRightSlate,
                  width: 14,
                  height: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
