import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.code,
    this.statusCode,
    this.errors = const {},
  });

  final String message;
  final String? code;
  final int? statusCode;
  final Map<String, dynamic> errors;

  factory ApiException.fromDio(DioException exception) {
    if (exception.error is ApiException) {
      return exception.error as ApiException;
    }

    final responseData = exception.response?.data;
    if (responseData is Map<String, dynamic>) {
      final errors = responseData['errors'];
      final responseMessage = responseData['message'];
      final responseCode = responseData['code'];
      return ApiException(
        message:
            (responseMessage is String ? responseMessage : null) ??
            exception.message ??
            'The request could not be completed.',
        code: responseCode is String ? responseCode : null,
        statusCode: exception.response?.statusCode,
        errors: errors is Map<String, dynamic> ? errors : const {},
      );
    }

    return ApiException(
      message: exception.message ?? 'The request could not be completed.',
      statusCode: exception.response?.statusCode,
    );
  }

  String? fieldMessage(String field) {
    final value = errors[field];
    if (value is String) return value;
    if (value is List && value.isNotEmpty && value.first is String) {
      return value.first as String;
    }
    return null;
  }

  @override
  String toString() => message;
}
