import '../models/chat_models.dart';
import '../../../../core/network/api_client.dart';
import '../../../../data/datasources/mock_data_provider.dart';

/// Repository supplying AI Tax Assistant chat hub, history, and messages.
class ChatRepository {
  ChatRepository({
    required ApiClient apiClient,
    required MockDataProvider mockProvider,
  }) : _apiClient = apiClient,
       _mockProvider = mockProvider;

  final ApiClient _apiClient;
  final MockDataProvider _mockProvider;

  List<ChatFeatureCardModel> getFeatureCards() =>
      _mockProvider.getChatFeatureCards();

  List<ChatSessionModel> getChatSessions() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getChatSessions();
  }

  List<ChatMessageModel> getInitialConversation() {
    if (_apiClient.isConfigured) {}
    return _mockProvider.getInitialChatMessages();
  }

  List<String> getPromptSuggestions() => _mockProvider.getPromptSuggestions();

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
}
