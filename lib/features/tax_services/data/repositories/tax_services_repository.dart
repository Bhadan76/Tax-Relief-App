import '../models/tax_service_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/tax_services_remote_data_source.dart';

/// Repository supplying IRS office locators and State Tax Agency directories.
class TaxServicesRepository {
  TaxServicesRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required TaxServicesRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final TaxServicesRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;

  List<IrsOfficeModel> getNearbyIrsOffices() {
    return _apiClient.allowMockData ? _mockProvider.getIrsOffices() : const [];
  }

  List<StateAgencyModel> getStateAgencies() {
    return _apiClient.allowMockData
        ? _mockProvider.getStateAgencies()
        : const [];
  }

  Future<Object?> getIrsInfo() => _remoteDataSource.getIrsInfo();

  Future<Object?> getStates() => _remoteDataSource.getStates();

  Future<Object?> getState(String stateCode) =>
      _remoteDataSource.getState(stateCode);

  Future<Object?> getOffices({
    required double latitude,
    required double longitude,
  }) => _remoteDataSource.getOffices(latitude: latitude, longitude: longitude);

  Future<Object?> getOffice(String officeId) =>
      _remoteDataSource.getOffice(officeId);
}
