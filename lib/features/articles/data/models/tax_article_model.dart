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
      id: json['id']?.toString() ?? '',
      category: (json['category'] as String?) ?? '',
      title: (json['title'] as String?) ?? '',
      tag: (json['tag'] as String?) ?? '',
      readDuration:
          (json['readDuration'] as String?) ??
          (json['read_duration'] as String?) ??
          '',
      thumbnailAsset:
          (json['thumbnailUrl'] as String?) ??
          (json['thumbnail_url'] as String?) ??
          (json['thumbnail_asset'] as String?) ??
          '',
      heroAsset:
          (json['heroUrl'] as String?) ??
          (json['hero_url'] as String?) ??
          (json['hero_asset'] as String?) ??
          '',
      publishedDate:
          (json['publishedDate'] as String?) ??
          (json['published_date'] as String?) ??
          '',
      bodyIntro:
          (json['bodyIntro'] as String?) ??
          (json['body_intro'] as String?) ??
          '',
      bodySectionHeading:
          (json['bodySectionHeading'] as String?) ??
          (json['body_section_heading'] as String?) ??
          '',
      bodySectionContent:
          (json['bodySectionContent'] as String?) ??
          (json['body_section_content'] as String?) ??
          '',
      isSaved:
          (json['isSaved'] as bool?) ?? (json['is_saved'] as bool?) ?? false,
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
