import '../models/subscription_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository supplying plan pricing and active subscription management data.
class SubscriptionRepository {
  SubscriptionRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  List<SubscriptionPlanModel> getPlans() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getSubscriptionPlans();
  }

  SubscriptionDetailsModel getActiveDetails() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getActiveSubscriptionDetails();
  }
}
