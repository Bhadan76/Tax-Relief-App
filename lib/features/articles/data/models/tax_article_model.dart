/// Domain model for educational tax resource articles.
class TaxArticleModel {
  const TaxArticleModel({
    required this.id,
    required this.category,
    required this.title,
    required this.tag,
    required this.readDuration,
    required this.thumbnailAsset,
    this.heroAsset = '',
    this.publishedDate = 'Sunday, • 2 days ago',
    this.bodyIntro = '',
    this.bodySectionHeading = 'What is Income Tax?',
    this.bodySectionContent = '',
    this.isSaved = false,
  });

  final String id;
  final String category;
  final String title;
  final String tag;
  final String readDuration;
  final String thumbnailAsset;
  final String heroAsset;
  final String publishedDate;
  final String bodyIntro;
  final String bodySectionHeading;
  final String bodySectionContent;
  final bool isSaved;

  TaxArticleModel copyWith({bool? isSaved}) {
    return TaxArticleModel(
      id: id,
      category: category,
      title: title,
      tag: tag,
      readDuration: readDuration,
      thumbnailAsset: thumbnailAsset,
      heroAsset: heroAsset,
      publishedDate: publishedDate,
      bodyIntro: bodyIntro,
      bodySectionHeading: bodySectionHeading,
      bodySectionContent: bodySectionContent,
      isSaved: isSaved ?? this.isSaved,
    );
  }

  factory TaxArticleModel.fromJson(Map<String, dynamic> json) {
    return TaxArticleModel(
      id: (json['id'] as String?) ?? '',
      category: (json['category'] as String?) ?? 'Tax Basics',
      title: (json['title'] as String?) ?? '',
      tag: (json['tag'] as String?) ?? 'Tax Deductions',
      readDuration: (json['read_duration'] as String?) ?? '7 min read',
      thumbnailAsset: (json['thumbnail_asset'] as String?) ?? '',
      heroAsset: (json['hero_asset'] as String?) ?? '',
      publishedDate:
          (json['published_date'] as String?) ?? 'Sunday, • 2 days ago',
      bodyIntro: (json['body_intro'] as String?) ?? '',
      bodySectionHeading:
          (json['body_section_heading'] as String?) ?? 'What is Income Tax?',
      bodySectionContent: (json['body_section_content'] as String?) ?? '',
      isSaved: (json['is_saved'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'title': title,
      'tag': tag,
      'read_duration': readDuration,
      'thumbnail_asset': thumbnailAsset,
      'hero_asset': heroAsset,
      'published_date': publishedDate,
      'body_intro': bodyIntro,
      'body_section_heading': bodySectionHeading,
      'body_section_content': bodySectionContent,
      'is_saved': isSaved,
    };
  }
}
