import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_response.dart';

/// Domain model for AI Tax Assistant chat feature cards.
class ChatFeatureCardModel {
  const ChatFeatureCardModel({
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.presetPrompt,
  });

  final String title;
  final String subtitle;
  final String iconAsset;
  final String presetPrompt;
}

/// Domain model for chat history conversation items.
class ChatSessionModel {
  const ChatSessionModel({
    required this.id,
    required this.title,
    required this.preview,
    required this.relativeTime,
    required this.periodBucket,
  });

  final String id;
  final String title;
  final String preview;
  final String relativeTime;
  final String periodBucket;

  factory ChatSessionModel.fromJson(JsonMap json) {
    final title = json['title'] as String? ?? '';
    final previewValue = json['lastMessage'] ?? json['preview'];
    final preview = previewValue is JsonMap
        ? previewValue['content'] as String? ?? ''
        : previewValue as String? ?? '';
    final updatedAt =
        json['updatedAt'] as String? ?? json['createdAt'] as String? ?? '';
    return ChatSessionModel(
      id: json['id']?.toString() ?? '',
      title: title,
      preview: preview,
      relativeTime:
          (json['relativeTime'] as String?) ??
          (json['relative_time'] as String?) ??
          updatedAt,
      periodBucket: _periodBucket(updatedAt),
    );
  }

  static String _periodBucket(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return 'All';
    final now = DateTime.now();
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return 'Today';
    }
    if (now.difference(date).inDays < 7) return 'This Week';
    if (date.year == now.year && date.month == now.month) return 'This Month';
    return 'All';
  }
}

class ChatConversationResult {
  const ChatConversationResult({required this.chatId, required this.messages});

  final String chatId;
  final List<ChatMessageModel> messages;

  factory ChatConversationResult.fromStartResponse(JsonMap data) {
    final chat = _map(data['chat'], '/chats chat');
    final messages = _messages(data['messages'], '/chats messages');
    return ChatConversationResult(
      chatId: _requiredString(chat, 'id', '/chats chat'),
      messages: messages,
    );
  }

  factory ChatConversationResult.fromDetailResponse(JsonMap data) {
    final chat = data['chat'] is JsonMap ? data['chat'] as JsonMap : data;
    final messages = _messages(data['messages'], '/chats messages');
    return ChatConversationResult(
      chatId: _requiredString(chat, 'id', '/chats chat'),
      messages: messages,
    );
  }

  factory ChatConversationResult.fromMessageResponse(JsonMap data) {
    final userMessage = ChatMessageModel.fromJson(
      _map(data['userMessage'], '/chats userMessage'),
    );
    final assistantMessage = ChatMessageModel.fromJson(
      _map(data['assistantMessage'], '/chats assistantMessage'),
    );
    final chatValue = data['chat'];
    final chatId = chatValue is JsonMap
        ? _requiredString(chatValue, 'id', '/chats chat')
        : '';
    return ChatConversationResult(
      chatId: chatId,
      messages: [userMessage, assistantMessage],
    );
  }

  static List<ChatMessageModel> _messages(Object? value, String endpoint) {
    if (value is! List) {
      throw ApiException(
        message: 'Unexpected message list from $endpoint.',
        code: 'INVALID_RESPONSE_DATA',
      );
    }
    return value
        .map((item) => ChatMessageModel.fromJson(_map(item, endpoint)))
        .toList();
  }

  static JsonMap _map(Object? value, String endpoint) {
    if (value is JsonMap) return value;
    throw ApiException(
      message: 'Unexpected object from $endpoint.',
      code: 'INVALID_RESPONSE_DATA',
    );
  }

  static String _requiredString(JsonMap value, String key, String endpoint) {
    final result = value[key];
    if (result is String && result.isNotEmpty) return result;
    if (result is num) return result.toString();
    throw ApiException(
      message: 'Response from $endpoint did not include $key.',
      code: 'INVALID_RESPONSE_DATA',
    );
  }
}

/// Embedded bracket breakdown metrics rendered inside rich AI replies.
class TaxBracketSnapshot {
  const TaxBracketSnapshot({
    required this.headerLabel,
    required this.grossIncome,
    required this.taxableIncome,
    required this.deductionApplied,
  });

  final String headerLabel;
  final String grossIncome;
  final String taxableIncome;
  final String deductionApplied;
}

/// Individual user or AI assistant message bubble in an active conversation.
class ChatMessageModel {
  const ChatMessageModel({
    required this.id,
    required this.isUser,
    required this.text,
    required this.timestamp,
    this.highlightedTerm,
    this.highlightedAmount,
    this.bracketSnapshot,
    this.feedback = 0,
    this.failed = false,
  });

  final String id;
  final bool isUser;
  final String text;
  final String timestamp;
  final String? highlightedTerm;
  final String? highlightedAmount;
  final TaxBracketSnapshot? bracketSnapshot;
  final int feedback; // -1 dislike, 0 none, 1 like
  final bool failed;

  factory ChatMessageModel.fromJson(JsonMap json) {
    final role = (json['role'] as String? ?? '').toLowerCase();
    final rawFeedback = json['feedback'];
    final feedback = rawFeedback == 'like' || rawFeedback == 1
        ? 1
        : rawFeedback == 'dislike' || rawFeedback == -1
        ? -1
        : 0;
    return ChatMessageModel(
      id: json['id']?.toString() ?? '',
      isUser: role == 'user' || json['isUser'] == true,
      text: (json['content'] as String?) ?? (json['text'] as String?) ?? '',
      timestamp:
          (json['createdAt'] as String?) ??
          (json['timestamp'] as String?) ??
          '',
      feedback: feedback,
      failed: json['status'] == 'failed',
    );
  }

  ChatMessageModel copyWith({int? feedback}) {
    return ChatMessageModel(
      id: id,
      isUser: isUser,
      text: text,
      timestamp: timestamp,
      highlightedTerm: highlightedTerm,
      highlightedAmount: highlightedAmount,
      bracketSnapshot: bracketSnapshot,
      feedback: feedback ?? this.feedback,
      failed: failed,
    );
  }
}
