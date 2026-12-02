import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
  final RxBool showEmptyPreview = false.obs;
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
  late final List<DocumentCategoryModel> categories;

  static const List<String> irsFormCategories = [
    'Popular',
    'Individual',
    'Business',
    'Payments',
  ];

  @override
  void onInit() {
    super.onInit();
    allDocuments.assignAll(_repository.getRecentDocuments());
    categories = _repository.getCategories();
    irsForms.assignAll(_repository.getIrsForms());
    activeCategory.value = categories.first;
  }

  List<DocumentFileModel> get visibleDocuments {
    if (showEmptyPreview.value) return const [];
    final isIrs = isIrsFormsSelected.value;
    return allDocuments.where((doc) => doc.isIrsForm == isIrs).toList();
  }

  List<DocumentCategoryModel> get filteredCategories {
    final q = categorySearchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return categories;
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
      orElse: () => irsForms.first,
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
    Get.toNamed<void>(Routes.irsFormDetails);
  }

  void downloadIrsForm(String formId) {
    final idx = irsForms.indexWhere((f) => f.id == formId);
    if (idx == -1) return;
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
        onUploadSelected: (_) {
          uploadSampleDocument();
          Get.bottomSheet<void>(
            UploadSuccessSheet(onUploadAnother: openUploadDocumentSheet),
            isScrollControlled: true,
          );
        },
      ),
      isScrollControlled: true,
    );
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
        Get.snackbar(
          'Downloading',
          '${doc.name} queued for offline download.',
          snackPosition: SnackPosition.BOTTOM,
        );
      case 'preview':
        Get.toNamed<void>(Routes.pdfEditor);
      case 'rename':
        _promptRenameDialog(doc);
      case 'delete':
        Get.bottomSheet<void>(
          DeleteDocumentSheet(
            onConfirmDelete: () {
              allDocuments.removeWhere((item) => item.id == doc.id);
              Get.snackbar(
                'Deleted',
                '${doc.name} removed from recent uploads.',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
          isScrollControlled: true,
        );
    }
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
          if (nextName.isNotEmpty) {
            final idx = allDocuments.indexWhere((d) => d.id == doc.id);
            if (idx != -1) {
              allDocuments[idx] = doc.copyWith(name: nextName);
            }
          }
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
