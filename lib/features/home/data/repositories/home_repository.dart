import '../models/tax_activity_model.dart';
import '../models/home_dashboard_model.dart';
import '../../../articles/data/models/tax_article_model.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/home_remote_data_source.dart';

/// Repository supplying home dashboard user, activity, and article data.
class HomeRepository {
  HomeRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required HomeRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final HomeRemoteDataSource _remoteDataSource;
  HomeDashboardModel? _dashboard;

  UserProfileModel getUserProfile() {
    return _dashboard?.profile ??
        (_apiClient.allowMockData
            ? _mockProvider.getDefaultProfile()
            : UserProfileModel.empty);
  }

  List<String> getPromptSuggestions() =>
      _dashboard?.suggestions ??
      (_apiClient.allowMockData
          ? _mockProvider.getPromptSuggestions()
          : const []);

  List<TaxActivityModel> getRecentActivities() =>
      _dashboard?.recentActivities ??
      (_apiClient.allowMockData
          ? _mockProvider.getRecentActivities()
          : const []);

  List<String> getResourceCategories() =>
      _dashboard?.resourceCategories ??
      (_apiClient.allowMockData
          ? _mockProvider.getResourceCategories()
          : const ['All']);

  List<TaxArticleModel> getTaxArticles() =>
      _dashboard?.articles ??
      (_apiClient.allowMockData ? _mockProvider.getTaxArticles() : const []);

  Future<HomeDashboardModel> loadDashboard() async {
    if (_apiClient.allowMockData) {
      return HomeDashboardModel(
        profile: _mockProvider.getDefaultProfile(),
        suggestions: _mockProvider.getPromptSuggestions(),
        recentActivities: _mockProvider.getRecentActivities(),
        resourceCategories: _mockProvider.getResourceCategories(),
        articles: _mockProvider.getTaxArticles(),
      );
    }
    final response = await _remoteDataSource.getHome();
    final data = requireJsonMap(response, '/home');
    final dashboard = HomeDashboardModel.fromJson(data);
    _dashboard = dashboard;
    return dashboard;
  }
}
