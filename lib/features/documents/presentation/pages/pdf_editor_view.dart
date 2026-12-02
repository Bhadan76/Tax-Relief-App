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
import '../controllers/documents_controller.dart';

/// Interactive PDF Editor (Text, Highlight, Sign, Undo, Share).
class PdfEditorView extends GetView<DocumentsController> {
  const PdfEditorView({super.key});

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
                Text('Edit PDF', style: AppTextStyles.appBarTitle),
                const Spacer(),
                Material(
                  color: AppColors.buttonDarkAlt,
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: controller.savePdfCopy,
                    borderRadius: BorderRadius.circular(999),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        'Save copy',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(
              () => Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: AppDimensions.cardShadow,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Form 4868',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Application for Automatic Extension of Time To File',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 18),
                      const _SkeletonBar(widthFactor: 1.0),
                      const _SkeletonBar(widthFactor: 1.0),
                      const _SkeletonBar(widthFactor: 0.72),
                      const SizedBox(height: 8),
                      if (controller.editorHasHighlight.value)
                        Container(
                          height: 16,
                          width: 210,
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFFDE047,
                            ).withValues(alpha: 0.75),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      const _SkeletonBar(widthFactor: 1.0),
                      const _SkeletonBar(widthFactor: 0.9),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () => controller.selectEditorTool('Text'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F9FF),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.primaryTeal,
                              width: 1.4,
                            ),
                          ),
                          child: Text(
                            controller.editorAnnotation.value,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      const _SkeletonBar(widthFactor: 1.0),
                      const _SkeletonBar(widthFactor: 0.85),
                      const _SkeletonBar(widthFactor: 0.65),
                      const SizedBox(height: 16),
                      const _SkeletonBar(widthFactor: 1.0),
                      const _SkeletonBar(widthFactor: 0.92),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (controller.editorHasSignature.value)
                              SvgPicture.asset(
                                AppAssets.signatureSample,
                                width: 98,
                                height: 28,
                              )
                            else
                              const SizedBox(height: 28, width: 98),
                            const SizedBox(height: 4),
                            Text(
                              'Signature',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 10.5,
                                color: AppColors.textSubtle,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Obx(() {
            final activeTool = controller.activeEditorTool.value;
            return Container(
              margin: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _PdfEditorToolItem(
                    label: 'Text',
                    iconAsset: AppAssets.editorType,
                    isActive: activeTool == 'Text',
                    onTap: () => controller.selectEditorTool('Text'),
                  ),
                  _PdfEditorToolItem(
                    label: 'Highlight',
                    iconAsset: AppAssets.editorHighlight,
                    isActive: activeTool == 'Highlight',
                    onTap: () => controller.selectEditorTool('Highlight'),
                  ),
                  _PdfEditorToolItem(
                    label: 'Sign',
                    iconAsset: AppAssets.editorPen,
                    isActive: activeTool == 'Sign',
                    onTap: () => controller.selectEditorTool('Sign'),
                  ),
                  _PdfEditorToolItem(
                    label: 'Undo',
                    iconAsset: AppAssets.editorUndo,
                    isActive: activeTool == 'Undo',
                    onTap: () => controller.selectEditorTool('Undo'),
                  ),
                  _PdfEditorToolItem(
                    label: 'Share',
                    iconAsset: AppAssets.editorShare,
                    isActive: activeTool == 'Share',
                    onTap: () => controller.selectEditorTool('Share'),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.widthFactor});

  final double widthFactor;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: 6,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class _PdfEditorToolItem extends StatelessWidget {
  const _PdfEditorToolItem({
    required this.label,
    required this.iconAsset,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final String iconAsset;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primaryTeal : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: SvgPicture.asset(
                iconAsset,
                width: 17,
                height: 17,
                colorFilter: isActive
                    ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              color: isActive ? AppColors.primaryTeal : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
