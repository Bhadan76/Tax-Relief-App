import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../data/models/document_models.dart';
import '../controllers/documents_controller.dart';
import '../widgets/document_segment_toggle.dart';

/// Documents tab covering empty state and recent PDF uploads.
class DocumentsView extends GetView<DocumentsController> {
  const DocumentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 118),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Documents',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Obx(
                () => TextButton(
                  onPressed: controller.toggleEmptyPreview,
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    foregroundColor: AppColors.primaryTeal,
                  ),
                  child: Text(
                    controller.showEmptyPreview.value
                        ? 'Show Files'
                        : 'Empty View',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SendFaxHeroBanner(onTap: controller.openSendFax),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Recent Uploads',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: controller.openCategories,
                child: Text(
                  'See All',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Obx(
            () => DocumentSegmentToggle(
              isIrsFormsSelected: controller.isIrsFormsSelected.value,
              onSelectMyDocs: () => controller.setTab(isIrsForms: false),
              onSelectIrsForms: () => controller.setTab(isIrsForms: true),
            ),
          ),
          const SizedBox(height: 18),
          Obx(() {
            final docs = controller.visibleDocuments;
            if (controller.isLoading.value) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 28),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (controller.apiError.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  controller.apiError.value,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMuted,
                ),
              );
            }
            if (docs.isEmpty) {
              return _EmptyDocumentsState(
                onUploadTap: controller.openUploadDocumentSheet,
              );
            }
            return Column(
              children: List.generate(docs.length, (index) {
                final doc = docs[index];
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index == docs.length - 1 ? 0 : 12,
                  ),
                  child: _DocumentFileCard(
                    doc: doc,
                    onMenuSelected: (action) =>
                        controller.handleDocumentAction(doc, action),
                  ),
                );
              }),
            );
          }),
        ],
      ),
    );
  }
}

class _SendFaxHeroBanner extends StatelessWidget {
  const _SendFaxHeroBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 152),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: AppColors.trialCardBg,
        boxShadow: AppDimensions.cardShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(AppAssets.sendFaxPromoBg, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 245,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Send a Fax',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Send IRS forms or PDF documents via fax quickly and securely.',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            height: 1.38,
                            color: Colors.white.withValues(alpha: 0.88),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Material(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(999),
                    child: InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(999),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        child: Text(
                          'Send Fax',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyDocumentsState extends StatelessWidget {
  const _EmptyDocumentsState({required this.onUploadTap});

  final VoidCallback onUploadTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        children: [
          SizedBox(
            width: 140,
            height: 124,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.rotate(
                  angle: -0.14,
                  child: Container(
                    width: 82,
                    height: 102,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F6FA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: 0.12,
                  child: Container(
                    width: 82,
                    height: 102,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                Container(
                  width: 84,
                  height: 104,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppDimensions.cardShadow,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppAssets.emptyDocPlus,
                      width: 22,
                      height: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'No recent files',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 240,
            child: Text(
              "Any files you've worked with recently will appear here",
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                height: 1.45,
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Material(
            color: AppColors.primaryTeal,
            borderRadius: BorderRadius.circular(999),
            child: InkWell(
              onTap: onUploadTap,
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 12,
                ),
                child: Text(
                  'Upload Documents',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentFileCard extends StatelessWidget {
  const _DocumentFileCard({required this.doc, required this.onMenuSelected});

  final DocumentFileModel doc;
  final ValueChanged<String> onMenuSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppDimensions.cardShadow,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
        child: Row(
          children: [
            Image.asset(AppAssets.pdf3dIcon, width: 38, height: 38),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doc.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    doc.timestamp,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: AppColors.textSubtle,
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuButton<String>(
              onSelected: onMenuSelected,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'download', child: Text('Download')),
                PopupMenuItem(value: 'preview', child: Text('Preview & Edit')),
                PopupMenuItem(value: 'rename', child: Text('Rename')),
                PopupMenuItem(
                  value: 'delete',
                  child: Text(
                    'Delete',
                    style: TextStyle(color: AppColors.badgeRedFg),
                  ),
                ),
              ],
              icon: SvgPicture.asset(
                AppAssets.moreHorizGrey,
                width: 18,
                height: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
