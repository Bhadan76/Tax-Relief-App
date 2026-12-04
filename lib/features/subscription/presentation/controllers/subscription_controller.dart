import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/subscription_models.dart';
import '../../data/repositories/subscription_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/network/api_exception.dart';

/// MVC controller managing billing cycle selection, plan upgrades, and details.
class SubscriptionController extends GetxController {
  SubscriptionController({required SubscriptionRepository repository})
    : _repository = repository;

  final SubscriptionRepository _repository;

  final RxList<SubscriptionPlanModel> plans = <SubscriptionPlanModel>[].obs;
  final RxBool isLoading = false.obs;

  final RxBool isAnnual = false.obs;
  final RxString selectedPlanId = 'premium_tier'.obs;
  final Rx<SubscriptionDetailsModel> activeDetails =
      SubscriptionDetailsModel.empty.obs;

  @override
  void onInit() {
    super.onInit();
    unawaited(_loadPlans());
    unawaited(_loadActiveDetails());
  }

  Future<void> _loadPlans() async {
    isLoading.value = true;
    try {
      plans.assignAll(await _repository.getPlans());
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadActiveDetails() async {
    try {
      activeDetails.value = await _repository.getActiveDetails();
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void setAnnualBilling(bool annual) {
    isAnnual.value = annual;
  }

  void selectPlan(String planId) {
    selectedPlanId.value = planId;
  }

  Future<void> subscribeSelectedPlan() async {
    if (plans.isEmpty || isLoading.value) return;
    final chosen = plans.firstWhereOrNull((p) => p.id == selectedPlanId.value);
    if (chosen == null) {
      Get.snackbar(
        'Subscription',
        'Select an available plan before continuing.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (_repository.isMockMode) {
      Get.toNamed<void>(Routes.subscriptionDetails);
      return;
    }
    if (!_repository.devActionsEnabled) {
      Get.snackbar(
        'Purchases unavailable',
        'Plan purchases are not configured in this app build.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    isLoading.value = true;
    try {
      await _repository.activateDevelopmentPlan(chosen.id);
      Get.snackbar(
        'Subscription Updated',
        'Your plan selection has been submitted.',
        snackPosition: SnackPosition.BOTTOM,
      );
      await _loadActiveDetails();
      Get.toNamed<void>(Routes.subscriptionDetails);
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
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
            onPressed: () async {
              Get.back<void>();
              if (_repository.isMockMode) {
                activeDetails.value = activeDetails.value.copyWith(
                  autoRenew: false,
                  renewalNote: 'Auto-renewal is disabled.',
                );
                return;
              }
              if (_repository.devActionsEnabled) {
                isLoading.value = true;
                try {
                  await _repository.cancelDevelopmentSubscription();
                  await _loadActiveDetails();
                } on ApiException catch (error) {
                  _showApiError(error);
                } finally {
                  isLoading.value = false;
                }
                return;
              }
              Get.snackbar(
                'Manage in Store',
                'Subscriptions are managed by your app store.',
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

  Future<void> restorePurchases() async {
    isLoading.value = true;
    try {
      await _repository.restorePurchases();
      Get.snackbar(
        'Restore Requested',
        'Your purchase restore request has been submitted.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  void _showApiError(ApiException error) {
    Get.snackbar(
      'Subscription',
      error.message,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
