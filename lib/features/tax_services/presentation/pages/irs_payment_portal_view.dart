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
import '../controllers/tax_services_controller.dart';

/// IRS Payment Portal overview screen.
class IrsPaymentPortalView extends GetView<TaxServicesController> {
  const IrsPaymentPortalView({super.key});

  static const List<String> _popularServices = [
    'Pay Taxes',
    'Payment Plan',
    'Check Payment Status',
    'View Payment Options',
  ];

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
                Text('IRS Payment Portal', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 28),
            SvgPicture.asset(AppAssets.irsLogoLarge, width: 118, height: 41),
            const SizedBox(height: 14),
            Text(
              'Official IRS Payment Portal',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Make a tax payment, set up a payment plan,\nor check your payment status.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF3FAFD),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Popular Services:',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: List.generate(_popularServices.length, (i) {
                        final label = _popularServices[i];
                        return Column(
                          children: [
                            ListTile(
                              onTap: () => Get.snackbar(
                                label,
                                'Opening official IRS "$label" service...',
                                snackPosition: SnackPosition.BOTTOM,
                              ),
                              title: Text(
                                label,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              trailing: SvgPicture.asset(
                                AppAssets.chevronRightTealSm,
                                width: 13,
                                height: 13,
                              ),
                            ),
                            if (i < _popularServices.length - 1)
                              const Divider(
                                height: 1,
                                color: AppColors.borderLight,
                              ),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: Material(
                color: Colors.black,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  onTap: () => Get.snackbar(
                    'IRS Direct Pay',
                    'Launching https://www.irs.gov/payments...',
                    snackPosition: SnackPosition.BOTTOM,
                  ),
                  borderRadius: BorderRadius.circular(999),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Visit IRS Payment Portal',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      SvgPicture.asset(
                        AppAssets.externalLinkWhite,
                        width: 15,
                        height: 15,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6F9),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                "You'll be leaving TaxRelief GPT\nto access the official IRS website.",
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  height: 1.4,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
