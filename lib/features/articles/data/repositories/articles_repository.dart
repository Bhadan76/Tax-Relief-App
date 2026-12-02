import '../models/tax_article_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository supplying tax articles and category filters.
class ArticlesRepository {
  ArticlesRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  List<String> getCategories() => _mockProvider.getResourceCategories();

  List<TaxArticleModel> getArticles() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getTaxArticles();
  }
}
