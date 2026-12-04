import '../../../../core/network/api_client.dart';

class ArticlesRemoteDataSource {
  const ArticlesRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> getCategories() async =>
      (await _apiClient.get('articles/categories')).data;

  Future<Object?> getArticles({int page = 1, int limit = 20}) async {
    final response = await _apiClient.get(
      'articles',
      queryParameters: {'page': page, 'limit': limit},
    );
    return response.data;
  }

  Future<Object?> getArticle(String articleId) async =>
      (await _apiClient.get('articles/${Uri.encodeComponent(articleId)}')).data;

  Future<Object?> toggleSaved(String articleId) async => (await _apiClient.post(
    'articles/${Uri.encodeComponent(articleId)}/save',
  )).data;
}
