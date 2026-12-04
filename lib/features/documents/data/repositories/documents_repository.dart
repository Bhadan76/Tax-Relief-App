import '../models/document_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/api_response.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/documents_remote_data_source.dart';

/// Repository supplying user PDF documents, folder categories, IRS forms, and fax logs.
class DocumentsRepository {
  DocumentsRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required DocumentsRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final DocumentsRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;

  List<DocumentFileModel> getRecentDocuments() =>
      _apiClient.allowMockData ? _mockProvider.getRecentDocuments() : const [];

  List<DocumentCategoryModel> getCategories() => _apiClient.allowMockData
      ? _mockProvider.getDocumentCategories()
      : const [];

  List<FaxStepItemModel> getFaxSteps() => _mockProvider.getFaxSteps();

  List<IrsFormModel> getIrsForms() =>
      _apiClient.allowMockData ? _mockProvider.getIrsForms() : const [];

  List<FaxHistoryItemModel> getFaxHistory() => _mockProvider.getFaxHistory();

  Future<Object?> fetchDocuments({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
    int? recent,
  }) async {
    if (_apiClient.allowMockData) return _mockProvider.getRecentDocuments();
    final raw = await _remoteDataSource.getDocuments(
      page: page,
      limit: limit,
      category: category,
      search: search,
      recent: recent,
    );
    return raw;
  }

  Future<Object?> fetchCategories() async {
    if (_apiClient.allowMockData) return _mockProvider.getDocumentCategories();
    return _remoteDataSource.getCategories();
  }

  Future<JsonMap> uploadDocument({
    required String path,
    required String category,
  }) async {
    if (_apiClient.allowMockData) {
      return {'id': 'test_document'};
    }
    final raw = await _remoteDataSource.uploadDocument(
      path: path,
      category: category,
    );
    return requireJsonMap(raw, '/documents');
  }

  Future<JsonMap> getDocument(String documentId) async {
    final raw = await _remoteDataSource.getDocument(documentId);
    return requireJsonMap(raw, '/documents/$documentId');
  }

  Future<Object?> updateDocument({
    required String documentId,
    required String name,
    required String category,
  }) async {
    final raw = await _remoteDataSource.updateDocument(
      documentId: documentId,
      name: name,
      category: category,
    );
    return raw;
  }

  Future<Object?> replaceDocumentFile({
    required String documentId,
    required String path,
    required bool asCopy,
  }) async {
    final raw = await _remoteDataSource.replaceDocumentFile(
      documentId: documentId,
      path: path,
      asCopy: asCopy,
    );
    return raw;
  }

  Future<String> getDocumentUrl(String documentId) async {
    final raw = requireJsonMap(
      await _remoteDataSource.getDocumentUrl(documentId),
      '/documents/$documentId/url',
    );
    return requireJsonString(raw, 'url', '/documents/$documentId/url');
  }

  Future<void> deleteDocument(String documentId) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.deleteDocument(documentId);
  }

  Future<Object?> fetchForms({String? category, String? search}) async {
    if (_apiClient.allowMockData) return _mockProvider.getIrsForms();
    return _remoteDataSource.getForms(category: category, search: search);
  }

  Future<Object?> getForm(String formId) async {
    return _remoteDataSource.getForm(formId);
  }

  Future<void> saveForm({
    required String formId,
    required String category,
  }) async {
    if (_apiClient.allowMockData) return;
    await _remoteDataSource.saveForm(formId: formId, category: category);
  }
}
