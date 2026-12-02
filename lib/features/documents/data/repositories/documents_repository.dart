import '../models/document_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository supplying user PDF documents, folder categories, IRS forms, and fax logs.
class DocumentsRepository {
  DocumentsRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  List<DocumentFileModel> getRecentDocuments() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getRecentDocuments();
  }

  List<DocumentCategoryModel> getCategories() =>
      _mockProvider.getDocumentCategories();

  List<FaxStepItemModel> getFaxSteps() => _mockProvider.getFaxSteps();

  List<IrsFormModel> getIrsForms() => _mockProvider.getIrsForms();

  List<FaxHistoryItemModel> getFaxHistory() => _mockProvider.getFaxHistory();
}
