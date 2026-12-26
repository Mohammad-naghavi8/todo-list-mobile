import 'package:flutter_test/flutter_test.dart';
import 'package:uptodo/features/auth/domain/validators/auth_validator.dart';

void main() {
  group('AuthValidator', () {
    test('validates username rules', () {
      expect(AuthValidator.validateUsername(''), isNotNull);
      expect(AuthValidator.validateUsername('  '), isNotNull);
      expect(AuthValidator.validateUsername('ab'), isNotNull);
      expect(AuthValidator.validateUsername('mahsa'), isNull);
    });

    test('validates password rules', () {
      expect(AuthValidator.validatePassword(''), isNotNull);
      expect(AuthValidator.validatePassword('12345'), isNotNull);
      expect(AuthValidator.validatePassword('123456'), isNull);
    });

    test('validates confirm password rules', () {
      expect(AuthValidator.validateConfirmPassword('123456', ''), isNotNull);
      expect(
        AuthValidator.validateConfirmPassword('123456', '654321'),
        isNotNull,
      );
      expect(AuthValidator.validateConfirmPassword('123456', '123456'), isNull);
    });
  });
}
