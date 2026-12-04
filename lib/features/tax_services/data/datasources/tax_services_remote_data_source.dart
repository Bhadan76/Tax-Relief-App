import '../../../../core/network/api_client.dart';

class TaxServicesRemoteDataSource {
  const TaxServicesRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> getIrsInfo() async => (await _apiClient.get('tax/irs')).data;

  Future<Object?> getStates() async =>
      (await _apiClient.get('tax/states')).data;

  Future<Object?> getState(String stateCode) async => (await _apiClient.get(
    'tax/states/${Uri.encodeComponent(stateCode)}',
  )).data;

  Future<Object?> getOffices({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _apiClient.get(
      'tax/offices',
      queryParameters: {'lat': latitude, 'lng': longitude},
    );
    return response.data;
  }

  Future<Object?> getOffice(String officeId) async => (await _apiClient.get(
    'tax/offices/${Uri.encodeComponent(officeId)}',
  )).data;
}
