import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/tax_article_model.dart';
import '../../data/repositories/articles_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// MVC controller driving Articles search, category filters, bookmarks, and detail view.
class ArticlesController extends GetxController {
  ArticlesController({required ArticlesRepository repository})
    : _repository = repository;

  final ArticlesRepository _repository;

  final TextEditingController searchController = TextEditingController();

  late final List<String> categories;
  final RxList<TaxArticleModel> articles = <TaxArticleModel>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;
  final RxBool savedOnly = false.obs;
  final RxString selectedArticleId = 'art_1'.obs;

  @override
  void onInit() {
    super.onInit();
    categories = _repository.getCategories();
    articles.assignAll(_repository.getArticles());
    if (Get.arguments is Map<String, dynamic>) {
      final args = Get.arguments as Map<String, dynamic>;
      if (args['savedOnly'] == true) {
        savedOnly.value = true;
      }
      final argArticleId = args['articleId'] as String?;
      if (argArticleId != null && argArticleId.isNotEmpty) {
        selectedArticleId.value = argArticleId;
      }
    }
  }

  TaxArticleModel get activeArticle {
    return articles.firstWhere(
      (a) => a.id == selectedArticleId.value,
      orElse: () => articles.first,
    );
  }

  List<TaxArticleModel> get filteredArticles {
    final cat = selectedCategory.value.toLowerCase();
    final q = searchQuery.value.trim().toLowerCase();
    final onlySaved = savedOnly.value;

    return articles.where((article) {
      if (onlySaved && !article.isSaved) return false;
      if (cat != 'all') {
        final matchesCat =
            article.category.toLowerCase().contains(cat) ||
            article.tag.toLowerCase().contains(cat);
        if (!matchesCat) return false;
      }
      if (q.isNotEmpty) {
        final matchesQuery =
            article.title.toLowerCase().contains(q) ||
            article.category.toLowerCase().contains(q) ||
            article.tag.toLowerCase().contains(q);
        if (!matchesQuery) return false;
      }
      return true;
    }).toList();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }

  void toggleSavedOnly() {
    savedOnly.value = !savedOnly.value;
  }

  void toggleBookmark(String articleId) {
    final idx = articles.indexWhere((a) => a.id == articleId);
    if (idx == -1) return;
    final item = articles[idx];
    articles[idx] = item.copyWith(isSaved: !item.isSaved);
  }

  void openArticleDetails(TaxArticleModel article) {
    selectedArticleId.value = article.id;
    Get.toNamed<void>(Routes.articleDetails);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
