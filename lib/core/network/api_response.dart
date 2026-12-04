import 'api_exception.dart';

typedef JsonMap = Map<String, dynamic>;

class ApiResponse<T> {
  const ApiResponse({
    required this.success,
    required this.message,
    required this.data,
    this.meta = const {},
  });

  final bool success;
  final String message;
  final T? data;
  final JsonMap meta;

  factory ApiResponse.fromJson(
    JsonMap json, {
    T? Function(Object? value)? decodeData,
  }) {
    final success = json['success'];
    if (success is! bool) {
      throw const ApiException(
        message: 'The server returned an unexpected response.',
      );
    }
    if (!success) {
      final errors = json['errors'];
      final responseMessage = json['message'];
      final responseCode = json['code'];
      throw ApiException(
        message: responseMessage is String
            ? responseMessage
            : 'The request failed.',
        code: responseCode is String ? responseCode : null,
        errors: errors is JsonMap ? errors : const {},
      );
    }

    final rawData = json['data'];
    final rawMeta = json['meta'];
    final responseMessage = json['message'];
    return ApiResponse<T>(
      success: true,
      message: responseMessage is String ? responseMessage : '',
      data: decodeData == null ? rawData as T? : decodeData(rawData),
      meta: rawMeta is JsonMap ? rawMeta : const {},
    );
  }
}
