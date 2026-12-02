import 'package:get/get.dart';
import '../../data/models/tax_activity_model.dart';
import '../../../articles/data/models/tax_article_model.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../data/repositories/home_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../notifications/presentation/controllers/notifications_controller.dart';

/// MVC controller driving the Homepage dashboard state and navigation triggers.
class HomeController extends GetxController {
  HomeController({
    required HomeRepository homeRepository,
    required NotificationsController notificationsController,
  }) : _homeRepository = homeRepository,
       _notificationsController = notificationsController;

  final HomeRepository _homeRepository;
  final NotificationsController _notificationsController;

  late final UserProfileModel profile;
  late final List<String> promptSuggestions;
  late final List<TaxActivityModel> recentActivities;
  late final List<String> resourceCategories;
  late final List<TaxArticleModel> allArticles;

  final RxString selectedCategory = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    profile = _homeRepository.getUserProfile();
    promptSuggestions = _homeRepository.getPromptSuggestions();
    recentActivities = _homeRepository.getRecentActivities();
    resourceCategories = _homeRepository.getResourceCategories();
    allArticles = _homeRepository.getTaxArticles();
  }

  int get unreadNotifications => _notificationsController.unreadCount;

  List<TaxArticleModel> get filteredArticles {
    if (selectedCategory.value == 'All') return allArticles;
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
