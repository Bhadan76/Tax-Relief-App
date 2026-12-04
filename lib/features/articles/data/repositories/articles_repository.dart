import '../models/tax_article_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/articles_remote_data_source.dart';

/// Repository supplying tax articles and category filters.
class ArticlesRepository {
  ArticlesRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required ArticlesRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final ArticlesRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;

  List<String> getCategories() => _apiClient.allowMockData
      ? _mockProvider.getResourceCategories()
      : const [];

  List<TaxArticleModel> getArticles() {
    return _apiClient.allowMockData ? _mockProvider.getTaxArticles() : const [];
  }

  Future<Object?> fetchCategories() => _remoteDataSource.getCategories();

  Future<Object?> fetchArticles({int page = 1, int limit = 20}) =>
      _remoteDataSource.getArticles(page: page, limit: limit);

  Future<Object?> getArticle(String articleId) =>
      _remoteDataSource.getArticle(articleId);

  Future<Object?> toggleSaved(String articleId) =>
      _remoteDataSource.toggleSaved(articleId);
}
