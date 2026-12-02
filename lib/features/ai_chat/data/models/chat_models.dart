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
  });

  final String id;
  final bool isUser;
  final String text;
  final String timestamp;
  final String? highlightedTerm;
  final String? highlightedAmount;
  final TaxBracketSnapshot? bracketSnapshot;
  final int feedback; // -1 dislike, 0 none, 1 like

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
    );
  }
}
