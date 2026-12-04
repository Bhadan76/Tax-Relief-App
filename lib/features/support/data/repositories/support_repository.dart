import '../models/support_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/support_remote_data_source.dart';

/// Repository supplying FAQ knowledge-base entries and support category filters.
class SupportRepository {
  SupportRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required SupportRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final SupportRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;

  List<String> getFaqCategories() =>
      _apiClient.allowMockData ? _mockProvider.getFaqCategories() : const [];

  List<FaqItemModel> getFaqItems() {
    return _apiClient.allowMockData ? _mockProvider.getFaqItems() : const [];
  }

  Future<Object?> fetchFaqCategories() => _remoteDataSource.getFaqCategories();

  Future<Object?> fetchFaqs() => _remoteDataSource.getFaqs();

  Future<Object?> fetchTopics() => _remoteDataSource.getTopics();

  Future<Object?> createTicket({
    required String topic,
    required String email,
    required String message,
    String? screenshotPath,
  }) => _remoteDataSource.createTicket(
    topic: topic,
    email: email,
    message: message,
    screenshotPath: screenshotPath,
  );

  Future<Object?> getTerms() => _remoteDataSource.getTerms();

  Future<Object?> getPrivacy() => _remoteDataSource.getPrivacy();

  Future<Object?> getAiDisclaimer() => _remoteDataSource.getAiDisclaimer();
}
