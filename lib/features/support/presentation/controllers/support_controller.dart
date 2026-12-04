import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/network/api_exception.dart';
import '../../data/models/support_models.dart';
import '../../data/repositories/support_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// MVC controller driving Help & FAQs and Contact Support request submission.
class SupportController extends GetxController {
  SupportController({required SupportRepository repository})
    : _repository = repository;

  final SupportRepository _repository;

  final TextEditingController searchController = TextEditingController();
  final TextEditingController emailController = TextEditingController(
    text: 'keira@example.com',
  );
  final TextEditingController messageController = TextEditingController(
    text:
        'I sent Form 4868 to the IRS fax number yesterday but it still shows Sending. Can you check?',
  );

  late final List<String> categories;
  late final List<FaqItemModel> allFaqs;

  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;
  final RxSet<String> expandedIds = <String>{'faq_2'}.obs;
  final RxString selectedTopic = 'Fax not delivered'.obs;
  final RxInt messageLength = 92.obs;
  final RxBool hasAttachment = false.obs;
  final RxnString screenshotPath = RxnString();
  final RxString screenshotName = ''.obs;
  final RxString apiError = ''.obs;
  final RxString legalContentError = ''.obs;
  final RxBool isLegalContentLoading = false.obs;
  final RxString ticketNumber = '#TR-20481'.obs;
  final Set<String> _requestedLegalContent = {};

  static const List<String> supportTopics = [
    'Fax not delivered',
    'Billing & Subscription',
    'AI Tax Assistant',
    'Documents & IRS Forms',
  ];

  bool get isMockMode => _repository.isMockMode;

  @override
  void onInit() {
    super.onInit();
    categories = _repository.getFaqCategories();
    allFaqs = _repository.getFaqItems();
    if (_repository.isMockMode) {
      messageLength.value = messageController.text.length;
    } else {
      emailController.clear();
      messageController.clear();
      messageLength.value = 0;
      selectedTopic.value = '';
      ticketNumber.value = '';
      unawaited(_loadRemoteContent());
    }
  }

  Future<void> _loadRemoteContent() async {
    try {
      await Future.wait<Object?>([
        _repository.fetchFaqCategories(),
        _repository.fetchFaqs(),
        _repository.fetchTopics(),
      ]);
      apiError.value =
          'FAQ and support-topic response fields are not documented in the collection.';
    } on ApiException catch (error) {
      apiError.value = error.message;
      Get.snackbar(
        'Help & Support',
        error.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> loadLegalContent(String contentType) async {
    if (_repository.isMockMode || !_requestedLegalContent.add(contentType)) {
      return;
    }
    isLegalContentLoading.value = true;
    legalContentError.value = '';
    try {
      switch (contentType) {
        case 'terms':
          await _repository.getTerms();
        case 'privacy':
          await _repository.getPrivacy();
        case 'ai-disclaimer':
          await _repository.getAiDisclaimer();
        default:
          throw ArgumentError.value(contentType, 'contentType');
      }
      legalContentError.value =
          'The response fields for this legal content are not documented in the collection.';
    } on ApiException catch (error) {
      _requestedLegalContent.remove(contentType);
      legalContentError.value = error.message;
    } finally {
      isLegalContentLoading.value = false;
    }
  }

  List<FaqItemModel> get filteredFaqs {
    final cat = selectedCategory.value;
    final q = searchQuery.value.trim().toLowerCase();
    return allFaqs.where((item) {
      if (cat != 'All' && item.category != cat) return false;
      if (q.isEmpty) return true;
      return item.question.toLowerCase().contains(q) ||
          item.answer.toLowerCase().contains(q);
    }).toList();
  }

  void selectCategory(String cat) => selectedCategory.value = cat;

  void updateSearch(String q) => searchQuery.value = q;

  void selectTopic(String? topic) {
    if (topic != null) selectedTopic.value = topic;
  }

  void updateMessageCount(String text) => messageLength.value = text.length;

  Future<void> toggleAttachment() async {
    if (_repository.isMockMode) {
      hasAttachment.value = !hasAttachment.value;
      return;
    }
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['jpg', 'jpeg', 'png'],
      );
      if (file == null) return;
      final path = file.path;
      if (path == null) {
        Get.snackbar(
          'Attachment',
          'Unable to access the selected screenshot.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      screenshotPath.value = path;
      screenshotName.value = file.name;
      hasAttachment.value = true;
    } on PlatformException catch (error) {
      Get.snackbar(
        'Attachment',
        error.message ?? 'Unable to select the screenshot.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void toggleExpanded(String id) {
    if (expandedIds.contains(id)) {
      expandedIds.remove(id);
    } else {
      expandedIds.add(id);
    }
  }

  void openContactSupport() => Get.toNamed<void>(Routes.contactSupport);

  Future<void> submitSupportRequest() async {
    final topic = selectedTopic.value.trim();
    final email = emailController.text.trim();
    final message = messageController.text.trim();
    if (message.isEmpty) {
      Get.snackbar(
        'Message Required',
        'Please describe how we can help before sending.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (!_repository.isMockMode) {
      if (topic.isEmpty || email.isEmpty) {
        Get.snackbar(
          'Support details required',
          'Choose a topic and enter your email address.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      try {
        await _repository.createTicket(
          topic: topic,
          email: email,
          message: message,
          screenshotPath: screenshotPath.value,
        );
        Get.toNamed<void>(Routes.supportRequestSent);
      } on ApiException catch (error) {
        apiError.value = error.message;
        Get.snackbar(
          'Support',
          error.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      return;
    }
    Get.toNamed<void>(Routes.supportRequestSent);
  }

  @override
  void onClose() {
    searchController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }
}
