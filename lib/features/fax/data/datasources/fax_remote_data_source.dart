import '../../../../core/network/api_client.dart';

class FaxRemoteDataSource {
  const FaxRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> sendFax({
    required String documentId,
    required String recipientName,
    required String faxNumber,
    String? note,
  }) async {
    final response = await _apiClient.post(
      'faxes',
      data: {
        'documentId': documentId,
        'recipientName': recipientName,
        'faxNumber': faxNumber,
        if (note != null && note.isNotEmpty) 'note': note,
      },
    );
    return response.data;
  }

  Future<Object?> getFaxes({
    String status = 'all',
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      'faxes',
      queryParameters: {'status': status, 'page': page, 'limit': limit},
    );
    return response.data;
  }

  Future<Object?> getFax(String faxId) async =>
      (await _apiClient.get('faxes/${Uri.encodeComponent(faxId)}')).data;

  Future<Object?> retryFax({
    required String faxId,
    required String faxNumber,
  }) async {
    final response = await _apiClient.post(
      'faxes/${Uri.encodeComponent(faxId)}/retry',
      data: {'faxNumber': faxNumber},
    );
    return response.data;
  }
}
