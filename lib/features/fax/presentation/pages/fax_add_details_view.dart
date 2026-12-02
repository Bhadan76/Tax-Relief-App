import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../controllers/fax_controller.dart';

/// Add Fax Details form.
class FaxAddDetailsView extends GetView<FaxController> {
  const FaxAddDetailsView({super.key});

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
                Text('Add Fax Details', style: AppTextStyles.appBarTitle),
              ],
            ),
            const SizedBox(height: 24),
            _RequiredFieldLabel(text: 'Recipient Name'),
            const SizedBox(height: 6),
            _FaxPillField(
              controller: controller.recipientNameController,
              hintText: 'e.g. IRS Tax Center',
            ),
            const SizedBox(height: 16),
            _RequiredFieldLabel(text: 'Fax Number'),
            const SizedBox(height: 6),
            _FaxPillField(
              controller: controller.faxNumberController,
              hintText: 'e.g. 1-855-215-1627',
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFD6F1F8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryTeal,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        'i',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Make sure the fax number is correct. You can add a note (optional) if needed.',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12.5,
                        height: 1.4,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Additional Note (Optional)',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              height: 104,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: TextField(
                controller: controller.additionalNoteController,
                maxLines: 4,
                style: AppTextStyles.fieldInput,
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: 'e.g. For tax return processing...',
                  hintStyle: AppTextStyles.fieldHint,
                ),
              ),
            ),
            const SizedBox(height: 28),
            PrimaryPillButton(
              label: 'Send FAX',
              backgroundColor: AppColors.buttonDarkAlt,
              onPressed: controller.submitFaxDetails,
            ),
          ],
        ),
      ),
    );
  }
}

class _RequiredFieldLabel extends StatelessWidget {
  const _RequiredFieldLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: '$text ',
        style: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        children: const [
          TextSpan(
            text: '*',
            style: TextStyle(color: AppColors.badgeRedFg),
          ),
        ],
      ),
    );
  }
}

class _FaxPillField extends StatelessWidget {
  const _FaxPillField({
    required this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.text,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: AppDimensions.cardShadow,
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: AppTextStyles.fieldInput,
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: AppTextStyles.fieldHint,
        ),
      ),
    );
  }
}
