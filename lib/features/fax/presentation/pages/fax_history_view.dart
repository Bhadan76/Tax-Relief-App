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
import '../../../documents/data/models/document_models.dart';
import '../controllers/fax_controller.dart';

/// Fax History screen.
class FaxHistoryView extends GetView<FaxController> {
  const FaxHistoryView({super.key});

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
                Text('Fax History', style: AppTextStyles.appBarTitle),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: FaxController.historyFilters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final filter = FaxController.historyFilters[index];
                return Obx(() {
                  final selected =
                      controller.selectedHistoryFilter.value == filter;
                  return ChoiceChip(
                    selected: selected,
                    showCheckmark: false,
                    onSelected: (_) => controller.setHistoryFilter(filter),
                    backgroundColor: AppColors.white,
                    selectedColor: AppColors.chipActiveDark,
                    side: BorderSide(
                      color: selected
                          ? AppColors.chipActiveDark
                          : AppColors.borderLight,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                    label: Text(
                      filter,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: selected
                            ? AppColors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                  );
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Obx(() {
              final items = controller.filteredHistory;
              if (items.isEmpty) {
                return Center(
                  child: Text(
                    'No fax transmissions in this filter.',
                    style: AppTextStyles.bodyMuted,
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _FaxHistoryTile(
                    item: item,
                    onTap: () => controller.openHistoryEntry(item),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _FaxHistoryTile extends StatelessWidget {
  const _FaxHistoryTile({required this.item, required this.onTap});

  final FaxHistoryItemModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (
      String iconAsset,
      Color badgeBg,
      Color statusBg,
      Color statusFg,
      String statusLabel,
    ) = switch (item.status) {
      FaxTransmissionStatus.failed => (
        AppAssets.printerRed,
        AppColors.badgeRedBg,
        AppColors.badgeRedBg,
        AppColors.badgeRedFg,
        '• Failed',
      ),
      FaxTransmissionStatus.sending => (
        AppAssets.printerAmber,
        AppColors.badgeAmberBg,
        AppColors.badgeAmberBg,
        AppColors.badgeAmberFg,
        '• Sending',
      ),
      FaxTransmissionStatus.delivered => (
        AppAssets.printerGreen,
        AppColors.badgeGreenBg,
        AppColors.badgeGreenBg,
        AppColors.badgeGreenFg,
        '• Delivered',
      ),
    };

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
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: SvgPicture.asset(iconAsset, width: 20, height: 20),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.documentTitle,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.recipientLabel,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.timestamp,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11.5,
                          color: AppColors.textSubtle,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        statusLabel,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: statusFg,
                        ),
                      ),
                    ),
                    if (item.status == FaxTransmissionStatus.failed) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Retry',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryTeal,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
