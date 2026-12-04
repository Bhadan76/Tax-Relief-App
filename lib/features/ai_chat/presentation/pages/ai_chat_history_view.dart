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
import '../../../home/data/models/tax_activity_model.dart';
import '../../../home/presentation/widgets/recent_activity_tile.dart';
import '../controllers/ai_chat_controller.dart';

/// Chat History list screen with search, period filters, and bulk clear CTA.
class AiChatHistoryView extends GetView<AiChatController> {
  const AiChatHistoryView({super.key});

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
                Text('Chat History', style: AppTextStyles.appBarTitle),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(999),
                boxShadow: AppDimensions.cardShadow,
              ),
              child: Row(
                children: [
                  SvgPicture.asset(AppAssets.searchGrey, width: 17, height: 17),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: controller.historySearchController,
                      onChanged: controller.updateHistoryQuery,
                      style: AppTextStyles.fieldInput,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: 'Search conversations...',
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
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 36,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: AiChatController.historyPeriods.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final period = AiChatController.historyPeriods[index];
                return Obx(() {
                  final isSelected =
                      controller.selectedHistoryPeriod.value == period;
                  return ChoiceChip(
                    selected: isSelected,
                    showCheckmark: false,
                    onSelected: (_) => controller.selectHistoryPeriod(period),
                    backgroundColor: AppColors.white,
                    selectedColor: AppColors.chipActiveDark,
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.chipActiveDark
                          : AppColors.borderLight,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                    label: Text(
                      period,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: isSelected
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
              final items = controller.filteredHistorySessions;
              if (items.isEmpty) {
                return Center(
                  child: Text(
                    'No conversations match this filter.',
                    style: AppTextStyles.bodyMuted,
                  ),
                );
              }
              return ListView.separated(
                controller: controller.historyScrollController,
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final session = items[index];
                  return Row(
                    children: [
                      Expanded(
                        child: RecentActivityTile(
                          activity: TaxActivityModel(
                            id: session.id,
                            title: session.title,
                            preview: session.preview,
                            relativeTime: session.relativeTime,
                          ),
                          onTap: () => controller.openExistingSession(session),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Tooltip(
                        message: 'Delete chat',
                        child: Material(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            onTap: () =>
                                controller.confirmDeleteSession(session),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xFFFECACA),
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  AppAssets.trashRed,
                                  width: 18,
                                  height: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 18),
            child: Material(
              color: const Color(0xFFE0F7FE),
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: controller.deleteOlderChats,
                borderRadius: BorderRadius.circular(18),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppAssets.trashRed,
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delete older chats',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.badgeRedFg,
                            ),
                          ),
                          Text(
                            'Manage your chat history',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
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
