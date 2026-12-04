import '../models/subscription_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/api_response.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/subscription_remote_data_source.dart';

/// Repository supplying plan pricing and active subscription management data.
class SubscriptionRepository {
  SubscriptionRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required SubscriptionRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final SubscriptionRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;
  bool get devActionsEnabled => ApiConfig.allowDevelopmentSubscriptionActions;

  Future<List<SubscriptionPlanModel>> getPlans() async {
    if (_apiClient.allowMockData) return _mockProvider.getSubscriptionPlans();
    final raw = await _remoteDataSource.getPlans();
    final list = raw is List
        ? raw
        : _planListFromMap(requireJsonMap(raw, '/plans'));
    return requireJsonList(
      list,
      '/plans',
    ).map(SubscriptionPlanModel.fromJson).toList();
  }

  Future<SubscriptionDetailsModel> getActiveDetails() async {
    if (_apiClient.allowMockData) {
      return _mockProvider.getActiveSubscriptionDetails();
    }
    final raw = await _remoteDataSource.getSubscription();
    if (raw == null) return SubscriptionDetailsModel.empty;
    final data = requireJsonMap(raw, '/subscription');
    final subscription = data['subscription'] ?? data;
    if (subscription == null) return SubscriptionDetailsModel.empty;
    return SubscriptionDetailsModel.fromJson(
      requireJsonMap(subscription, '/subscription data'),
    );
  }

  Object? _planListFromMap(JsonMap data) => data['plans'] ?? data['items'];

  Future<void> restorePurchases() async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.restorePurchases();
  }

  Future<void> activateDevelopmentPlan(String planKey) async {
    if (!ApiConfig.allowDevelopmentSubscriptionActions) {
      throw const ApiException(
        message: 'Development subscription actions are disabled.',
        code: 'DEV_DISABLED',
        statusCode: 403,
      );
    }
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.activateDevelopmentPlan(planKey);
  }

  Future<void> cancelDevelopmentSubscription() async {
    if (!ApiConfig.allowDevelopmentSubscriptionActions) {
      throw const ApiException(
        message: 'Development subscription actions are disabled.',
        code: 'DEV_DISABLED',
        statusCode: 403,
      );
    }
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.cancelDevelopmentSubscription();
  }
}
