import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';

/// Upload Document picker sheet.
class UploadDocumentSheet extends StatelessWidget {
  const UploadDocumentSheet({super.key, required this.onUploadSelected});

  final ValueChanged<String> onUploadSelected;

  @override
  Widget build(BuildContext context) {
    final chosenMode = 'photo'.obs;
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
        child: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Upload your\nDocument',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'PDF, JPG or PNG up to 25 MB.',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12.5,
                              color: AppColors.textSubtle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back<void>(),
                    icon: SvgPicture.asset(
                      AppAssets.closeSheetX,
                      width: 28,
                      height: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _UploadSourceOption(
                title: 'Choose from photos',
                subtitle: 'Pick a screenshot or saved image',
                iconAsset: AppAssets.cameraIcon,
                isPrimary: chosenMode.value == 'photo',
                onTap: () => chosenMode.value = 'photo',
              ),
              const SizedBox(height: 10),
              _UploadSourceOption(
                title: 'Upload a PDF',
                subtitle: 'From Files, email or your bank app',
                iconAsset: AppAssets.faxDocIcon,
                isPrimary: chosenMode.value == 'pdf',
                onTap: () => chosenMode.value = 'pdf',
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: Material(
                  color: AppColors.buttonDarkAlt,
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: () {
                      Get.back<void>();
                      onUploadSelected(chosenMode.value);
                    },
                    borderRadius: BorderRadius.circular(999),
                    child: Center(
                      child: Text(
                        'Upload',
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

class _UploadSourceOption extends StatelessWidget {
  const _UploadSourceOption({
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.isPrimary,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String iconAsset;
  final bool isPrimary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isPrimary ? Colors.transparent : AppColors.borderLight,
          ),
          gradient: isPrimary
              ? const LinearGradient(
                  colors: [Color(0xFF0E9FC2), Color(0xFF097696)],
                )
              : null,
          color: isPrimary ? null : AppColors.white,
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: isPrimary
                    ? AppColors.buttonDarkAlt
                    : const Color(0xFFF3F6F9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconAsset,
                  width: 17,
                  height: 17,
                  colorFilter: isPrimary
                      ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                      : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isPrimary
                          ? AppColors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11.5,
                      color: isPrimary
                          ? Colors.white.withValues(alpha: 0.85)
                          : AppColors.textSubtle,
                    ),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(
              AppAssets.chevronRight,
              width: 14,
              height: 14,
              colorFilter: isPrimary
                  ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// Upload Successful sheet.
class UploadSuccessSheet extends StatelessWidget {
  const UploadSuccessSheet({super.key, required this.onUploadAnother});

  final VoidCallback onUploadAnother;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: () => Get.back<void>(),
                icon: SvgPicture.asset(
                  AppAssets.closeSheetX,
                  width: 28,
                  height: 28,
                ),
              ),
            ),
            Image.asset(AppAssets.faxSentCheckBadge, height: 84),
            const SizedBox(height: 14),
            Text(
              'Upload Successful!',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Your Document has been uploaded successfully',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: Material(
                color: AppColors.buttonDarkAlt,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  onTap: () {
                    Get.back<void>();
                    onUploadAnother();
                  },
                  borderRadius: BorderRadius.circular(999),
                  child: Center(
                    child: Text(
                      'Upload Another',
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
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Get.back<void>(),
              child: Text(
                'Cancel',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Delete Documents confirmation sheet.
class DeleteDocumentSheet extends StatelessWidget {
  const DeleteDocumentSheet({super.key, required this.onConfirmDelete});

  final VoidCallback onConfirmDelete;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: () => Get.back<void>(),
                icon: SvgPicture.asset(
                  AppAssets.closeSheetX,
                  width: 28,
                  height: 28,
                ),
              ),
            ),
            Image.asset(AppAssets.delete3dBadge, height: 84),
            const SizedBox(height: 14),
            Text(
              'Delete Documents',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Are you sure you want to delete this\ndocument? This action cannot be undone.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: Material(
                color: AppColors.buttonDarkAlt,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  onTap: () {
                    Get.back<void>();
                    onConfirmDelete();
                  },
                  borderRadius: BorderRadius.circular(999),
                  child: Center(
                    child: Text(
                      'Delete',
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
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Get.back<void>(),
              child: Text(
                'Cancel',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
