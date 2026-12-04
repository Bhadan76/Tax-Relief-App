import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/core/network/api_exception.dart';
import 'package:tax_app/core/network/api_json.dart';

void main() {
  test(
    'requireJsonMap accepts maps with dynamic key types when keys are strings',
    () {
      final response = <dynamic, dynamic>{'id': 'doc-1', 'name': 'W-2'};

      expect(requireJsonMap(response, '/documents'), {
        'id': 'doc-1',
        'name': 'W-2',
      });
    },
  );

  test('requireJsonList converts dynamically typed object entries', () {
    final response = <dynamic>[
      <dynamic, dynamic>{'id': 'doc-1'},
    ];

    expect(requireJsonList(response, '/documents'), [
      {'id': 'doc-1'},
    ]);
  });

  test('requireJsonMap rejects maps with non-string keys', () {
    final response = <dynamic, dynamic>{1: 'invalid'};

    expect(
      () => requireJsonMap(response, '/documents'),
      throwsA(
        isA<ApiException>().having(
          (error) => error.code,
          'code',
          'INVALID_RESPONSE_DATA',
        ),
      ),
    );
  });
}
