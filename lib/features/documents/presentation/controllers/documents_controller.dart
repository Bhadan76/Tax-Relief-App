import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/network/api_exception.dart';
import '../../data/models/document_models.dart';
import '../../data/repositories/documents_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../widgets/document_action_sheets.dart';

/// MVC controller driving My Documents / IRS Forms, Folders, Details, and PDF Editor.
class DocumentsController extends GetxController {
  DocumentsController({required DocumentsRepository repository})
    : _repository = repository;

  final DocumentsRepository _repository;

  final TextEditingController searchController = TextEditingController();
  final TextEditingController folderSearchController = TextEditingController();
  final TextEditingController irsFormSearchController = TextEditingController();

  final RxBool isIrsFormsSelected = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool showEmptyPreview = false.obs;
  final RxBool responseMappingPending = false.obs;
  final RxString apiError = ''.obs;
  final RxString categorySearchQuery = ''.obs;
  final RxString folderQuery = ''.obs;
  final RxString irsFormQuery = ''.obs;
  final RxString selectedIrsCategory = 'Popular'.obs;
  final RxString activeIrsFormId = 'irs_1040'.obs;
  final Rx<DocumentCategoryModel?> activeCategory = Rx<DocumentCategoryModel?>(
    null,
  );

  final RxString activeEditorTool = 'Text'.obs;
  final RxString editorAnnotation = 'Keira Nkosi · Tax year 2026'.obs;
  final RxBool editorHasHighlight = true.obs;
  final RxBool editorHasSignature = true.obs;

  final RxList<DocumentFileModel> allDocuments = <DocumentFileModel>[].obs;
  final RxList<IrsFormModel> irsForms = <IrsFormModel>[].obs;
  final RxList<DocumentCategoryModel> categories =
      <DocumentCategoryModel>[].obs;

  static const IrsFormModel _emptyForm = IrsFormModel(
    id: '',
    shortBadge: '',
    formTitle: '',
    subtitle: '',
    category: '',
    pagesCount: 0,
    revision: '',
    sizeLabel: '',
    description: '',
  );

  static const List<String> irsFormCategories = [
    'Popular',
    'Individual',
    'Business',
    'Payments',
  ];

  @override
  void onInit() {
    super.onInit();
    if (_repository.isMockMode) {
      allDocuments.assignAll(_repository.getRecentDocuments());
      categories.assignAll(_repository.getCategories());
      irsForms.assignAll(_repository.getIrsForms());
      if (categories.isNotEmpty) activeCategory.value = categories.first;
    } else {
      unawaited(loadRemoteData());
    }
  }

  Future<void> loadRemoteData() async {
    if (_repository.isMockMode || isLoading.value) return;
    isLoading.value = true;
    apiError.value = '';
    responseMappingPending.value = false;
    try {
      await Future.wait<Object?>([
        _repository.fetchCategories(),
        _repository.fetchDocuments(page: 1, limit: 20),
        _repository.fetchForms(),
      ]);
      responseMappingPending.value = true;
      apiError.value =
          'The API responded, but the collection has no response examples for displaying documents, categories, or forms.';
    } on ApiException catch (error) {
      apiError.value = error.message;
    } finally {
      isLoading.value = false;
    }
  }

  List<DocumentFileModel> get visibleDocuments {
    if (showEmptyPreview.value) return const [];
    final isIrs = isIrsFormsSelected.value;
    return allDocuments.where((doc) => doc.isIrsForm == isIrs).toList();
  }

  List<DocumentCategoryModel> get filteredCategories {
    final q = categorySearchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return categories.toList();
    return categories
        .where(
          (c) =>
              c.title.toLowerCase().contains(q) ||
              c.subtitle.toLowerCase().contains(q),
        )
        .toList();
  }

  List<DocumentFileModel> get folderDocuments {
    final q = folderQuery.value.trim().toLowerCase();
    final userDocs = allDocuments.where((d) => !d.isIrsForm);
    if (q.isEmpty) return userDocs.toList();
    return userDocs.where((d) => d.name.toLowerCase().contains(q)).toList();
  }

  List<IrsFormModel> get filteredIrsForms {
    final cat = selectedIrsCategory.value;
    final q = irsFormQuery.value.trim().toLowerCase();
    return irsForms.where((form) {
      if (cat != 'Popular' && form.category != cat) return false;
      if (q.isEmpty) return true;
      return form.formTitle.toLowerCase().contains(q) ||
          form.subtitle.toLowerCase().contains(q) ||
          form.shortBadge.toLowerCase().contains(q);
    }).toList();
  }

