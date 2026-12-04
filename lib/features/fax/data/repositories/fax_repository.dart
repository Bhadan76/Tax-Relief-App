import '../../../../core/network/api_client.dart';
import '../datasources/fax_remote_data_source.dart';

class FaxRepository {
  const FaxRepository({
    required ApiClient apiClient,
    required FaxRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final FaxRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;

  Future<Object?> sendFax({
    required String documentId,
    required String recipientName,
    required String faxNumber,
    String? note,
  }) => _remoteDataSource.sendFax(
    documentId: documentId,
    recipientName: recipientName,
    faxNumber: faxNumber,
    note: note,
  );

  Future<Object?> getFaxes({
    String status = 'all',
    int page = 1,
    int limit = 20,
  }) => _remoteDataSource.getFaxes(status: status, page: page, limit: limit);

  Future<Object?> getFax(String faxId) => _remoteDataSource.getFax(faxId);

  Future<Object?> retryFax({
    required String faxId,
    required String faxNumber,
  }) => _remoteDataSource.retryFax(faxId: faxId, faxNumber: faxNumber);
}
