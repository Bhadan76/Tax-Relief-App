/// Domain model for uploaded PDFs and official IRS forms.
class DocumentFileModel {
  const DocumentFileModel({
    required this.id,
    required this.name,
    required this.timestamp,
    required this.category,
    this.isIrsForm = false,
  });

  final String id;
  final String name;
  final String timestamp;
  final String category;
  final bool isIrsForm;

  DocumentFileModel copyWith({String? name, String? category}) {
    return DocumentFileModel(
      id: id,
      name: name ?? this.name,
      timestamp: timestamp,
      category: category ?? this.category,
      isIrsForm: isIrsForm,
    );
  }
}

/// Folder category model.
class DocumentCategoryModel {
  const DocumentCategoryModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.fileCountLabel,
  });

  final String id;
  final String title;
  final String subtitle;
  final String fileCountLabel;
}

/// Send Fax workflow overview step item.
class FaxStepItemModel {
  const FaxStepItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
  });

  final String id;
  final String title;
  final String subtitle;
  final String iconAsset;
}

/// Official IRS Form directory entry.
class IrsFormModel {
  const IrsFormModel({
    required this.id,
    required this.shortBadge,
    required this.formTitle,
    required this.subtitle,
    required this.category,
    required this.pagesCount,
    required this.revision,
    required this.sizeLabel,
    required this.description,
    this.isDownloaded = false,
  });

  final String id;
  final String shortBadge;
  final String formTitle;
  final String subtitle;
  final String category;
  final int pagesCount;
  final String revision;
  final String sizeLabel;
  final String description;
  final bool isDownloaded;

  IrsFormModel copyWith({bool? isDownloaded}) {
    return IrsFormModel(
      id: id,
      shortBadge: shortBadge,
      formTitle: formTitle,
      subtitle: subtitle,
      category: category,
      pagesCount: pagesCount,
      revision: revision,
      sizeLabel: sizeLabel,
      description: description,
      isDownloaded: isDownloaded ?? this.isDownloaded,
    );
  }
}

/// Transmission status for fax history entries.
enum FaxTransmissionStatus { failed, sending, delivered }

/// Sent/failed/in-progress fax log entry.
class FaxHistoryItemModel {
  const FaxHistoryItemModel({
    required this.id,
    required this.documentTitle,
    required this.recipientLabel,
    required this.recipientShort,
    required this.faxNumber,
    required this.timestamp,
    required this.pagesCount,
    required this.confirmationId,
    required this.status,
  });

  final String id;
  final String documentTitle;
  final String recipientLabel;
  final String recipientShort;
  final String faxNumber;
  final String timestamp;
  final int pagesCount;
  final String confirmationId;
  final FaxTransmissionStatus status;
}
