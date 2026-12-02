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
import '../../../../app/routes/app_routes.dart';
import '../controllers/fax_controller.dart';

/// Preview & Edit PDF step.
class FaxPreviewEditView extends GetView<FaxController> {
  const FaxPreviewEditView({super.key});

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
                Text('Preview & Edit', style: AppTextStyles.appBarTitle),
                const Spacer(),
                IconButton(
                  onPressed: () => Get.toNamed<void>(Routes.pdfEditor),
                  icon: SvgPicture.asset(
                    AppAssets.editPencilTop,
                    width: 19,
                    height: 19,
                  ),
                ),
                IconButton(
                  onPressed: () => Get.snackbar(
                    'Reset Preview',
                    'Reverted temporary annotations.',
                    snackPosition: SnackPosition.BOTTOM,
                  ),
                  icon: SvgPicture.asset(
                    AppAssets.undoTop,
                    width: 19,
                    height: 19,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: AppDimensions.cardShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '1040',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              '2024',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'U.S. Individual Income Tax Return',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.borderLight),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'JOHN D.   |   SSN ***-**-6789',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '742 EVERGREEN TERRACE, APT 4B',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const _FormLineRow(
                          code: '1a',
                          label: 'Total W-2 Wages',
                          amount: r'$64,850.00',
                        ),
                        const _FormLineRow(
                          code: '9',
                          label: 'Total Income',
                          amount: r'$64,992.30',
                          highlightBlue: true,
                        ),
                        const _FormLineRow(
                          code: '12',
                          label: 'Standard Deduction',
                          amount: r'$14,600.00',
                        ),
                        const _FormLineRow(
                          code: '15',
                          label: 'Taxable Income',
                          amount: r'$50,392.30',
                        ),
                        const _FormLineRow(
                          code: '34',
                          label: 'Refund Overpaid',
                          amount: r'$1,240.00',
                          highlightGreen: true,
                        ),
                        const SizedBox(height: 44),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Sign Here',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 10,
                                color: AppColors.textMuted,
                              ),
                            ),
                            Text(
                              'John Doe',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 13,
                                fontStyle: FontStyle.italic,
                                color: AppColors.primaryTeal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.buttonDarkAlt,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '1 / 8',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: AppDimensions.cardShadow,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _EditorToolChip(
                          label: 'Text',
                          onTap: () => Get.toNamed<void>(Routes.pdfEditor),
                          icon: Text(
                            'A',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        _EditorToolChip(
                          label: 'Highlight',
                          onTap: () => Get.toNamed<void>(Routes.pdfEditor),
                          icon: SvgPicture.asset(
                            AppAssets.markerHighlight,
                            width: 17,
                            height: 17,
                          ),
                        ),
                        _EditorToolChip(
                          label: 'Sign',
                          onTap: () => Get.toNamed<void>(Routes.pdfEditor),
                          icon: SvgPicture.asset(
                            AppAssets.fountainPenSign,
                            width: 17,
                            height: 17,
                          ),
                        ),
                        _EditorToolChip(
                          label: 'More',
                          onTap: () => Get.toNamed<void>(Routes.pdfEditor),
                          icon: SvgPicture.asset(
                            AppAssets.moreEllipsisDark,
                            width: 17,
                            height: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
            child: PrimaryPillButton(
              label: 'Continue',
              backgroundColor: AppColors.buttonDarkAlt,
              onPressed: controller.continueFromPreview,
            ),
          ),
        ],
      ),
    );
  }
}

class _FormLineRow extends StatelessWidget {
  const _FormLineRow({
    required this.code,
    required this.label,
    required this.amount,
    this.highlightBlue = false,
    this.highlightGreen = false,
  });

  final String code;
  final String label;
  final String amount;
  final bool highlightBlue;
  final bool highlightGreen;

  @override
  Widget build(BuildContext context) {
    final bg = highlightGreen
        ? const Color(0xFFECFDF5)
        : highlightBlue
        ? const Color(0xFFF0F9FF)
        : Colors.transparent;
    return Container(
      color: bg,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text(
              code,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Text(
            amount,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: highlightGreen
                  ? AppColors.badgeGreenFg
                  : highlightBlue
                  ? AppColors.primaryTeal
                  : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorToolChip extends StatelessWidget {
  const _EditorToolChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F6F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: icon),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
