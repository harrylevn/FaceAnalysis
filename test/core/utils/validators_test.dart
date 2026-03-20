import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/core/utils/validators.dart';

void main() {
  group('AppValidators.email', () {
    test('returns null for a valid email address', () {
      expect(AppValidators.email('user@example.com'), isNull);
      expect(AppValidators.email('user.name+tag@domain.co'), isNull);
    });

    test('returns an error message for a null or empty value', () {
      expect(AppValidators.email(null), isNotNull);
      expect(AppValidators.email(''), isNotNull);
    });

    test('returns an error message for an invalid email format', () {
      expect(AppValidators.email('notanemail'), isNotNull);
      expect(AppValidators.email('@nodomain.com'), isNotNull);
      expect(AppValidators.email('missing@'), isNotNull);
      expect(AppValidators.email('.leading@example.com'), isNotNull);
      expect(AppValidators.email('double..dot@example.com'), isNotNull);
    });
  });

  group('AppValidators.password', () {
    test('returns null for a valid password', () {
      expect(AppValidators.password('password123'), isNull);
      expect(AppValidators.password('12345678'), isNull);
    });

    test('returns an error message for a null or empty value', () {
      expect(AppValidators.password(null), isNotNull);
      expect(AppValidators.password(''), isNotNull);
    });

    test('returns an error message when password is shorter than 8 chars', () {
      expect(AppValidators.password('1234567'), isNotNull);
    });
  });

  group('AppValidators.required', () {
    test('returns null for a non-empty value', () {
      expect(AppValidators.required('hello'), isNull);
      expect(AppValidators.required(' spaces '), isNull);
    });

    test('returns an error message for null, empty, or whitespace-only values',
        () {
      expect(AppValidators.required(null), isNotNull);
      expect(AppValidators.required(''), isNotNull);
      expect(AppValidators.required('   '), isNotNull);
    });

    test('includes the fieldName in the error message when provided', () {
      final result = AppValidators.required('', fieldName: 'Username');
      expect(result, contains('Username'));
    });
  });
}
