import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../controllers/tax_services_controller.dart';

/// ID.me Account identity verification portal screen.
class IdmeAccountView extends GetView<TaxServicesController> {
  const IdmeAccountView({super.key});

  @override
  Widget build(BuildContext context) {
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
                Text('ID.me Account', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 36),
            SizedBox(
              width: 120,
              height: 54,
              child: ClipRect(
                child: Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    Positioned(
                      left: -120 * 0.3612,
                      top: -54 * 0.375,
                      width: 120 * 1.7291,
                      height: 54 * 1.7068,
                      child: Image.asset(
                        AppAssets.idmeBadgeLogo,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'ID.me Account',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Securely access your identity verification account.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'ID.me helps you verify your identity and access trusted government services, including tax benefits.',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12.5,
                  height: 1.45,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: Material(
                color: Colors.black,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  onTap: () => Get.snackbar(
                    'ID.me Registration',
                    'Opening ID.me account creation flow...',
                    snackPosition: SnackPosition.BOTTOM,
                  ),
                  borderRadius: BorderRadius.circular(999),
                  child: Center(
                    child: Text(
                      'Create an ID.me Account',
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
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () => Get.snackbar(
                  'ID.me Sign In',
                  'Redirecting to official ID.me portal...',
                  snackPosition: SnackPosition.BOTTOM,
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  side: const BorderSide(color: AppColors.textPrimary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sign In to ID.me',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    SvgPicture.asset(
                      AppAssets.externalLinkDark,
                      width: 14,
                      height: 14,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            ListTile(
              onTap: () => Get.dialog<void>(
                AlertDialog(
                  title: const Text('About ID.me Verification'),
                  content: const Text(
                    'The IRS partners with ID.me as a trusted federated identity provider so taxpayers can view tax records, transcripts, and payment agreements securely.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back<void>(),
                      child: const Text('Got it'),
                    ),
                  ],
                ),
              ),
              contentPadding: EdgeInsets.zero,
              title: Text(
                'Learn More',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              trailing: SvgPicture.asset(
                AppAssets.chevronRightGrey,
                width: 14,
                height: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
