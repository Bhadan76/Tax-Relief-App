import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../data/models/chat_models.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../data/repositories/chat_repository.dart';
import '../../../home/data/repositories/home_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../widgets/delete_chat_dialog.dart';
import '../widgets/out_of_credits_dialog.dart';

/// MVC controller managing AI Tax Assistant hub, disclaimer, history, and live thread.
class AiChatController extends GetxController {
  AiChatController({
    required ChatRepository chatRepository,
    required HomeRepository homeRepository,
  }) : _chatRepository = chatRepository,
       _homeRepository = homeRepository;

  final ChatRepository _chatRepository;
  final HomeRepository _homeRepository;

  final TextEditingController historySearchController = TextEditingController();

  late final UserProfileModel profile;
  late final List<ChatFeatureCardModel> featureCards;
  late final List<String> promptSuggestions;

  final RxInt creditsRemaining = 234.obs;
  final RxBool disclaimerAgreed = true.obs;
  final RxBool hasCompletedFirstChatSetup = false.obs;
  final RxString selectedHistoryPeriod = 'All'.obs;
  final RxString historySearchQuery = ''.obs;
  final RxBool isSimulatingOutOfCredits = false.obs;

  final RxList<ChatSessionModel> chatSessions = <ChatSessionModel>[].obs;
  final RxList<ChatMessageModel> messages = <ChatMessageModel>[].obs;

  static const List<String> historyPeriods = [
    'All',
    'Today',
    'This Week',
    'This Month',
  ];

  @override
  void onInit() {
    super.onInit();
    profile = _homeRepository.getUserProfile();
    featureCards = _chatRepository.getFeatureCards();
    promptSuggestions = _chatRepository.getPromptSuggestions();
    chatSessions.assignAll(_chatRepository.getChatSessions());
    messages.assignAll(_chatRepository.getInitialConversation());
    _handleInitialArguments(Get.arguments);
  }

  void _handleInitialArguments(dynamic args) {
    if (args is Map<String, dynamic>) {
      final prompt = (args['initialPrompt'] as String?)?.trim() ?? '';
      if (prompt.isNotEmpty) {
        sendComposerMessage(prompt, false);
      }
      if (args['showOutOfCredits'] == true) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showOutOfCreditsDialog();
        });
      }
    }
  }

  List<ChatSessionModel> get recentHubSessions => chatSessions.take(3).toList();

  List<ChatSessionModel> get filteredHistorySessions {
    final period = selectedHistoryPeriod.value;
    final query = historySearchQuery.value.trim().toLowerCase();
    return chatSessions.where((session) {
      final matchesPeriod = period == 'All' || session.periodBucket == period;
      if (!matchesPeriod) return false;
      if (query.isEmpty) return true;
      return session.title.toLowerCase().contains(query) ||
          session.preview.toLowerCase().contains(query);
    }).toList();
  }

  void selectHistoryPeriod(String period) {
    selectedHistoryPeriod.value = period;
  }

  void updateHistoryQuery(String value) {
    historySearchQuery.value = value;
  }

  void toggleDisclaimerAgreement() {
    disclaimerAgreed.value = !disclaimerAgreed.value;
  }

  void startNewChatFlow() {
    if (!hasCompletedFirstChatSetup.value) {
      Get.toNamed<void>(Routes.aiDisclaimer);
      return;
    }
    Get.toNamed<void>(Routes.aiChatNew);
  }

  void acceptDisclaimerAndStart() {
    if (!disclaimerAgreed.value) {
      Get.snackbar(
        'Agreement Required',
        'Please confirm you agree to the AI Disclaimer before starting.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    hasCompletedFirstChatSetup.value = true;
    Get.offNamed<void>(Routes.aiChatNew);
  }

  void openConversationWithPreset(String presetPrompt) {
    if (messages.isEmpty) {
      messages.assignAll(_chatRepository.getInitialConversation());
    }
    if (presetPrompt.isNotEmpty &&
        !messages.any((m) => m.isUser && m.text == presetPrompt)) {
      _appendTurn(presetPrompt);
    }
    Get.toNamed<void>(Routes.aiChatConversation);
  }

  void openExistingSession(ChatSessionModel session) {
    if (messages.isEmpty) {
      messages.assignAll(_chatRepository.getInitialConversation());
    }
    Get.toNamed<void>(Routes.aiChatConversation);
  }

  void openHistory() {
    Get.toNamed<void>(Routes.aiChatHistory);
  }

  void openUpgradeSubscription() {
    Get.toNamed<void>(Routes.chooseSubscription);
  }

  void sendComposerMessage([
    String? overridePrompt,
    bool navigateToConversation = true,
  ]) {
    final text = (overridePrompt ?? '').trim();
    if (text.isEmpty) return;

    if (creditsRemaining.value <= 0 || isSimulatingOutOfCredits.value) {
      showOutOfCreditsDialog();
      return;
    }

    creditsRemaining.value = creditsRemaining.value - 1;
    _appendTurn(text);

    if (navigateToConversation &&
        Get.currentRoute != Routes.aiChatConversation) {
      Get.toNamed<void>(Routes.aiChatConversation);
    }
  }

  void _appendTurn(String promptText) {
    final userMsg = ChatMessageModel(
      id: 'usr_${DateTime.now().microsecondsSinceEpoch}',
      isUser: true,
      text: promptText,
      timestamp: 'Just now',
    );
    final aiReply = _chatRepository.buildSimulatedReply(promptText);
    messages.addAll([userMsg, aiReply]);
  }

  void showOutOfCreditsDialog() {
    Get.dialog<void>(
      OutOfCreditsDialog(
        onCancel: () {
          isSimulatingOutOfCredits.value = false;
          Get.back<void>();
        },
        onUpgrade: () {
          isSimulatingOutOfCredits.value = false;
          Get.back<void>();
          Get.toNamed<void>(Routes.chooseSubscription);
        },
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }

  void copyMessageText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar(
      'Copied',
      'AI response copied to clipboard.',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void setMessageFeedback(String messageId, int vote) {
    final index = messages.indexWhere((m) => m.id == messageId);
    if (index == -1) return;
    final current = messages[index];
    final nextVote = current.feedback == vote ? 0 : vote;
    messages[index] = current.copyWith(feedback: nextVote);
  }

  void deleteOlderChats() {
    chatSessions.removeWhere((s) => s.periodBucket == 'This Month');
    Get.snackbar(
      'Chat History Updated',
      'Older monthly conversations were cleared.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void confirmDeleteSession(ChatSessionModel session) {
    Get.dialog<void>(
      DeleteChatDialog(
        chatTitle: session.title,
        onCancel: () => Get.back<void>(),
        onConfirmDelete: () {
          chatSessions.removeWhere((s) => s.id == session.id);
          Get.back<void>();
          Get.snackbar(
            'Chat Deleted',
            '"${session.title}" removed from history.',
            snackPosition: SnackPosition.BOTTOM,
          );
        },
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }

  @override
  void onClose() {
    historySearchController.dispose();
    super.onClose();
  }
}
