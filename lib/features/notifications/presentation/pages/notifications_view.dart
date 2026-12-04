import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/ethereal_scaffold.dart';
import '../../data/models/notification_item_model.dart';
import '../controllers/notifications_controller.dart';
import '../widgets/notification_card.dart';

/// Notifications center.
class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return EtherealScaffold(
      gradientStyle: EtherealGradientStyle.home,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.authHorizontalPadding,
          18,
          AppDimensions.authHorizontalPadding,
          16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 24),
                Expanded(
                  child: Text(
                    AppStrings.notificationsTitle,
                    style: AppTextStyles.appBarTitle,
                  ),
                ),
                GestureDetector(
                  onTap: controller.markAllRead,
                  child: Text(
                    AppStrings.markAllRead,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: controller.toggleSearch,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: AppColors.searchBgWarm,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.search,
                        width: 15.5,
                        height: 15.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Obx(() {
              if (!controller.isSearchVisible.value) {
                return const SizedBox(height: 18);
              }
              return Padding(
                padding: const EdgeInsets.only(top: 14, bottom: 14),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusPill,
                    ),
                    border: Border.all(color: AppColors.borderSlate),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: TextField(
                    controller: controller.searchController,
                    onChanged: controller.updateSearch,
                    style: AppTextStyles.fieldInput,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: AppStrings.searchNotificationsHint,
                      hintStyle: AppTextStyles.fieldHint,
                    ),
                  ),
                ),
              );
            }),
            Obx(
              () => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: NotificationCategory.values.map((category) {
                    final isSelected =
                        controller.selectedCategory.value == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => controller.selectCategory(category),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.buttonDarkAlt
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusPill,
                            ),
                            border: isSelected
                                ? null
                                : Border.all(color: AppColors.borderSlate),
                          ),
                          child: Text(
                            _categoryLabel(category),
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: isSelected
                                  ? AppColors.white
                                  : AppColors.textChip,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: Obx(() {
                final items = controller.filteredNotifications;
                if (controller.apiError.isNotEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        controller.apiError.value,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMuted,
                      ),
                    ),
                  );
                }
                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      'No notifications match this filter.',
                      style: AppTextStyles.bodyMuted,
                    ),
                  );
                }
                return ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return NotificationCard(
                      item: item,
                      onTap: () => controller.handleNotificationTap(item),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  String _categoryLabel(NotificationCategory category) {
    return switch (category) {
      NotificationCategory.all => 'All',
      NotificationCategory.subscription => 'Subscription',
      NotificationCategory.fax => 'Fax',
      NotificationCategory.updates => 'Updates',
    };
  }
}
