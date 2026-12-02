import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../documents/data/models/document_models.dart';
import '../../../documents/data/repositories/documents_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// MVC controller orchestrating complete Send a Fax wizard, retry, details, and history.
class FaxController extends GetxController {
  FaxController({required DocumentsRepository repository})
    : _repository = repository;

  final DocumentsRepository _repository;

  final TextEditingController docSearchController = TextEditingController();
  final TextEditingController recipientNameController = TextEditingController();
  final TextEditingController faxNumberController = TextEditingController();
  final TextEditingController additionalNoteController =
      TextEditingController();

  late final List<FaxStepItemModel> steps;
  late final List<DocumentFileModel> allDocuments;

  final RxList<FaxHistoryItemModel> historyItems = <FaxHistoryItemModel>[].obs;
  final RxBool isIrsFormsTab = false.obs;
  final RxString docSearchQuery = ''.obs;
  final RxString selectedCategoryFilter = 'All Categories'.obs;
  final RxString selectedDocumentId = 'doc_1'.obs;
  final RxDouble sendingProgress = 0.65.obs;
  final RxString selectedHistoryFilter = 'All'.obs;
  final RxString selectedHistoryId = 'fax_3'.obs;

  static const List<String> historyFilters = [
    'All',
    'Sending',
    'Delivered',
    'Failed',
  ];

  static const List<String> categoryOptions = [
    'All Categories',
    'Income Documents',
    'Tax Returns',
    'IRS Forms',
  ];

  @override
  void onInit() {
    super.onInit();
    steps = _repository.getFaxSteps();
    allDocuments = _repository.getRecentDocuments();
    historyItems.assignAll(_repository.getFaxHistory());
  }

  DocumentFileModel get selectedDocument {
    return allDocuments.firstWhere(
      (d) => d.id == selectedDocumentId.value,
      orElse: () => allDocuments.first,
    );
  }

  List<DocumentFileModel> get selectableDocuments {
    final isIrs = isIrsFormsTab.value;
    final q = docSearchQuery.value.trim().toLowerCase();
    final cat = selectedCategoryFilter.value;

    return allDocuments.where((doc) {
      if (doc.isIrsForm != isIrs) return false;
      if (cat != 'All Categories' && doc.category != cat) return false;
      if (q.isEmpty) return true;
      return doc.name.toLowerCase().contains(q);
    }).toList();
  }

  List<FaxHistoryItemModel> get filteredHistory {
    final filter = selectedHistoryFilter.value;
    if (filter == 'All') return historyItems;
    return historyItems.where((item) {
      return switch (filter) {
        'Sending' => item.status == FaxTransmissionStatus.sending,
        'Delivered' => item.status == FaxTransmissionStatus.delivered,
        'Failed' => item.status == FaxTransmissionStatus.failed,
        _ => true,
      };
    }).toList();
  }

  FaxHistoryItemModel get activeHistoryItem {
    return historyItems.firstWhere(
      (h) => h.id == selectedHistoryId.value,
      orElse: () => historyItems.first,
    );
  }

  void setHistoryFilter(String filter) {
    selectedHistoryFilter.value = filter;
  }

  void setDocTab({required bool isIrsForms}) {
    isIrsFormsTab.value = isIrsForms;
    final firstMatch = selectableDocuments;
    if (firstMatch.isNotEmpty) {
      selectedDocumentId.value = firstMatch.first.id;
    }
  }

  void selectDocument(String docId) {
    selectedDocumentId.value = docId;
  }

  void updateDocSearch(String q) => docSearchQuery.value = q;

  void selectCategoryFilter(String? value) {
    if (value != null) selectedCategoryFilter.value = value;
  }

  void openStep(FaxStepItemModel step) {
    switch (step.id) {
      case 'fax_step_1':
        Get.toNamed<void>(Routes.faxSelectDocument);
      case 'fax_step_2':
        Get.toNamed<void>(Routes.faxPreviewEdit);
      case 'fax_step_3':
        Get.toNamed<void>(Routes.faxAddDetails);
      case 'fax_step_4':
        Get.toNamed<void>(Routes.faxSending);
      default:
        Get.toNamed<void>(Routes.faxSelectDocument);
    }
  }

  void startSendingFax() {
    Get.toNamed<void>(Routes.faxSelectDocument);
  }

  void continueFromSelectDocument() {
    Get.toNamed<void>(Routes.faxPreviewEdit);
  }

  void continueFromPreview() {
    Get.toNamed<void>(Routes.faxAddDetails);
  }

  void submitFaxDetails() {
    final recipient = recipientNameController.text.trim().isEmpty
        ? 'IRS Tax Center'
        : recipientNameController.text.trim();
    final faxNum = faxNumberController.text.trim().isEmpty
        ? '1-855-215-1627'
        : faxNumberController.text.trim();

    final newItem = FaxHistoryItemModel(
      id: 'fax_${DateTime.now().microsecondsSinceEpoch}',
      documentTitle: selectedDocument.name,
      recipientLabel: 'To $recipient',
      recipientShort: recipient,
      faxNumber: faxNum,
      timestamp: 'Apr 15, 2026 · 10:24 AM',
      pagesCount: 4,
      confirmationId: 'FX-${DateTime.now().millisecond}21-ZQ',
      status: FaxTransmissionStatus.delivered,
    );
    historyItems.insert(0, newItem);
    selectedHistoryId.value = newItem.id;
    sendingProgress.value = 0.65;
    Get.toNamed<void>(Routes.faxSending);
  }

  void completeSendingSuccess() {
    Get.offNamed<void>(Routes.faxSent);
  }

  void triggerFailedSimulation() {
    Get.offNamed<void>(Routes.faxFailedRetry);
  }

  void retryFailedFax() {
    sendingProgress.value = 0.65;
    Get.offNamed<void>(Routes.faxSending);
  }

  void openFaxHistory() {
    Get.toNamed<void>(Routes.faxHistory);
  }

  void openHistoryEntry(FaxHistoryItemModel item) {
    selectedHistoryId.value = item.id;
    switch (item.status) {
      case FaxTransmissionStatus.failed:
        Get.toNamed<void>(Routes.faxFailedRetry);
      case FaxTransmissionStatus.sending:
        Get.toNamed<void>(Routes.faxSending);
      case FaxTransmissionStatus.delivered:
        Get.toNamed<void>(Routes.faxDetails);
    }
  }

  @override
  void onClose() {
    docSearchController.dispose();
    recipientNameController.dispose();
    faxNumberController.dispose();
    additionalNoteController.dispose();
    super.onClose();
  }
}
