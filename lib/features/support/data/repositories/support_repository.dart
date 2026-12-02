import '../models/support_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository supplying FAQ knowledge-base entries and support category filters.
class SupportRepository {
  SupportRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  List<String> getFaqCategories() => _mockProvider.getFaqCategories();

  List<FaqItemModel> getFaqItems() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getFaqItems();
  }
}
