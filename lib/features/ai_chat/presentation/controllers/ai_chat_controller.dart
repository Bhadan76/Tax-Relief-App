import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/network/api_exception.dart';
import '../../data/models/chat_models.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import '../../data/repositories/chat_repository.dart';
import '../../../home/data/repositories/home_repository.dart';
import '../../../profile/data/repositories/profile_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../widgets/delete_chat_dialog.dart';
import '../widgets/out_of_credits_dialog.dart';

/// MVC controller managing AI Tax Assistant hub, disclaimer, history, and live thread.
class AiChatController extends GetxController {
  AiChatController({
    required ChatRepository chatRepository,
    required HomeRepository homeRepository,
    required ProfileRepository profileRepository,
  }) : _chatRepository = chatRepository,
       _homeRepository = homeRepository,
       _profileRepository = profileRepository;

  final ChatRepository _chatRepository;
  final HomeRepository _homeRepository;
  final ProfileRepository _profileRepository;

  final TextEditingController historySearchController = TextEditingController();
  final ScrollController historyScrollController = ScrollController();

  final Rx<UserProfileModel> profile = UserProfileModel.empty.obs;
  late final List<ChatFeatureCardModel> featureCards;
  final RxList<String> promptSuggestions = <String>[].obs;

  final RxInt creditsRemaining = 0.obs;
  final RxBool disclaimerAgreed = true.obs;
  final RxBool hasCompletedFirstChatSetup = false.obs;
  final RxBool isLoading = false.obs;
  final RxString selectedHistoryPeriod = 'All'.obs;
  final RxString historySearchQuery = ''.obs;
  final RxBool isSimulatingOutOfCredits = false.obs;
  final RxString activeChatId = ''.obs;
  final RxnString selectedAttachmentPath = RxnString();

  final RxList<ChatSessionModel> chatSessions = <ChatSessionModel>[].obs;
  final RxList<ChatMessageModel> messages = <ChatMessageModel>[].obs;
  Timer? _searchDebounce;
  int _historyPage = 1;
  bool _isLoadingHistory = false;

  String? get attachmentName {
    return selectedAttachmentPath.value?.split(RegExp(r'[\\/]')).last;
  }

  void clearAttachment() => selectedAttachmentPath.value = null;

  static const List<String> historyPeriods = [
    'All',
    'Today',
    'This Week',
    'This Month',
  ];

  @override
  void onInit() {
    super.onInit();
    profile.value = _homeRepository.getUserProfile();
    featureCards = _chatRepository.getFeatureCards();
    messages.assignAll(_chatRepository.getInitialConversation());
    if (_chatRepository.isMockMode) {
      chatSessions.assignAll(_chatRepository.getMockChatSessions());
      promptSuggestions.assignAll(_homeRepository.getPromptSuggestions());
      creditsRemaining.value = 234;
    } else {
      historyScrollController.addListener(_handleHistoryScroll);
    }
    unawaited(_loadPromptSuggestions());
    if (!_chatRepository.isMockMode) {
      unawaited(_loadChatHistory(reset: true));
    }
    _handleInitialArguments(Get.arguments);
  }

