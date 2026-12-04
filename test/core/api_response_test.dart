import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/core/network/api_exception.dart';
import 'package:tax_app/core/network/api_response.dart';

void main() {
  test('non-string envelope message does not break successful responses', () {
    final response = ApiResponse<dynamic>.fromJson({
      'success': true,
      'message': {'detail': 'OK'},
      'data': <String, dynamic>{},
    });

    expect(response.message, isEmpty);
  });

  test('non-string error message and code use safe fallbacks', () {
    expect(
      () => ApiResponse<dynamic>.fromJson({
        'success': false,
        'message': {'detail': 'Request failed'},
        'code': {'value': 'BAD_REQUEST'},
      }),
      throwsA(
        isA<ApiException>()
            .having((error) => error.message, 'message', 'The request failed.')
            .having((error) => error.code, 'code', isNull),
      ),
    );
  });

  test(
    'Dio errors with non-string message and code do not throw type errors',
    () {
      final request = RequestOptions(path: '/home');
      final exception = DioException(
        requestOptions: request,
        message: 'Connection error',
        response: Response<dynamic>(
          requestOptions: request,
          statusCode: 500,
          data: {
            'message': {'detail': 'Server error'},
            'code': {'value': 'SERVER_ERROR'},
          },
        ),
      );

      final apiException = ApiException.fromDio(exception);

      expect(apiException.message, 'Connection error');
      expect(apiException.code, isNull);
      expect(apiException.statusCode, 500);
    },
  );
}
