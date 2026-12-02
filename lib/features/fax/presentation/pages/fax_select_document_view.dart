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
import '../../../documents/presentation/widgets/document_segment_toggle.dart';
import '../controllers/fax_controller.dart';

/// Select Documents step 1 of Send a Fax flow.
class FaxSelectDocumentView extends GetView<FaxController> {
  const FaxSelectDocumentView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
            child: Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 24),
                Text('Select Documents', style: AppTextStyles.appBarTitle),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Obx(
              () => DocumentSegmentToggle(
                isIrsFormsSelected: controller.isIrsFormsTab.value,
                onSelectMyDocs: () => controller.setDocTab(isIrsForms: false),
                onSelectIrsForms: () => controller.setDocTab(isIrsForms: true),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: AppDimensions.cardShadow,
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppAssets.searchGrey,
                          width: 15,
                          height: 15,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: controller.docSearchController,
                            onChanged: controller.updateDocSearch,
                            style: AppTextStyles.fieldInput.copyWith(
                              fontSize: 12.5,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              hintText: 'Search your documents...',
                              hintStyle: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                color: AppColors.textSubtle,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Obx(
                  () => Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: AppDimensions.cardShadow,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: controller.selectedCategoryFilter.value,
                        icon: SvgPicture.asset(
                          AppAssets.chevronDownSlate,
                          width: 12,
                          height: 12,
                        ),
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                        items: FaxController.categoryOptions
                            .map(
                              (c) => DropdownMenuItem<String>(
                                value: c,
                                child: Text(
                                  c == 'All Categories' ? 'Select Category' : c,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: controller.selectCategoryFilter,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Obx(() {
              final docs = controller.selectableDocuments;
              final selectedId = controller.selectedDocumentId.value;
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                itemCount: docs.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final isSelected = doc.id == selectedId;
                  return InkWell(
                    onTap: () => controller.selectDocument(doc.id),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryTeal
                              : Colors.transparent,
                          width: 1.4,
                        ),
                        boxShadow: AppDimensions.cardShadow,
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            AppAssets.pdf3dIcon,
                            width: 34,
                            height: 34,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  doc.name,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  doc.timestamp,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11.5,
                                    color: AppColors.textSubtle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SvgPicture.asset(
                            isSelected
                                ? AppAssets.circleCheckTeal
                                : AppAssets.circleOutlineGrey,
                            width: 22,
                            height: 22,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: PrimaryPillButton(
              label: 'Continue',
              backgroundColor: AppColors.buttonDarkAlt,
              onPressed: controller.continueFromSelectDocument,
            ),
          ),
        ],
      ),
    );
  }
}
