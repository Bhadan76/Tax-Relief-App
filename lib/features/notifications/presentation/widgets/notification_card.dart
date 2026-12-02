import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/notification_item_model.dart';

/// Notification row card.
class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.item, required this.onTap});

  final NotificationItemModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final badgeStyle = _resolveBadgeStyle(item.visualType);

    return Material(
      color: item.isUnread ? AppColors.white : AppColors.whiteTranslucent,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
            border: Border.all(
              color: item.isUnread
                  ? AppColors.borderCard
                  : AppColors.white.withValues(alpha: 0.45),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x05000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: badgeStyle.background,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusIcon),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    badgeStyle.iconPath,
                    width: 18,
                    height: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSlateDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.message,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.timestamp,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        color: AppColors.textSubtle,
                      ),
                    ),
                  ],
                ),
              ),
              if (item.isUnread) ...[
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryTeal,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  _NotificationBadgeStyle _resolveBadgeStyle(NotificationVisualType type) {
    return switch (type) {
      NotificationVisualType.trialWarning => const _NotificationBadgeStyle(
        background: AppColors.badgeAmberBg,
        iconPath: AppAssets.notifHourglass,
      ),
      NotificationVisualType.faxFailed => const _NotificationBadgeStyle(
        background: AppColors.badgeRedBg,
        iconPath: AppAssets.notifPrinter,
      ),
      NotificationVisualType.faxDelivered => const _NotificationBadgeStyle(
        background: AppColors.badgeGreenBg,
        iconPath: AppAssets.notifCheck,
      ),
      NotificationVisualType.subscriptionRenewal =>
        const _NotificationBadgeStyle(
          background: AppColors.badgePurpleBg,
          iconPath: AppAssets.notifCrown,
        ),
      NotificationVisualType.paymentReceived => const _NotificationBadgeStyle(
        background: AppColors.softTealCircle,
        iconPath: AppAssets.notifCard,
      ),
      NotificationVisualType.appUpdate => const _NotificationBadgeStyle(
        background: AppColors.badgeSlateBg,
        iconPath: AppAssets.notifBell,
      ),
      NotificationVisualType.taxGuide => const _NotificationBadgeStyle(
        background: AppColors.badgeCyanBg,
        iconPath: AppAssets.docBadge,
      ),
    };
  }
}

class _NotificationBadgeStyle {
  const _NotificationBadgeStyle({
    required this.background,
    required this.iconPath,
  });

  final Color background;
  final String iconPath;
}
