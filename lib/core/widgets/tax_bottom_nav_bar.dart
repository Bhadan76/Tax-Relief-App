import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';

/// Curved bottom navigation bar with centered elevated dark AI Chat FAB.
class TaxBottomNavBar extends StatelessWidget {
  const TaxBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.onChatFabTap,
    this.isChatActive = false,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onChatFabTap;
  final bool isChatActive;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Positioned(
      left: 14,
      right: 14,
      bottom: bottomInset > 0 ? bottomInset : 12,
      child: SizedBox(
        height: AppDimensions.bottomNavHeight + 22,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: AppDimensions.bottomNavHeight,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusNav),
                border: const Border(
                  top: BorderSide(color: Color(0xFFFAF5FF), width: 1),
                ),
                boxShadow: AppDimensions.bottomNavShadow,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 4,
                          child: _NavTabItem(
                            iconPath: AppAssets.navHomeBold,
                            label: AppStrings.navHome,
                            isActive: currentIndex == 0,
                            onTap: () => onTabSelected(0),
                          ),
                        ),
                        Expanded(
                          flex: 6,
                          child: _NavTabItem(
                            iconPath: AppAssets.navTaxServices,
                            label: AppStrings.navTaxServices,
                            isActive: currentIndex == 1,
                            onTap: () => onTabSelected(1),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 50),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: _NavTabItem(
                            iconPath: AppAssets.navDocuments,
                            label: AppStrings.navDocuments,
                            isActive: currentIndex == 2,
                            onTap: () => onTabSelected(2),
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: _NavTabItem(
                            iconPath: AppAssets.navAccount,
                            label: AppStrings.navAccount,
                            isActive: currentIndex == 3,
                            onTap: () => onTabSelected(3),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              child: Container(
                width: AppDimensions.chatFabSize,
                height: AppDimensions.chatFabSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: AppDimensions.chatFabShadow,
                ),
                child: Material(
                  color: isChatActive
                      ? AppColors.primaryTeal
                      : AppColors.navFabDark,
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: onChatFabTap,
                    customBorder: const CircleBorder(),
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.navChatFab,
                        width: 22,
                        height: 22,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavTabItem extends StatelessWidget {
  const _NavTabItem({
    required this.iconPath,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String iconPath;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primaryTeal : AppColors.navInactive;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 19,
              height: 20,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
