import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
  final RxString ticketNumber = '#TR-20481'.obs;

  static const List<String> supportTopics = [
    'Fax not delivered',
    'Billing & Subscription',
    'AI Tax Assistant',
    'Documents & IRS Forms',
  ];

  @override
  void onInit() {
    super.onInit();
    categories = _repository.getFaqCategories();
    allFaqs = _repository.getFaqItems();
    messageLength.value = messageController.text.length;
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

  void toggleAttachment() {
    hasAttachment.value = !hasAttachment.value;
  }

  void toggleExpanded(String id) {
    if (expandedIds.contains(id)) {
      expandedIds.remove(id);
    } else {
      expandedIds.add(id);
    }
  }

  void openContactSupport() => Get.toNamed<void>(Routes.contactSupport);

  void submitSupportRequest() {
    if (messageController.text.trim().isEmpty) {
      Get.snackbar(
        'Message Required',
        'Please describe how we can help before sending.',
        snackPosition: SnackPosition.BOTTOM,
      );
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
