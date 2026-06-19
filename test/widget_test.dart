import 'package:flutter_test/flutter_test.dart';
import 'package:study_mate/utils/validator.dart';

void main() {
  group('Validators', () {
    test('email validator rejects empty input', () {
      expect(Validators.validateEmail(''), isNotNull);
    });

    test('email validator rejects invalid email', () {
      expect(Validators.validateEmail('not-an-email'), isNotNull);
    });

    test('email validator accepts valid email', () {
      expect(Validators.validateEmail('user@example.com'), isNull);
    });

    test('password validator rejects short password', () {
      expect(Validators.validatePassword('123'), isNotNull);
    });

    test('password validator accepts valid password', () {
      expect(Validators.validatePassword('secret123'), isNull);
    });
  });
}
