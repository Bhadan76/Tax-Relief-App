import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/subscription_controller.dart';
import '../widgets/subscription_plan_card.dart';

/// Choose Subscription screen.
class ChooseSubscriptionView extends GetView<SubscriptionController> {
  const ChooseSubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isAnnual = controller.isAnnual.value;
      final selectedId = controller.selectedPlanId.value;
      return SubscriptionPaywallScaffold(
        headline: 'Choose\nSubscription',
        subtitle: 'Choose your perfect subscription',
        isAnnual: isAnnual,
        onToggleCycle: controller.setAnnualBilling,
        planCards: List.generate(controller.plans.length, (index) {
          final plan = controller.plans[index];
          return Padding(
            padding: EdgeInsets.only(
              bottom: index == controller.plans.length - 1 ? 0 : 18,
            ),
            child: SubscriptionPlanCard(
              plan: plan,
              isAnnual: isAnnual,
              isSelected: selectedId == plan.id,
              onTap: () => controller.selectPlan(plan.id),
            ),
          );
        }),
        ctaLabel: 'Subscribe Now',
        onCtaTap: controller.subscribeSelectedPlan,
      );
    });
  }
}
