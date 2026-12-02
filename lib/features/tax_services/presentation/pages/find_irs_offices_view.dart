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

/// State/IRS office dropdown finder screen.
class FindIrsOfficesView extends GetView<TaxServicesController> {
  const FindIrsOfficesView({super.key});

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
                Text('State Tax Agencies', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              'State Tax Agencies',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "Find your state's tax agency and\ncontact details.",
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppAssets.searchGreySm,
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: controller.stateSearchController,
                      onChanged: controller.updateStateSearch,
                      style: AppTextStyles.fieldInput,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: 'Search for your state...',
                        hintStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 13.5,
                          color: AppColors.textSubtle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Obx(() {
              final selected = controller.selectedAgency;
              return Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: AppDimensions.cardShadow,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: selected.code,
                    icon: SvgPicture.asset(
                      AppAssets.chevronDownDark,
                      width: 14,
                      height: 14,
                    ),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                    items: controller.allStates
                        .map(
                          (s) => DropdownMenuItem<String>(
                            value: s.code,
                            child: Text(s.name),
                          ),
                        )
                        .toList(),
                    onChanged: (code) {
                      if (code != null) {
                        controller.selectedStateCode.value = code;
                      }
                    },
                  ),
                ),
              );
            }),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: Material(
                color: Colors.black,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  onTap: controller.openNearbyIrsOffices,
                  borderRadius: BorderRadius.circular(999),
                  child: Center(
                    child: Text(
                      'Find Offices',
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
    );
  }
}
