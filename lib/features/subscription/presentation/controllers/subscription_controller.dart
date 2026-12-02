import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/subscription_models.dart';
import '../../data/repositories/subscription_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// MVC controller managing billing cycle selection, plan upgrades, and details.
class SubscriptionController extends GetxController {
  SubscriptionController({required SubscriptionRepository repository})
    : _repository = repository;

  final SubscriptionRepository _repository;

  late final List<SubscriptionPlanModel> plans;

  final RxBool isAnnual = false.obs;
  final RxString selectedPlanId = 'premium_tier'.obs;
  final Rx<SubscriptionDetailsModel> activeDetails =
      const SubscriptionDetailsModel(
        planName: 'Premium Monthly',
        statusLabel: 'Active',
        price: r'$14.99',
        periodLabel: '/month',
        renewalNote: 'Renews automatically on Dec 16, 2026',
        startedAt: 'Nov 16, 2026',
        nextBillingAt: 'Dec 16, 2026',
        autoRenew: true,
        billedThrough: 'App Store',
      ).obs;

  @override
  void onInit() {
    super.onInit();
    plans = _repository.getPlans();
    activeDetails.value = _repository.getActiveDetails();
  }

  void setAnnualBilling(bool annual) {
    isAnnual.value = annual;
  }

  void selectPlan(String planId) {
    selectedPlanId.value = planId;
  }

  void subscribeSelectedPlan() {
    final chosen = plans.firstWhere(
      (p) => p.id == selectedPlanId.value,
      orElse: () => plans.last,
    );
    final cycle = isAnnual.value ? 'Annual' : 'Monthly';
    Get.snackbar(
      'Subscription Activated',
      '${chosen.name} ($cycle) selected.',
      snackPosition: SnackPosition.BOTTOM,
    );
    Get.toNamed<void>(Routes.subscriptionDetails);
  }

  void openChangePlan() {
    Get.toNamed<void>(Routes.chooseSubscription);
  }

  void promptCancelSubscription() {
    Get.dialog<void>(
      AlertDialog(
        title: const Text('Cancel Subscription?'),
        content: const Text(
          'You will continue to have Premium access until Dec 16, 2026. Auto-renewal will be turned off.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back<void>(),
            child: const Text('Keep Plan'),
          ),
          TextButton(
            onPressed: () {
              activeDetails.value = activeDetails.value.copyWith(
                autoRenew: false,
                renewalNote: 'Expires on Dec 16, 2026 (auto-renew off)',
              );
              Get.back<void>();
              Get.snackbar(
                'Auto-Renew Disabled',
                'Your subscription will remain active until Dec 16, 2026.',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFEF4444),
            ),
            child: const Text('Cancel Renewal'),
          ),
        ],
      ),
    );
  }

  void openTrialExpiredPaywall() {
    Get.toNamed<void>(Routes.trialExpiredPaywall);
  }

  void restorePurchases() {
    Get.snackbar(
      'Purchases Restored',
      'Your App Store subscription is up to date.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
