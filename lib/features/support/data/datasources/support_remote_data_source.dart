import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class SupportRemoteDataSource {
  const SupportRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> getFaqCategories() async =>
      (await _apiClient.get('faqs/categories')).data;

  Future<Object?> getFaqs() async => (await _apiClient.get('faqs')).data;

  Future<Object?> getTopics() async =>
      (await _apiClient.get('support/topics')).data;

  Future<Object?> createTicket({
    required String topic,
    required String email,
    required String message,
    String? screenshotPath,
  }) async {
    final fields = <String, dynamic>{
      'topic': topic,
      'email': email,
      'message': message,
      if (screenshotPath != null)
        'screenshot': await MultipartFile.fromFile(screenshotPath),
    };
    final response = await _apiClient.post(
      'support/tickets',
      data: FormData.fromMap(fields),
    );
    return response.data;
  }

  Future<Object?> getTerms() async =>
      (await _apiClient.get('content/terms')).data;

  Future<Object?> getPrivacy() async =>
      (await _apiClient.get('content/privacy')).data;

  Future<Object?> getAiDisclaimer() async =>
      (await _apiClient.get('content/ai-disclaimer')).data;
}