  Future<void> _loadPromptSuggestions() async {
    try {
      promptSuggestions.assignAll(await _chatRepository.getPromptSuggestions());
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> _loadChatHistory({required bool reset}) async {
    if (_isLoadingHistory) return;
    if (reset) {
      _historyPage = 1;
      chatSessions.clear();
    }
    _isLoadingHistory = true;
    try {
      final sessions = await _chatRepository.getChatSessions(
        range: _apiRange,
        page: _historyPage,
        limit: 20,
        search: historySearchQuery.value.trim(),
      );
      if (reset) {
        chatSessions.assignAll(sessions);
      } else {
        chatSessions.addAll(sessions);
      }
      if (sessions.isNotEmpty) _historyPage++;
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      _isLoadingHistory = false;
    }
  }

  String get _apiRange {
    switch (selectedHistoryPeriod.value) {
      case 'Today':
        return 'today';
      case 'This Week':
        return 'week';
      case 'This Month':
        return 'month';
      default:
        return 'all';
    }
  }

  void _handleHistoryScroll() {
    if (historyScrollController.hasClients &&
        historyScrollController.position.extentAfter < 300 &&
        _chatRepository.hasMoreChats) {
      unawaited(_loadChatHistory(reset: false));
    }
  }

  void _handleInitialArguments(dynamic args) {
    if (args is Map<String, dynamic>) {
      final prompt = (args['initialPrompt'] as String?)?.trim() ?? '';
      if (prompt.isNotEmpty) {
        unawaited(sendComposerMessage(prompt, false));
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
      final matchesPeriod =
          !_chatRepository.isMockMode ||
          period == 'All' ||
          session.periodBucket == period;
      if (!matchesPeriod) return false;
      if (!_chatRepository.isMockMode || query.isEmpty) return true;
      return session.title.toLowerCase().contains(query) ||
          session.preview.toLowerCase().contains(query);
    }).toList();
  }

  void selectHistoryPeriod(String period) {
    selectedHistoryPeriod.value = period;
    if (!_chatRepository.isMockMode) {
      unawaited(_loadChatHistory(reset: true));
    }
  }

  void updateHistoryQuery(String value) {
    historySearchQuery.value = value;
    if (!_chatRepository.isMockMode) {
      _searchDebounce?.cancel();
      _searchDebounce = Timer(
        const Duration(milliseconds: 350),
        () => unawaited(_loadChatHistory(reset: true)),
      );
    }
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

  Future<void> acceptDisclaimerAndStart() async {
    if (!disclaimerAgreed.value) {
      Get.snackbar(
        'Agreement Required',
        'Please confirm you agree to the AI Disclaimer before starting.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      await _profileRepository.acceptAiDisclaimer();
      hasCompletedFirstChatSetup.value = true;
      activeChatId.value = '';
      messages.clear();
      Get.offNamed<void>(Routes.aiChatNew);
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  void openConversationWithPreset(String presetPrompt) {
    activeChatId.value = '';
    if (messages.isEmpty) {
      messages.assignAll(_chatRepository.getInitialConversation());
    }
    if (presetPrompt.isNotEmpty &&
        !messages.any((m) => m.isUser && m.text == presetPrompt)) {
      if (_chatRepository.isMockMode) {
        _appendTurn(presetPrompt);
      } else {
        unawaited(sendComposerMessage(presetPrompt, false));
      }
    }
    Get.toNamed<void>(Routes.aiChatConversation);
  }

  Future<void> openExistingSession(ChatSessionModel session) async {
    activeChatId.value = session.id;
    if (_chatRepository.isMockMode) {
      messages.assignAll(_chatRepository.getInitialConversation());
      Get.toNamed<void>(Routes.aiChatConversation);
      return;
    }
    isLoading.value = true;
    try {
      final conversation = await _chatRepository.getChat(session.id);
      messages.assignAll(conversation.messages);
      Get.toNamed<void>(Routes.aiChatConversation);
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  void openHistory() {
    Get.toNamed<void>(Routes.aiChatHistory);
  }

  void openUpgradeSubscription() {
    Get.toNamed<void>(Routes.chooseSubscription);
  }

  Future<void> sendComposerMessage([
    String? overridePrompt,
    bool navigateToConversation = true,
  ]) async {
    final text = (overridePrompt ?? '').trim();
    final attachmentPath = selectedAttachmentPath.value;
    if (text.isEmpty && attachmentPath == null) return;

    if (_chatRepository.isMockMode &&
        (creditsRemaining.value <= 0 || isSimulatingOutOfCredits.value)) {
      showOutOfCreditsDialog();
      return;
    }

    if (_chatRepository.isMockMode) {
      creditsRemaining.value = creditsRemaining.value - 1;
      _appendTurn(text);
      if (navigateToConversation &&
          Get.currentRoute != Routes.aiChatConversation) {
        Get.toNamed<void>(Routes.aiChatConversation);
      }
      return;
    }

    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final result = activeChatId.value.isEmpty
          ? await _chatRepository.startChat(
              message: text,
              attachmentPath: attachmentPath,
            )
          : await _chatRepository.sendMessage(
              chatId: activeChatId.value,
              content: text,
              attachmentPath: attachmentPath,
            );
      if (result.chatId.isNotEmpty) activeChatId.value = result.chatId;
      messages.addAll(result.messages);
      selectedAttachmentPath.value = null;
      await _loadChatHistory(reset: true);
      if (navigateToConversation &&
          Get.currentRoute != Routes.aiChatConversation) {
        Get.toNamed<void>(Routes.aiChatConversation);
      }
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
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

  Future<void> setMessageFeedback(String messageId, int vote) async {
    final index = messages.indexWhere((m) => m.id == messageId);
    if (index == -1) return;
    final current = messages[index];
    final nextVote = current.feedback == vote ? 0 : vote;
    messages[index] = current.copyWith(feedback: nextVote);
    if (_chatRepository.isMockMode || activeChatId.value.isEmpty) return;
    try {
      await _chatRepository.sendFeedback(
        chatId: activeChatId.value,
        messageId: messageId,
        vote: nextVote,
      );
    } on ApiException catch (error) {
      messages[index] = current;
      _showApiError(error);
    }
  }

  Future<void> deleteOlderChats() async {
    if (_chatRepository.isMockMode) {
      chatSessions.removeWhere((s) => s.periodBucket == 'This Month');
      Get.snackbar(
        'Chat History Updated',
        'Older monthly conversations were cleared.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    try {
      await _chatRepository.previewDeleteOlderChats();
      Get.dialog<void>(
        AlertDialog(
          title: const Text('Delete older chats?'),
          content: const Text(
            'This will permanently delete chats older than 30 days.',
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back<void>(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Get.back<void>();
                unawaited(_deleteOlderChats());
              },
              child: const Text('Delete'),
            ),
          ],
        ),
      );
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> _deleteOlderChats() async {
    try {
      await _chatRepository.deleteOlderChats(olderThanDays: 30);
      await _loadChatHistory(reset: true);
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void confirmDeleteSession(ChatSessionModel session) {
    Get.dialog<void>(
      DeleteChatDialog(
        chatTitle: session.title,
        onCancel: () => Get.back<void>(),
        onConfirmDelete: () => unawaited(_deleteChat(session)),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }

  Future<void> _deleteChat(ChatSessionModel session) async {
    Get.back<void>();
    try {
      if (!_chatRepository.isMockMode) {
        await _chatRepository.deleteChat(session.id);
      }
      chatSessions.removeWhere((item) => item.id == session.id);
      Get.snackbar(
        'Chat Deleted',
        '"${session.title}" removed from history.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> renameChat({
    required String chatId,
    required String title,
  }) async {
    if (_chatRepository.isMockMode) return;
    try {
      await _chatRepository.renameChat(chatId: chatId, title: title);
      await _loadChatHistory(reset: true);
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  Future<void> retryMessage(String messageId) async {
    if (activeChatId.value.isEmpty || isLoading.value) return;
    isLoading.value = true;
    try {
      final message = await _chatRepository.retryMessage(
        chatId: activeChatId.value,
        messageId: messageId,
      );
      final index = messages.indexWhere((item) => item.id == messageId);
      if (index != -1) messages[index] = message;
    } on ApiException catch (error) {
      _showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickAttachment() async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
      );
      if (file == null) return;
      if (file.path == null) {
        Get.snackbar(
          'Attachment',
          'Unable to access the selected file on this device.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      selectedAttachmentPath.value = file.path;
    } on PlatformException catch (error) {
      Get.snackbar(
        'Attachment',
        error.message ?? 'Unable to select the file.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void _showApiError(ApiException error) {
    if (error.code == 'CHAT_LIMIT_REACHED') {
      showOutOfCreditsDialog();
      return;
    }
    if (error.code == 'PREMIUM_REQUIRED') {
      Get.toNamed<void>(Routes.chooseSubscription);
      return;
    }
    Get.snackbar('AI Chat', error.message, snackPosition: SnackPosition.BOTTOM);
  }

  @override
  void onClose() {
    _searchDebounce?.cancel();
    historySearchController.dispose();
    historyScrollController.dispose();
    super.onClose();
  }
}
