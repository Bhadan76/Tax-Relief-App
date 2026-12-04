import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class ChatRemoteDataSource {
  const ChatRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> suggestions() async {
    final response = await _apiClient.get('chats/suggestions');
    return response.data;
  }

  Future<Object?> listChats({
    required String range,
    required int page,
    required int limit,
    required String search,
  }) async {
    final response = await _apiClient.get(
      'chats',
      queryParameters: {
        'range': range,
        'page': page,
        'limit': limit,
        if (search.isNotEmpty) 'search': search,
      },
    );
    return response.data;
  }

  Future<Object?> startChat({
    required String message,
    String? attachmentPath,
    String? tool,
    String? documentId,
  }) async {
    final payload = <String, Object?>{};
    if (message.isNotEmpty) payload['message'] = message;
    if (tool != null) payload['tool'] = tool;
    if (documentId != null) payload['documentId'] = documentId;
    final data = attachmentPath == null
        ? payload
        : FormData.fromMap({
            ...payload,
            'attachment': await MultipartFile.fromFile(attachmentPath),
          });
    final response = await _apiClient.post('chats', data: data);
    return response.data;
  }

  Future<Object?> getChat(String chatId) async {
    final response = await _apiClient.get(
      'chats/${Uri.encodeComponent(chatId)}',
    );
    return response.data;
  }

  Future<Object?> sendMessage({
    required String chatId,
    required String content,
    String? attachmentPath,
    String? documentId,
  }) async {
    final payload = <String, Object?>{'content': content};
    if (documentId != null) payload['documentId'] = documentId;
    final data = attachmentPath == null
        ? payload
        : FormData.fromMap({
            ...payload,
            'attachment': await MultipartFile.fromFile(attachmentPath),
          });
    final response = await _apiClient.post(
      'chats/${Uri.encodeComponent(chatId)}/messages',
      data: data,
    );
    return response.data;
  }

  Future<Object?> retryMessage({
    required String chatId,
    required String messageId,
  }) async {
    final response = await _apiClient.post(
      'chats/${Uri.encodeComponent(chatId)}/messages/'
      '${Uri.encodeComponent(messageId)}/retry',
    );
    return response.data;
  }

  Future<void> sendFeedback({
    required String chatId,
    required String messageId,
    required String? value,
  }) async {
    await _apiClient.post(
      'chats/${Uri.encodeComponent(chatId)}/messages/'
      '${Uri.encodeComponent(messageId)}/feedback',
      data: {'value': value},
    );
  }

  Future<void> renameChat({
    required String chatId,
    required String title,
  }) async {
    await _apiClient.patch(
      'chats/${Uri.encodeComponent(chatId)}',
      data: {'title': title},
    );
  }

  Future<void> deleteChat(String chatId) async {
    await _apiClient.delete('chats/${Uri.encodeComponent(chatId)}');
  }

  Future<Object?> previewDeleteOlderChats() async {
    final response = await _apiClient.get('chats/delete-older/preview');
    return response.data;
  }

  Future<void> deleteOlderChats({required int olderThanDays}) async {
    await _apiClient.post(
      'chats/delete-older',
      data: {'olderThanDays': olderThanDays},
    );
  }
}
