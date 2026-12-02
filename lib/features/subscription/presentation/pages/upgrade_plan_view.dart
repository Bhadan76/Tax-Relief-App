import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/subscription_controller.dart';
import '../widgets/subscription_plan_card.dart';

/// Upgrade Plan paywall screen.
class UpgradePlanView extends GetView<SubscriptionController> {
  const UpgradePlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isAnnual = controller.isAnnual.value;
      final premium = controller.plans.last;
      return SubscriptionPaywallScaffold(
        headline: 'Upgrade Your\nPlan',
        subtitle: 'Unlock unlimited AI tax guidance & priority filing support',
        isAnnual: isAnnual,
        onToggleCycle: controller.setAnnualBilling,
        planCards: [
          SubscriptionPlanCard(
            plan: premium,
            isAnnual: isAnnual,
            isSelected: true,
            onTap: () => controller.selectPlan(premium.id),
          ),
        ],
        ctaLabel: 'Upgrade Now',
        onCtaTap: controller.subscribeSelectedPlan,
        footerLinkLabel: 'Cancel',
        onFooterLinkTap: () => Get.back<void>(),
      );
    });
  }
}
