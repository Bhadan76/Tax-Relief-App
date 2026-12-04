import 'dart:async';

import 'package:get/get.dart';
import '../../../../core/network/api_exception.dart';
import '../../data/models/tax_activity_model.dart';
import '../../../articles/data/models/tax_article_model.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../data/repositories/home_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../notifications/presentation/controllers/notifications_controller.dart';
import '../../data/models/home_dashboard_model.dart';

/// MVC controller driving the Homepage dashboard state and navigation triggers.
class HomeController extends GetxController {
  HomeController({
    required HomeRepository homeRepository,
    required NotificationsController notificationsController,
  }) : _homeRepository = homeRepository,
       _notificationsController = notificationsController;

  final HomeRepository _homeRepository;
  final NotificationsController _notificationsController;

  final Rx<UserProfileModel> profile = UserProfileModel.empty.obs;
  final RxList<String> promptSuggestions = <String>[].obs;
  final RxList<TaxActivityModel> recentActivities = <TaxActivityModel>[].obs;
  final RxList<String> resourceCategories = <String>['All'].obs;
  final RxList<TaxArticleModel> allArticles = <TaxArticleModel>[].obs;

  final RxString selectedCategory = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    _applyDashboard(
      HomeDashboardModel(
        profile: _homeRepository.getUserProfile(),
        suggestions: _homeRepository.getPromptSuggestions(),
        recentActivities: _homeRepository.getRecentActivities(),
        resourceCategories: _homeRepository.getResourceCategories(),
        articles: _homeRepository.getTaxArticles(),
      ),
    );
    unawaited(_loadDashboard());
  }

  Future<void> _loadDashboard() async {
    try {
      _applyDashboard(await _homeRepository.loadDashboard());
    } on ApiException catch (error) {
      Get.snackbar('Home', error.message, snackPosition: SnackPosition.BOTTOM);
    }
  }

  void _applyDashboard(HomeDashboardModel dashboard) {
    profile.value = dashboard.profile;
    promptSuggestions.assignAll(dashboard.suggestions);
    recentActivities.assignAll(dashboard.recentActivities);
    resourceCategories.assignAll(dashboard.resourceCategories);
    allArticles.assignAll(dashboard.articles);
  }

  int get unreadNotifications => _notificationsController.unreadCount;

  List<TaxArticleModel> get filteredArticles {
    if (selectedCategory.value == 'All') return allArticles.toList();
    final selectedLower = selectedCategory.value.toLowerCase();
    return allArticles.where((article) {
      return article.category.toLowerCase().contains(selectedLower) ||
          article.tag.toLowerCase().contains(selectedLower);
    }).toList();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void openNotifications() {
    Get.toNamed<void>(Routes.notifications);
  }

  void openUpgradePlan() {
    Get.toNamed<void>(Routes.chooseSubscription);
  }

  void submitPrompt([String? presetPrompt]) {
    final text = (presetPrompt ?? '').trim();
    if (text.isEmpty) {
      Get.toNamed<void>(Routes.aiChatHub);
      return;
    }
    Get.toNamed<void>(
      Routes.aiChatConversation,
      arguments: {'initialPrompt': text},
    );
  }

  void openChatHistory() {
    Get.toNamed<void>(Routes.aiChatHistory);
  }

  void openArticlesHub([String? articleId]) {
    if (articleId != null && articleId.isNotEmpty) {
      Get.toNamed<void>(
        Routes.articleDetails,
        arguments: {'articleId': articleId},
      );
      return;
    }
    Get.toNamed<void>(Routes.articles);
  }
}
