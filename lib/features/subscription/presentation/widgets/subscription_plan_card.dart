import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/subscription_models.dart';

/// Dark bordered subscription tier card.
class SubscriptionPlanCard extends StatelessWidget {
  const SubscriptionPlanCard({
    super.key,
    required this.plan,
    required this.isAnnual,
    required this.isSelected,
    required this.onTap,
  });

  final SubscriptionPlanModel plan;
  final bool isAnnual;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final price = isAnnual ? plan.annualPrice : plan.monthlyPrice;
    final period = isAnnual ? '/ Yearly' : '/ Monthly';
    final badge = isAnnual ? plan.annualBadgeLabel : plan.badgeLabel;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFC9780E)
                : const Color(0x80C9780E),
            width: isSelected ? 1.5 : 1.0,
          ),
          gradient: plan.isPremium
              ? null
              : const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF053240), Color(0xFF0A4E63)],
                ),
          color: plan.isPremium ? const Color(0xFF042029) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          price,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.64,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            period,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10.5,
                              color: AppColors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0x33FFCC00),
                          borderRadius: BorderRadius.circular(29),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              AppAssets.fireBadge,
                              width: 14,
                              height: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              badge,
                              style: GoogleFonts.inter(
                                fontSize: 10.5,
                                color: const Color(0xFFFFCC00),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ...plan.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Color(0x33FFCC00),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.tickDouble,
                          width: 10,
                          height: 10,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12.5,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shared gradient shell + crown + cycle toggle for ChooseSubscription and UpgradePlan.
class SubscriptionPaywallScaffold extends StatelessWidget {
  const SubscriptionPaywallScaffold({
    super.key,
    required this.headline,
    required this.subtitle,
    required this.isAnnual,
    required this.onToggleCycle,
    required this.planCards,
    required this.ctaLabel,
    required this.onCtaTap,
    this.footerLinkLabel,
    this.onFooterLinkTap,
  });

  final String headline;
  final String subtitle;
  final bool isAnnual;
  final ValueChanged<bool> onToggleCycle;
  final List<Widget> planCards;
  final String ctaLabel;
  final VoidCallback onCtaTap;
  final String? footerLinkLabel;
  final VoidCallback? onFooterLinkTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.2, 1.0],
            colors: [Color(0xFF084E65), Color(0xFF2AACC3)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Material(
                      color: AppColors.white,
                      shape: const CircleBorder(),
                      elevation: 4,
                      child: InkWell(
                        onTap: () => Navigator.of(context).maybePop(),
                        customBorder: const CircleBorder(),
                        child: SizedBox(
                          width: 32,
                          height: 32,
                          child: Center(
                            child: SvgPicture.asset(
                              AppAssets.chevronLeftDark,
                              width: 14,
                              height: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 131,
                  height: 97,
                  child: ClipRect(
                    child: Stack(
                      clipBehavior: Clip.hardEdge,
                      children: [
                        Positioned(
                          left: 0,
                          right: 0,
                          top: -97 * 0.1842,
                          height: 97 * 1.3421,
                          child: Image.asset(
                            AppAssets.trialCrown,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  headline,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 31,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: const Color(0xFFE8E8E8),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: _CyclePillButton(
                        label: 'Monthly Plan',
                        isActive: !isAnnual,
                        onTap: () => onToggleCycle(false),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: _CyclePillButton(
                        label: 'Annual Plan',
                        isActive: isAnnual,
                        onTap: () => onToggleCycle(true),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                ...planCards,
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: Material(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(36),
                    child: InkWell(
                      onTap: onCtaTap,
                      borderRadius: BorderRadius.circular(36),
                      child: Center(
                        child: Text(
                          ctaLabel,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (footerLinkLabel != null) ...[
                  const SizedBox(height: 14),
                  TextButton(
                    onPressed: onFooterLinkTap,
                    child: Text(
                      footerLinkLabel!,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CyclePillButton extends StatelessWidget {
  const _CyclePillButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.chipActiveDark : AppColors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: isActive ? AppColors.white : const Color(0xFF4B5563),
            ),
          ),
        ),
      ),
    );
  }
}
