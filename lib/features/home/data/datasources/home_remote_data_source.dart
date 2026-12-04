import '../../../../core/network/api_client.dart';

class HomeRemoteDataSource {
  const HomeRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> getHome() async {
    final response = await _apiClient.get('home');
    return response.data;
  }
}
