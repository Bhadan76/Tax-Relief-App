import '../models/tax_service_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository supplying IRS office locators and State Tax Agency directories.
class TaxServicesRepository {
  TaxServicesRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  List<IrsOfficeModel> getNearbyIrsOffices() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getIrsOffices();
  }

  List<StateAgencyModel> getStateAgencies() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getStateAgencies();
  }
}
