import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/network/api_exception.dart';
import '../../../documents/data/models/document_models.dart';
import '../../../documents/data/repositories/documents_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../../data/repositories/fax_repository.dart';

/// MVC controller orchestrating complete Send a Fax wizard, retry, details, and history.
class FaxController extends GetxController {
  FaxController({
    required DocumentsRepository repository,
    required FaxRepository faxRepository,
  }) : _repository = repository,
       _faxRepository = faxRepository;

  final DocumentsRepository _repository;
  final FaxRepository _faxRepository;

  final TextEditingController docSearchController = TextEditingController();
  final TextEditingController recipientNameController = TextEditingController();
  final TextEditingController faxNumberController = TextEditingController();
  final TextEditingController additionalNoteController =
      TextEditingController();

  late final List<FaxStepItemModel> steps;
  late final List<DocumentFileModel> allDocuments;

  final RxList<FaxHistoryItemModel> historyItems = <FaxHistoryItemModel>[].obs;
  final RxString apiError = ''.obs;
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

  static const DocumentFileModel _emptyDocument = DocumentFileModel(
    id: '',
    name: '',
    timestamp: '',
    category: '',
  );
  static const FaxHistoryItemModel _emptyFax = FaxHistoryItemModel(
    id: '',
    documentTitle: '',
    recipientLabel: '',
    recipientShort: '',
    faxNumber: '',
    timestamp: '',
    pagesCount: 0,
    confirmationId: '',
    status: FaxTransmissionStatus.failed,
  );

  @override
  void onInit() {
    super.onInit();
    steps = _repository.getFaxSteps();
    allDocuments = _faxRepository.isMockMode
        ? _repository.getRecentDocuments()
        : const [];
    if (_faxRepository.isMockMode) {
      historyItems.assignAll(_repository.getFaxHistory());
    } else {
      unawaited(_loadFaxes());
    }
  }

  Future<void> _loadFaxes() async {
    try {
      await _faxRepository.getFaxes();
      apiError.value =
          'Fax history was received, but its response fields are not documented in the collection.';
    } on ApiException catch (error) {
      apiError.value = error.message;
      Get.snackbar('Fax', error.message, snackPosition: SnackPosition.BOTTOM);
    }
  }

  DocumentFileModel get selectedDocument {
    return allDocuments.firstWhere(
      (d) => d.id == selectedDocumentId.value,
      orElse: () => allDocuments.isEmpty ? _emptyDocument : allDocuments.first,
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
      orElse: () => historyItems.isEmpty ? _emptyFax : historyItems.first,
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

  Future<void> submitFaxDetails() async {
    final recipient = recipientNameController.text.trim();
    final faxNum = faxNumberController.text.trim();
    if (!_faxRepository.isMockMode) {
      if (selectedDocument.id.isEmpty || recipient.isEmpty || faxNum.isEmpty) {
        Get.snackbar(
          'Fax details required',
          'Select a document and enter the recipient name and fax number.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      try {
        await _faxRepository.sendFax(
          documentId: selectedDocument.id,
          recipientName: recipient,
          faxNumber: faxNum,
          note: additionalNoteController.text.trim(),
        );
        Get.toNamed<void>(Routes.faxSending);
      } on ApiException catch (error) {
        apiError.value = error.message;
        Get.snackbar('Fax', error.message, snackPosition: SnackPosition.BOTTOM);
      }
      return;
    }
    final mockRecipient = recipient.isEmpty ? 'IRS Tax Center' : recipient;
    final mockFaxNum = faxNum.isEmpty ? '1-855-215-1627' : faxNum;

    final newItem = FaxHistoryItemModel(
      id: 'fax_${DateTime.now().microsecondsSinceEpoch}',
      documentTitle: selectedDocument.name,
      recipientLabel: 'To $mockRecipient',
      recipientShort: mockRecipient,
      faxNumber: mockFaxNum,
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

  Future<void> retryFailedFax() async {
    if (!_faxRepository.isMockMode) {
      final item = activeHistoryItem;
      if (item.id.isEmpty || item.faxNumber.isEmpty) return;
      try {
        await _faxRepository.retryFax(
          faxId: item.id,
          faxNumber: item.faxNumber,
        );
        await _loadFaxes();
      } on ApiException catch (error) {
        apiError.value = error.message;
        Get.snackbar('Fax', error.message, snackPosition: SnackPosition.BOTTOM);
      }
      return;
    }
    sendingProgress.value = 0.65;
    Get.offNamed<void>(Routes.faxSending);
  }

  void openFaxHistory() {
    Get.toNamed<void>(Routes.faxHistory);
  }

  void openHistoryEntry(FaxHistoryItemModel item) {
    selectedHistoryId.value = item.id;
    if (!_faxRepository.isMockMode && item.id.isNotEmpty) {
      unawaited(_loadFaxDetails(item.id));
    }
    switch (item.status) {
      case FaxTransmissionStatus.failed:
        Get.toNamed<void>(Routes.faxFailedRetry);
      case FaxTransmissionStatus.sending:
        Get.toNamed<void>(Routes.faxSending);
      case FaxTransmissionStatus.delivered:
        Get.toNamed<void>(Routes.faxDetails);
    }
  }

  Future<void> _loadFaxDetails(String faxId) async {
    try {
      await _faxRepository.getFax(faxId);
      apiError.value =
          'Fax detail response fields are not documented in the collection.';
    } on ApiException catch (error) {
      apiError.value = error.message;
      Get.snackbar('Fax', error.message, snackPosition: SnackPosition.BOTTOM);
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
