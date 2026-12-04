import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class DocumentsRemoteDataSource {
  const DocumentsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> getCategories() async {
    final response = await _apiClient.get('documents/categories');
    return response.data;
  }

  Future<Object?> getDocuments({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
    int? recent,
  }) async {
    final response = await _apiClient.get(
      'documents',
      queryParameters: {
        'page': page,
        'limit': limit,
        'category': ?category,
        'search': ?(search != null && search.isNotEmpty ? search : null),
        'recent': ?recent,
      },
    );
    return response.data;
  }

  Future<Object?> uploadDocument({
    required String path,
    required String category,
  }) async {
    final form = FormData.fromMap({
      'file': await MultipartFile.fromFile(path),
      'category': category,
    });
    final response = await _apiClient.post('documents', data: form);
    return response.data;
  }

  Future<Object?> getDocument(String documentId) async {
    final response = await _apiClient.get(
      'documents/${Uri.encodeComponent(documentId)}',
    );
    return response.data;
  }

  Future<Object?> updateDocument({
    required String documentId,
    required String name,
    required String category,
  }) async {
    final response = await _apiClient.patch(
      'documents/${Uri.encodeComponent(documentId)}',
      data: {'name': name, 'category': category},
    );
    return response.data;
  }

  Future<Object?> replaceDocumentFile({
    required String documentId,
    required String path,
    required bool asCopy,
  }) async {
    final form = FormData.fromMap({
      'file': await MultipartFile.fromFile(path),
      'asCopy': asCopy ? 'true' : 'false',
    });
    final response = await _apiClient.put(
      'documents/${Uri.encodeComponent(documentId)}/file',
      data: form,
    );
    return response.data;
  }

  Future<Object?> getDocumentUrl(String documentId) async {
    final response = await _apiClient.get(
      'documents/${Uri.encodeComponent(documentId)}/url',
    );
    return response.data;
  }

  Future<void> deleteDocument(String documentId) async {
    await _apiClient.delete('documents/${Uri.encodeComponent(documentId)}');
  }

  Future<Object?> getForms({String? category, String? search}) async {
    final response = await _apiClient.get(
      'forms',
      queryParameters: {
        'category': ?category,
        'search': ?(search != null && search.isNotEmpty ? search : null),
      },
    );
    return response.data;
  }

  Future<Object?> getForm(String formId) async {
    final response = await _apiClient.get(
      'forms/${Uri.encodeComponent(formId)}',
    );
    return response.data;
  }

  Future<void> saveForm({
    required String formId,
    required String category,
  }) async {
    await _apiClient.post(
      'forms/${Uri.encodeComponent(formId)}/save',
      data: {'category': category},
    );
  }
}