  IrsFormModel get activeIrsForm {
    return irsForms.firstWhere(
      (f) => f.id == activeIrsFormId.value,
      orElse: () => irsForms.isEmpty ? _emptyForm : irsForms.first,
    );
  }

  void setTab({required bool isIrsForms}) {
    isIrsFormsSelected.value = isIrsForms;
  }

  void toggleEmptyPreview() => showEmptyPreview.value = !showEmptyPreview.value;

  void updateCategorySearch(String query) => categorySearchQuery.value = query;

  void updateFolderSearch(String query) => folderQuery.value = query;

  void updateIrsFormSearch(String query) => irsFormQuery.value = query;

  void selectIrsCategory(String cat) => selectedIrsCategory.value = cat;

  void openSendFax() => Get.toNamed<void>(Routes.sendFax);

  void openCategories() {
    if (isIrsFormsSelected.value) {
      Get.toNamed<void>(Routes.irsFormsBrowse);
      return;
    }
    Get.toNamed<void>(Routes.documentCategories);
  }

  void openFolderCategory(DocumentCategoryModel category) {
    activeCategory.value = category;
    folderQuery.value = '';
    folderSearchController.clear();
    Get.toNamed<void>(Routes.folderPdfs);
  }

  void openIrsFormsBrowse() => Get.toNamed<void>(Routes.irsFormsBrowse);

  void openIrsFormDetails(IrsFormModel form) {
    activeIrsFormId.value = form.id;
    if (!_repository.isMockMode) unawaited(_loadFormDetails(form.id));
    Get.toNamed<void>(Routes.irsFormDetails);
  }

