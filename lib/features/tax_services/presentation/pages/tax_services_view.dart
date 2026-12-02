import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../onboarding/presentation/widgets/tax_brand_logo.dart';
import '../controllers/tax_services_controller.dart';

/// Tax Services hub tab.
class TaxServicesView extends GetView<TaxServicesController> {
  const TaxServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 118),
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: TaxBrandLogo.authHeader(),
          ),
          const SizedBox(height: 16),
          Text(
            'Tax Services',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Access official tax services and\nresources.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              height: 1.45,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 22),
          _ServiceDirectoryCard(
            leading: SvgPicture.asset(AppAssets.irsLogo, width: 48, height: 18),
            title: 'IRS Services',
            subtitle: 'Get federal tax information and\nservices.',
            onTap: controller.openIrsContact,
          ),
          const SizedBox(height: 14),
          _ServiceDirectoryCard(
            leading: SvgPicture.asset(AppAssets.irsLogo, width: 48, height: 18),
            title: 'IRS Payments',
            subtitle: 'Pay Your Tax Online',
            onTap: controller.openIrsPaymentPortal,
          ),
          const SizedBox(height: 14),
          _ServiceDirectoryCard(
            leading: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.mapMarkerPin,
                  width: 19,
                  height: 19,
                ),
              ),
            ),
            title: 'State Tax Agencies',
            subtitle: "Find your state's tax agency and\ncontact details.",
            onTap: controller.openStateTaxAgency,
          ),
          const SizedBox(height: 14),
          _ServiceDirectoryCard(
            leading: SizedBox(
              width: 47,
              height: 21.5,
              child: ClipRect(
                child: Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    Positioned(
                      left: -47 * 0.3612,
                      top: -21.5 * 0.375,
                      width: 47 * 1.7291,
                      height: 21.5 * 1.7068,
                      child: Image.asset(
                        AppAssets.idmeBadgeLogo,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            title: 'ID.me Account',
            subtitle: 'Create or access your ID.me account.',
            onTap: controller.openIdmeAccount,
          ),
        ],
      ),
    );
  }
}

class _ServiceDirectoryCard extends StatelessWidget {
  const _ServiceDirectoryCard({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Widget leading;
  final String title;
  final String subtitle;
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Row(
              children: [
                SizedBox(width: 52, child: Center(child: leading)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSlateDark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          height: 1.38,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                SvgPicture.asset(AppAssets.chevronRight, width: 16, height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
