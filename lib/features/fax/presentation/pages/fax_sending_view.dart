import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../controllers/fax_controller.dart';
import '../widgets/fax_summary_row.dart';

/// Live Sending Fax progress screen.
class FaxSendingView extends GetView<FaxController> {
  const FaxSendingView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        child: Obx(() {
          final progress = controller.sendingProgress.value;
          final active = controller.activeHistoryItem;
          return Column(
            children: [
              Row(
                children: [
                  const AppBackButton(),
                  const SizedBox(width: 24),
                  Text('Sending Fax', style: AppTextStyles.appBarTitle),
                ],
              ),
              const SizedBox(height: 22),
              Image.asset(
                AppAssets.sendingFaxPrinter,
                height: 152,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Text(
                'Sending Your Fax...',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Please wait while we securely send your\ndocument.',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  height: 1.45,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: AppColors.softTealCircle,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primaryTeal,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Sending... ${(progress * 100).round()}%',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: AppDimensions.cardShadow,
                ),
                child: Column(
                  children: [
                    FaxMetadataRow(
                      iconAsset: AppAssets.docIconTealSm,
                      label: 'Document',
                      value: active.documentTitle,
                    ),
                    const Divider(height: 1, color: AppColors.borderLight),
                    FaxMetadataRow(
                      iconAsset: AppAssets.userIconTealSm,
                      label: 'Recipient',
                      value: active.recipientShort,
                    ),
                    const Divider(height: 1, color: AppColors.borderLight),
                    FaxMetadataRow(
                      iconAsset: AppAssets.printerIconTealSm,
                      label: 'Fax Number',
                      value: active.faxNumber,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: controller.triggerFailedSimulation,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        side: const BorderSide(color: AppColors.borderSlate),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text('Simulate Busy Line'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: controller.completeSendingSuccess,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonDarkAlt,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text('Complete'),
                    ),
                  ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }
}
