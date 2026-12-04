import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/core/utils/validators.dart';

void main() {
  group('authentication validators', () {
    test(
      'login password requires non-whitespace input without added rules',
      () {
        expect(AppValidators.loginPassword('   '), isNotNull);
        expect(AppValidators.loginPassword('x'), isNull);
      },
    );

    test('registration name is trimmed and has a minimum length', () {
      expect(AppValidators.fullName('   '), isNotNull);
      expect(AppValidators.fullName('A'), isNotNull);
      expect(AppValidators.fullName(' Alex '), isNull);
    });

    test('registration password rejects whitespace-only values', () {
      expect(AppValidators.password('       '), isNotNull);
      expect(AppValidators.password('123456'), isNull);
    });

    test('phone validation supports international formatting', () {
      expect(AppValidators.phone('+44 (0)20 7946 0958'), isNull);
      expect(AppValidators.phone('1234567abc'), isNotNull);
      expect(AppValidators.phone('1234567890123456'), isNotNull);
    });
  });
}
