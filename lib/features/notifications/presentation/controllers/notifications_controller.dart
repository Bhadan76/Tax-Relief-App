import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

  @override
  void onInit() {
    super.onInit();
    notifications.assignAll(_repository.fetchNotifications());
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

  void markAsRead(String id) {
    final index = notifications.indexWhere((item) => item.id == id);
    if (index == -1 || !notifications[index].isUnread) return;
    notifications[index] = notifications[index].copyWith(isUnread: false);
  }

  void handleNotificationTap(NotificationItemModel item) {
    markAsRead(item.id);
    if (item.category == NotificationCategory.subscription) {
      Get.toNamed<void>(Routes.trialExpiredPaywall);
    }
  }

  void markAllRead() {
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
