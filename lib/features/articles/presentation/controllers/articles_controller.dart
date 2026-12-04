import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/network/api_exception.dart';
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
  final RxString apiError = ''.obs;
  final RxString selectedArticleId = 'art_1'.obs;

  @override
  void onInit() {
    super.onInit();
    categories = _repository.getCategories();
    articles.assignAll(_repository.getArticles());
    if (!_repository.isMockMode) unawaited(_loadRemoteData());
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

  Future<void> _loadRemoteData() async {
    try {
      await Future.wait<Object?>([
        _repository.fetchCategories(),
        _repository.fetchArticles(),
      ]);
      apiError.value =
          'The API response fields for article categories and articles are not documented in the collection.';
    } on ApiException catch (error) {
      apiError.value = error.message;
      Get.snackbar(
        'Articles',
        error.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  TaxArticleModel get activeArticle {
    return articles.firstWhere(
      (a) => a.id == selectedArticleId.value,
      orElse: () => articles.isEmpty
          ? const TaxArticleModel(
              id: '',
              category: '',
              title: '',
              tag: '',
              readDuration: '',
              thumbnailAsset: '',
            )
          : articles.first,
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

  Future<void> toggleBookmark(String articleId) async {
    final idx = articles.indexWhere((a) => a.id == articleId);
    if (idx == -1) return;
    final item = articles[idx];
    if (!_repository.isMockMode) {
      try {
        await _repository.toggleSaved(articleId);
      } on ApiException catch (error) {
        apiError.value = error.message;
        Get.snackbar(
          'Articles',
          error.message,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
    }
    articles[idx] = item.copyWith(isSaved: !item.isSaved);
  }

  void openArticleDetails(TaxArticleModel article) {
    selectedArticleId.value = article.id;
    if (!_repository.isMockMode) unawaited(_loadArticle(article.id));
    Get.toNamed<void>(Routes.articleDetails);
  }

  Future<void> _loadArticle(String articleId) async {
    try {
      await _repository.getArticle(articleId);
      apiError.value =
          'The API response fields for article details are not documented in the collection.';
    } on ApiException catch (error) {
      apiError.value = error.message;
      Get.snackbar(
        'Article',
        error.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
