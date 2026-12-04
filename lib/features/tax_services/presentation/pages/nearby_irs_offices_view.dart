import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/tax_service_models.dart';
import '../controllers/tax_services_controller.dart';

/// Nearby IRS Offices map & bottom result sheet.
class NearbyIrsOfficesView extends GetView<TaxServicesController> {
  const NearbyIrsOfficesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.irsNearbyMap, fit: BoxFit.cover),
          LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  _OfficeMapPin(
                    left: constraints.maxWidth * 0.21,
                    top: constraints.maxHeight * 0.26,
                    isHighlighted:
                        controller.highlightedOfficeId.value == 'irs_1',
                    onTap: () => controller.focusOffice('irs_1'),
                  ),
                  _OfficeMapPin(
                    left: constraints.maxWidth * 0.84,
                    top: constraints.maxHeight * 0.32,
                    isHighlighted:
                        controller.highlightedOfficeId.value == 'irs_2',
                    onTap: () => controller.focusOffice('irs_2'),
                  ),
                  _OfficeMapPin(
                    left: constraints.maxWidth * 0.19,
                    top: constraints.maxHeight * 0.44,
                    isHighlighted:
                        controller.highlightedOfficeId.value == 'irs_3',
                    onTap: () => controller.focusOffice('irs_3'),
                  ),
                  Positioned(
                    left: constraints.maxWidth * 0.48,
                    top: constraints.maxHeight * 0.41,
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF3B82F6).withValues(alpha: 0.22),
                      ),
                      child: Center(
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF2563EB),
                            border: Border.all(color: Colors.white, width: 2.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white.withValues(alpha: 0.92),
              padding: EdgeInsets.fromLTRB(
                16,
                MediaQuery.paddingOf(context).top + 8,
                16,
                12,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back<void>(),
                    icon: SvgPicture.asset(
                      AppAssets.chevronLeftDark,
                      width: 18,
                      height: 18,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Nearby IRS Offices',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.snackbar(
                      'Share Location',
                      'Sharing nearby IRS office list...',
                      snackPosition: SnackPosition.BOTTOM,
                    ),
                    icon: SvgPicture.asset(
                      AppAssets.shareRoute,
                      width: 19,
                      height: 19,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.46,
              ),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x18000000),
                    blurRadius: 18,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
              child: Obx(
                () => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${controller.offices.length} Results Near You',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (controller.apiError.isNotEmpty)
                      Text(
                        controller.apiError.value,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      )
                    else
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: controller.offices.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final office = controller.offices[index];
                            return _OfficeResultCard(
                              office: office,
                              onTap: () => controller.openOfficeDetails(office),
                            );
                          },
                        ),
                      ),
                    if (controller.apiError.isEmpty) ...[
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: Material(
                          color: const Color(0xFFDCF4F5),
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            onTap: () => Get.snackbar(
                              'Map Centered',
                              'Showing all 3 IRS offices on the map.',
                              snackPosition: SnackPosition.BOTTOM,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  AppAssets.mapFoldTeal,
                                  width: 17,
                                  height: 17,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'View on Map',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryTealDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OfficeMapPin extends StatelessWidget {
  const _OfficeMapPin({
    required this.left,
    required this.top,
    required this.isHighlighted,
    required this.onTap,
  });

  final double left;
  final double top;
  final bool isHighlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: isHighlighted ? 34 : 30,
          height: isHighlighted ? 34 : 30,
          decoration: BoxDecoration(
            color: const Color(0xFFF56516),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: SvgPicture.asset(
              AppAssets.mapPinBuilding,
              width: 14,
              height: 14,
            ),
          ),
        ),
      ),
    );
  }
}

class _OfficeResultCard extends StatelessWidget {
  const _OfficeResultCard({required this.office, required this.onTap});

  final IrsOfficeModel office;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: AppDimensions.cardShadow,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  office.imageAsset,
                  width: 72,
                  height: 68,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      office.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      office.address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppAssets.distancePinTeal,
                          width: 12,
                          height: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          office.distanceLabel,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryTealDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              SvgPicture.asset(
                AppAssets.chevronRightSlate,
                width: 14,
                height: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
