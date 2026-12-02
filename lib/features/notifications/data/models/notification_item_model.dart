/// Categories and badge types supported by the notification center.
enum NotificationCategory { all, subscription, fax, updates }

enum NotificationVisualType {
  trialWarning,
  faxFailed,
  faxDelivered,
  subscriptionRenewal,
  paymentReceived,
  appUpdate,
  taxGuide,
}

/// Domain model for an app notification entry.
class NotificationItemModel {
  const NotificationItemModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.category,
    required this.visualType,
    this.isUnread = false,
  });

  final String id;
  final String title;
  final String message;
  final String timestamp;
  final NotificationCategory category;
  final NotificationVisualType visualType;
  final bool isUnread;

  NotificationItemModel copyWith({bool? isUnread}) {
    return NotificationItemModel(
      id: id,
      title: title,
      message: message,
      timestamp: timestamp,
      category: category,
      visualType: visualType,
      isUnread: isUnread ?? this.isUnread,
    );
  }

  factory NotificationItemModel.fromJson(Map<String, dynamic> json) {
    return NotificationItemModel(
      id: (json['id'] as String?) ?? '',
      title: (json['title'] as String?) ?? '',
      message: (json['message'] as String?) ?? '',
      timestamp: (json['timestamp'] as String?) ?? '',
      category: NotificationCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => NotificationCategory.updates,
      ),
      visualType: NotificationVisualType.values.firstWhere(
        (v) => v.name == json['visual_type'],
        orElse: () => NotificationVisualType.appUpdate,
      ),
      isUnread: (json['is_unread'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'timestamp': timestamp,
      'category': category.name,
      'visual_type': visualType.name,
      'is_unread': isUnread,
    };
  }
}
