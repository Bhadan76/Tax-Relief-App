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

/// Fax Sent confirmation screen.
class FaxSentView extends GetView<FaxController> {
  const FaxSentView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        child: Obx(() {
          final item = controller.activeHistoryItem;
          return Column(
            children: [
              Row(
                children: [
                  const AppBackButton(),
                  const SizedBox(width: 24),
                  Text('Fax Sent', style: AppTextStyles.appBarTitle),
                ],
              ),
              const SizedBox(height: 22),
              Image.asset(
                AppAssets.faxSentCheckBadge,
                height: 112,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Text(
                'Fax Sent Successfully!',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Your fax has been sent to\n${item.faxNumber}',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  height: 1.45,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: AppDimensions.cardShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FaxMetadataRow(
                      stackedLabel: true,
                      label: 'RECIPIENT',
                      value: item.recipientShort,
                    ),
                    const Divider(height: 22, color: AppColors.borderLight),
                    FaxMetadataRow(
                      stackedLabel: true,
                      label: 'FAX NUMBER',
                      value: item.faxNumber,
                    ),
                    const Divider(height: 22, color: AppColors.borderLight),
                    FaxMetadataRow(
                      stackedLabel: true,
                      label: 'DOCUMENT',
                      value: item.documentTitle,
                    ),
                    const Divider(height: 22, color: AppColors.borderLight),
                    FaxMetadataRow(
                      stackedLabel: true,
                      label: 'SENT ON',
                      value: item.timestamp,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: controller.openFaxHistory,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    side: const BorderSide(color: AppColors.textPrimary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  child: Text(
                    'View History',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: Material(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: controller.startSendingFax,
                    borderRadius: BorderRadius.circular(999),
                    child: Center(
                      child: Text(
                        'Send Another Fax',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