  Future<void> _loadFormDetails(String formId) async {
    try {
      await _repository.getForm(formId);
      responseMappingPending.value = true;
      apiError.value =
          'The IRS form detail response fields are not documented in the collection.';
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> downloadIrsForm(String formId) async {
    final idx = irsForms.indexWhere((f) => f.id == formId);
    if (idx == -1 && _repository.isMockMode) return;
    if (!_repository.isMockMode) {
      try {
        await _repository.saveForm(formId: formId, category: 'other');
        Get.snackbar(
          'Form Saved',
          'The form was saved to your documents.',
          snackPosition: SnackPosition.BOTTOM,
        );
      } on ApiException catch (error) {
        _showApiError(error);
      }
      return;
    }
    final form = irsForms[idx];
    irsForms[idx] = form.copyWith(isDownloaded: true);
    Get.snackbar(
      'Form Downloaded',
      '${form.formTitle} saved for offline viewing.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void openUploadDocumentSheet() {
    Get.bottomSheet<void>(
      UploadDocumentSheet(
        onUploadSelected: (mode) {
          if (_repository.isMockMode) {
            uploadSampleDocument();
            Get.bottomSheet<void>(
              UploadSuccessSheet(onUploadAnother: openUploadDocumentSheet),
              isScrollControlled: true,
            );
          } else {
            unawaited(_pickAndUploadDocument(mode));
          }
        },
      ),
      isScrollControlled: true,
    );
  }

  Future<void> _pickAndUploadDocument(String mode) async {
    final extensions = mode == 'pdf'
        ? const ['pdf']
        : const ['jpg', 'jpeg', 'png'];
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: extensions,
      );
      if (file == null) return;
      final path = file.path;
      if (path == null) {
        _showMessage('Upload', 'Unable to access the selected file.');
        return;
      }
      final fileSize = await file.length();
      if (fileSize != null && fileSize > 25 * 1024 * 1024) {
        _showMessage('Upload', 'Choose a file that is 25 MB or smaller.');
        return;
      }
      await _repository.uploadDocument(path: path, category: 'other');
      responseMappingPending.value = true;
      apiError.value =
          'Upload succeeded, but the collection does not document the response fields needed to refresh the file list.';
      Get.bottomSheet<void>(
        UploadSuccessSheet(onUploadAnother: openUploadDocumentSheet),
        isScrollControlled: true,
      );
    } on PlatformException catch (error) {
      _showMessage('Upload', error.message ?? 'Unable to select the file.');
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void uploadSampleDocument() {
    showEmptyPreview.value = false;
    final count = allDocuments.where((d) => !d.isIrsForm).length + 1;
    allDocuments.insert(
      0,
      DocumentFileModel(
        id: 'doc_${DateTime.now().microsecondsSinceEpoch}',
        name: 'Tax_Document_$count.pdf',
        timestamp: 'Just now',
        category: activeCategory.value?.title ?? 'Income Documents',
      ),
    );
    Get.snackbar(
      'Document Added',
      'Tax_Document_$count.pdf saved to My Documents.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void handleDocumentAction(DocumentFileModel doc, String action) {
    switch (action) {
      case 'download':
        unawaited(_openDocumentUrl(doc));
      case 'preview':
        if (_repository.isMockMode) {
          Get.toNamed<void>(Routes.pdfEditor);
        } else {
          unawaited(_openDocumentUrl(doc));
        }
      case 'rename':
        _promptRenameDialog(doc);
      case 'delete':
        Get.bottomSheet<void>(
          DeleteDocumentSheet(
            onConfirmDelete: () => unawaited(_deleteDocument(doc)),
          ),
          isScrollControlled: true,
        );
    }
  }

  Future<void> _openDocumentUrl(DocumentFileModel doc) async {
    try {
      await _repository.getDocument(doc.id);
      final url = await _repository.getDocumentUrl(doc.id);
      if (!await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      )) {
        _showMessage('Document', 'Unable to open the temporary file link.');
      }
    } on ApiException catch (error) {
      _showApiError(error);
    } on FormatException {
      _showMessage('Document', 'The server returned an invalid file URL.');
    }
  }

  Future<void> _deleteDocument(DocumentFileModel doc) async {
    try {
      await _repository.deleteDocument(doc.id);
      allDocuments.removeWhere((item) => item.id == doc.id);
      _showMessage('Deleted', '${doc.name} removed from recent uploads.');
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> _renameDocument(DocumentFileModel doc, String nextName) async {
    if (_repository.isMockMode) {
      final index = allDocuments.indexWhere((item) => item.id == doc.id);
      if (index != -1) allDocuments[index] = doc.copyWith(name: nextName);
      return;
    }
    try {
      await _repository.updateDocument(
        documentId: doc.id,
        name: nextName,
        category: doc.category,
      );
      final index = allDocuments.indexWhere((item) => item.id == doc.id);
      if (index != -1) allDocuments[index] = doc.copyWith(name: nextName);
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void _showApiError(ApiException error) {
    apiError.value = error.message;
    _showMessage('Documents', error.message);
  }

  void _showMessage(String title, String message) {
    Get.snackbar(title, message, snackPosition: SnackPosition.BOTTOM);
  }

  void selectEditorTool(String tool) {
    activeEditorTool.value = tool;
    switch (tool) {
      case 'Highlight':
        editorHasHighlight.value = !editorHasHighlight.value;
      case 'Sign':
        editorHasSignature.value = !editorHasSignature.value;
      case 'Undo':
        editorHasHighlight.value = false;
        editorHasSignature.value = false;
      case 'Share':
        Get.snackbar(
          'Share PDF',
          'Preparing annotated PDF for export...',
          snackPosition: SnackPosition.BOTTOM,
        );
      case 'Text':
        _promptAnnotationDialog();
    }
  }

  void _promptAnnotationDialog() {
    Get.dialog<void>(
      _DocumentTextPromptDialog(
        title: 'Edit Text Box',
        initialValue: editorAnnotation.value,
        confirmLabel: 'Apply',
        onConfirm: (nextText) {
          if (nextText.isNotEmpty) {
            editorAnnotation.value = nextText;
          }
        },
      ),
    );
  }

  void savePdfCopy() {
    Get.snackbar(
      'Copy Saved',
      'Annotated Form 4868 saved to your Documents vault.',
      snackPosition: SnackPosition.BOTTOM,
    );
    Get.back<void>();
  }

  void _promptRenameDialog(DocumentFileModel doc) {
    Get.dialog<void>(
      _DocumentTextPromptDialog(
        title: 'Rename Document',
        initialValue: doc.name,
        hintText: 'Enter file name',
        confirmLabel: 'Save',
        onConfirm: (nextName) {
          if (nextName.isNotEmpty) unawaited(_renameDocument(doc, nextName));
        },
      ),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    folderSearchController.dispose();
    irsFormSearchController.dispose();
    super.onClose();
  }
}

class _DocumentTextPromptDialog extends StatefulWidget {
  const _DocumentTextPromptDialog({
    required this.title,
    required this.initialValue,
    required this.confirmLabel,
    required this.onConfirm,
    this.hintText,
  });

  final String title;
  final String initialValue;
  final String confirmLabel;
  final ValueChanged<String> onConfirm;
  final String? hintText;

  @override
  State<_DocumentTextPromptDialog> createState() =>
      _DocumentTextPromptDialogState();
}

class _DocumentTextPromptDialogState extends State<_DocumentTextPromptDialog> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _textController,
        decoration: widget.hintText != null
            ? InputDecoration(hintText: widget.hintText)
            : null,
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back<void>(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            widget.onConfirm(_textController.text.trim());
            Get.back<void>();
          },
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
