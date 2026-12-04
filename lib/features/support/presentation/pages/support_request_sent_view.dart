import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../app/routes/app_routes.dart';
import '../controllers/support_controller.dart';

/// Support Request Sent confirmation screen.
class SupportRequestSentView extends GetView<SupportController> {
  const SupportRequestSentView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Obx(
          () => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: const BoxDecoration(
                  color: AppColors.softTealCircle,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppAssets.sendTealBig,
                    width: 40,
                    height: 40,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Message sent',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                controller.ticketNumber.value.isEmpty
                    ? "We'll reply to ${controller.emailController.text.trim()} within 24 hours."
                    : "Ticket ${controller.ticketNumber.value}. We'll reply to ${controller.emailController.text.trim()} within 24 hours.",
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  height: 1.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 36),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: Material(
                  color: AppColors.buttonDarkAlt,
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: () => Get.until(
                      (route) =>
                          route.settings.name == Routes.mainShell ||
                          route.isFirst,
                    ),
                    borderRadius: BorderRadius.circular(999),
                    child: Center(
                      child: Text(
                        'Back to Profile',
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
          ),
        ),
      ),
    );
  }
}
