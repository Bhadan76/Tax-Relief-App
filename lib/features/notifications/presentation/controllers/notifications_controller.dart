import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/network/api_exception.dart';
import '../../data/models/notification_item_model.dart';
import '../../data/repositories/notification_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// Controller managing notification feeds, filters, search, and read state.
class NotificationsController extends GetxController {
  NotificationsController({required NotificationRepository repository})
    : _repository = repository;

  final NotificationRepository _repository;

  final TextEditingController searchController = TextEditingController();
  final RxList<NotificationItemModel> notifications =
      <NotificationItemModel>[].obs;
  final Rx<NotificationCategory> selectedCategory =
      NotificationCategory.all.obs;
  final RxBool isSearchVisible = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString apiError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    notifications.assignAll(_repository.fetchNotifications());
    if (!_repository.isMockMode) unawaited(_loadRemoteNotifications());
  }

  Future<void> _loadRemoteNotifications() async {
    try {
      await _repository.loadNotifications();
      apiError.value =
          'The API response fields for notifications are not documented in the collection.';
    } on ApiException catch (error) {
      apiError.value = error.message;
      Get.snackbar(
        'Notifications',
        error.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  int get unreadCount => notifications.where((item) => item.isUnread).length;

  List<NotificationItemModel> get filteredNotifications {
    final query = searchQuery.value.trim().toLowerCase();
    return notifications.where((item) {
      final matchesCategory =
          selectedCategory.value == NotificationCategory.all ||
          item.category == selectedCategory.value;
      final matchesQuery =
          query.isEmpty ||
          item.title.toLowerCase().contains(query) ||
          item.message.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void selectCategory(NotificationCategory category) {
    selectedCategory.value = category;
  }

  void toggleSearch() {
    isSearchVisible.toggle();
    if (!isSearchVisible.value) {
      searchController.clear();
      searchQuery.value = '';
    }
  }

  void updateSearch(String value) {
    searchQuery.value = value;
  }

  Future<void> markAsRead(String id) async {
    final index = notifications.indexWhere((item) => item.id == id);
    if (index == -1 || !notifications[index].isUnread) return;
    if (!_repository.isMockMode) {
      try {
        await _repository.markRead(id);
      } on ApiException catch (error) {
        apiError.value = error.message;
        Get.snackbar(
          'Notifications',
          error.message,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
    }
    notifications[index] = notifications[index].copyWith(isUnread: false);
  }

  void handleNotificationTap(NotificationItemModel item) {
    unawaited(markAsRead(item.id));
    if (item.category == NotificationCategory.subscription) {
      Get.toNamed<void>(Routes.trialExpiredPaywall);
    }
  }

  Future<void> markAllRead() async {
    if (!_repository.isMockMode) {
      try {
        await _repository.markAllRead();
      } on ApiException catch (error) {
        apiError.value = error.message;
        Get.snackbar(
          'Notifications',
          error.message,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
    }
    notifications.assignAll(
      notifications.map((item) => item.copyWith(isUnread: false)).toList(),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
