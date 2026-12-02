import '../models/tax_activity_model.dart';
import '../../../articles/data/models/tax_article_model.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository supplying home dashboard user, activity, and article data.
class HomeRepository {
  HomeRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  UserProfileModel getUserProfile() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getDefaultProfile();
  }

  List<String> getPromptSuggestions() => _mockProvider.getPromptSuggestions();

  List<TaxActivityModel> getRecentActivities() =>
      _mockProvider.getRecentActivities();

  List<String> getResourceCategories() => _mockProvider.getResourceCategories();

  List<TaxArticleModel> getTaxArticles() => _mockProvider.getTaxArticles();
}
