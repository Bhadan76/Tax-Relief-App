import '../models/chat_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/api_response.dart';
import '../../../../data/datasources/mock_data_provider.dart';
import '../datasources/chat_remote_data_source.dart';

/// Repository supplying AI Tax Assistant chat hub, history, and messages.
class ChatRepository {
  ChatRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
    required ChatRemoteDataSource remoteDataSource,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider,
       _remoteDataSource = remoteDataSource;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;
  final ChatRemoteDataSource _remoteDataSource;

  bool get isMockMode => _apiClient.allowMockData;
  bool hasMoreChats = false;

  List<ChatFeatureCardModel> getFeatureCards() =>
      _mockProvider.getChatFeatureCards();

  List<ChatSessionModel> getMockChatSessions() {
    return _mockProvider.getChatSessions();
  }

  List<ChatMessageModel> getInitialConversation() {
    return _apiClient.allowMockData
        ? _mockProvider.getInitialChatMessages()
        : const [];
  }

  Future<List<String>> getPromptSuggestions() async {
    if (_apiClient.allowMockData) return _mockProvider.getPromptSuggestions();
    final raw = await _remoteDataSource.suggestions();
    if (raw is List<String>) return raw;
    if (raw is List) {
      return raw.map((item) {
        if (item is String) return item;
        if (item is JsonMap && item['text'] is String) {
          return item['text'] as String;
        }
        throw const ApiException(
          message: 'Unexpected chat suggestion response.',
          code: 'INVALID_RESPONSE_DATA',
        );
      }).toList();
    }
    if (raw is JsonMap && raw['suggestions'] is List) {
      return getPromptSuggestionsFromList(raw['suggestions'] as List);
    }
    throw const ApiException(
      message: 'Unexpected chat suggestion response.',
      code: 'INVALID_RESPONSE_DATA',
    );
  }

  Future<List<ChatSessionModel>> getChatSessions({
    String range = 'all',
    int page = 1,
    int limit = 20,
    String search = '',
  }) async {
    if (_apiClient.allowMockData) return _mockProvider.getChatSessions();
    final raw = await _remoteDataSource.listChats(
      range: range,
      page: page,
      limit: limit,
      search: search,
    );
    final sessions = requireJsonList(
      raw,
      '/chats',
    ).map(ChatSessionModel.fromJson).toList();
    hasMoreChats = sessions.length == limit;
    return sessions;
  }

  Future<ChatConversationResult> startChat({
    required String message,
    String? attachmentPath,
    String? tool,
    String? documentId,
  }) async {
    final raw = await _remoteDataSource.startChat(
      message: message,
      attachmentPath: attachmentPath,
      tool: tool,
      documentId: documentId,
    );
    return ChatConversationResult.fromStartResponse(
      requireJsonMap(raw, '/chats'),
    );
  }

  Future<ChatConversationResult> getChat(String chatId) async {
    final raw = await _remoteDataSource.getChat(chatId);
    return ChatConversationResult.fromDetailResponse(
      requireJsonMap(raw, '/chats/$chatId'),
    );
  }

  Future<ChatConversationResult> sendMessage({
    required String chatId,
    required String content,
    String? attachmentPath,
    String? documentId,
  }) async {
    final raw = await _remoteDataSource.sendMessage(
      chatId: chatId,
      content: content,
      attachmentPath: attachmentPath,
      documentId: documentId,
    );
    return ChatConversationResult.fromMessageResponse(
      requireJsonMap(raw, '/chats/$chatId/messages'),
    );
  }

  Future<ChatMessageModel> retryMessage({
    required String chatId,
    required String messageId,
  }) async {
    final raw = await _remoteDataSource.retryMessage(
      chatId: chatId,
      messageId: messageId,
    );
    final data = requireJsonMap(
      raw,
      '/chats/$chatId/messages/$messageId/retry',
    );
    return ChatMessageModel.fromJson(
      requireJsonMap(
        data['assistantMessage'] ?? data['message'] ?? data,
        '/chats retry message',
      ),
    );
  }

  Future<void> sendFeedback({
    required String chatId,
    required String messageId,
    required int vote,
  }) async {
    final value = vote == 1
        ? 'like'
        : vote == -1
        ? 'dislike'
        : null;
    await _remoteDataSource.sendFeedback(
      chatId: chatId,
      messageId: messageId,
      value: value,
    );
  }

  Future<void> renameChat({required String chatId, required String title}) =>
      _remoteDataSource.renameChat(chatId: chatId, title: title);

  Future<void> deleteChat(String chatId) =>
      _remoteDataSource.deleteChat(chatId);

  Future<Object?> previewDeleteOlderChats() =>
      _remoteDataSource.previewDeleteOlderChats();

  Future<void> deleteOlderChats({required int olderThanDays}) =>
      _remoteDataSource.deleteOlderChats(olderThanDays: olderThanDays);

  /// Generates a simulated tax assistant reply.
  ChatMessageModel buildSimulatedReply(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.contains('mileage')) {
      return const ChatMessageModel(
        id: 'msg_sim_mileage',
        isUser: false,
        text:
            'For 2025, if you drive 4,000 documented business miles at the IRS standard mileage rate, you can deduct thousands directly on Schedule C—just log the date, destination, and business purpose.',
        highlightedTerm: 'Schedule C',
        highlightedAmount: r'$2,800',
        timestamp: 'Just now',
      );
    }
    return const ChatMessageModel(
      id: 'msg_sim_general',
      isUser: false,
      text:
          'You can lower your taxable income by comparing your standard deduction against eligible retirement, HSA, and documented business deductions on your federal return.',
      highlightedTerm: 'standard deduction',
      timestamp: 'Just now',
    );
  }

  static List<String> getPromptSuggestionsFromList(List values) {
    return values.map((item) {
      if (item is String) return item;
      if (item is JsonMap && item['text'] is String) {
        return item['text'] as String;
      }
      throw const ApiException(
        message: 'Unexpected chat suggestion response.',
        code: 'INVALID_RESPONSE_DATA',
      );
    }).toList();
  }
}
