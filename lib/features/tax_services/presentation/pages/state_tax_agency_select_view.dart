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
import '../../data/models/tax_service_models.dart';
import '../controllers/tax_services_controller.dart';

/// State Tax Agency directory & selection screen.
class StateTaxAgencySelectView extends GetView<TaxServicesController> {
  const StateTaxAgencySelectView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
            child: Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 24),
                Text('State Tax Agency', style: AppTextStyles.appBarTitle),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
              children: [
                Text(
                  'Find your state agency',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Choose your state to see its tax agency, phone number and website.',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    height: 1.45,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 46,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: AppColors.primaryTeal,
                      width: 1.4,
                    ),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.searchSlate,
                        width: 17,
                        height: 17,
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
                            hintText: 'Search by state or code (e.g. Ca)',
                            hintStyle: AppTextStyles.fieldHint,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Obx(() {
                  if (controller.apiError.isNotEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Text(
                        controller.apiError.value,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMuted,
                      ),
                    );
                  }
                  final quickMatches = controller.quickMatchStates;
                  final others = controller.otherStates;
                  final selected = controller.selectedStateCode.value;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (quickMatches.isNotEmpty)
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: AppDimensions.cardShadow,
                          ),
                          child: Column(
                            children: List.generate(quickMatches.length, (i) {
                              final agency = quickMatches[i];
                              final isSel = agency.code == selected;
                              return Column(
                                children: [
                                  _QuickMatchStateTile(
                                    agency: agency,
                                    isSelected: isSel,
                                    onTap: () => controller.selectState(agency),
                                  ),
                                  if (i < quickMatches.length - 1)
                                    const Divider(
                                      height: 1,
                                      indent: 16,
                                      endIndent: 16,
                                      color: AppColors.borderLight,
                                    ),
                                ],
                              );
                            }),
                          ),
                        ),
                      const SizedBox(height: 20),
                      Text(
                        'ALL STATES',
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.9,
                          color: AppColors.textSubtle,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (others.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'No additional states match your search.',
                            style: AppTextStyles.bodyMuted,
                          ),
                        )
                      else
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: AppDimensions.cardShadow,
                          ),
                          child: Column(
                            children: List.generate(others.length, (i) {
                              final agency = others[i];
                              return Column(
                                children: [
                                  ListTile(
                                    onTap: () => controller.selectState(agency),
                                    title: Text(
                                      agency.name,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    trailing: SvgPicture.asset(
                                      AppAssets.chevronRightSlate,
                                      width: 14,
                                      height: 14,
                                    ),
                                  ),
                                  if (i < others.length - 1)
                                    const Divider(
                                      height: 1,
                                      indent: 16,
                                      endIndent: 16,
                                      color: AppColors.borderLight,
                                    ),
                                ],
                              );
                            }),
                          ),
                        ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickMatchStateTile extends StatelessWidget {
  const _QuickMatchStateTile({
    required this.agency,
    required this.isSelected,
    required this.onTap,
  });

  final StateAgencyModel agency;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryTeal : AppColors.softTealCircle,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            agency.code,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isSelected ? AppColors.white : AppColors.primaryTeal,
            ),
          ),
        ),
      ),
      title: Text(
        agency.name,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      trailing: isSelected
          ? Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: AppColors.primaryTeal,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.checkWhite,
                  width: 12,
                  height: 12,
                ),
              ),
            )
          : SvgPicture.asset(
              AppAssets.chevronRightSlate,
              width: 14,
              height: 14,
            ),
    );
  }
}
