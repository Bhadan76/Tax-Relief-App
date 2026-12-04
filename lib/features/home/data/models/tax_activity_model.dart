/// Domain model for recent AI chat / tax activity entries shown on Home.
class TaxActivityModel {
  const TaxActivityModel({
    required this.id,
    required this.title,
    required this.preview,
    required this.relativeTime,
  });

  final String id;
  final String title;
  final String preview;
  final String relativeTime;

  factory TaxActivityModel.fromJson(Map<String, dynamic> json) {
    return TaxActivityModel(
      id: json['id']?.toString() ?? '',
      title: (json['title'] as String?) ?? '',
      preview:
          (json['preview'] as String?) ??
          (json['lastMessage'] as String?) ??
          '',
      relativeTime:
          (json['relativeTime'] as String?) ??
          (json['relative_time'] as String?) ??
          '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'preview': preview,
      'relative_time': relativeTime,
    };
  }
}
