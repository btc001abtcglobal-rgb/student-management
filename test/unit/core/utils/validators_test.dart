import 'package:flutter_test/flutter_test.dart';
import 'package:student_management/core/utils/validators.dart';

void main() {
  group('Validators', () {
    group('email', () {
      test('returns null for valid email', () {
        expect(Validators.email('test@example.com'), null);
        expect(Validators.email('user.name@domain.co.uk'), null);
        expect(Validators.email('test123@test.org'), null);
      });

      test('returns error for empty email', () {
        expect(Validators.email(''), isNotNull);
        expect(Validators.email(null), isNotNull);
      });

      test('returns error for invalid email format', () {
        expect(Validators.email('invalid'), isNotNull);
        expect(Validators.email('test@'), isNotNull);
        expect(Validators.email('@example.com'), isNotNull);
        expect(Validators.email('test @example.com'), isNotNull);
      });
    });

    group('password', () {
      test('returns null for valid password', () {
        expect(Validators.password('Test1234'), null);
        expect(Validators.password('MyPassword123'), null);
      });

      test('returns error for empty password', () {
        expect(Validators.password(''), isNotNull);
        expect(Validators.password(null), isNotNull);
      });

      test('returns error for password less than 8 characters', () {
        expect(Validators.password('Test12'), isNotNull);
      });

      test('returns error for password without uppercase', () {
        expect(Validators.password('test1234'), isNotNull);
      });

      test('returns error for password without number', () {
        expect(Validators.password('TestPassword'), isNotNull);
      });
    });

    group('required', () {
      test('returns null for non-empty value', () {
        expect(Validators.required('test'), null);
        expect(Validators.required('123'), null);
      });

      test('returns error for empty value', () {
        expect(Validators.required(''), isNotNull);
        expect(Validators.required(null), isNotNull);
        expect(Validators.required('   '), isNotNull);
      });
    });

    group('phone', () {
      test('returns null for valid phone number', () {
        expect(Validators.phone('1234567890'), null);
        expect(Validators.phone('9876543210'), null);
      });

      test('returns error for empty phone', () {
        expect(Validators.phone(''), isNotNull);
        expect(Validators.phone(null), isNotNull);
      });

      test('returns error for invalid phone format', () {
        expect(Validators.phone('123'), isNotNull);
        expect(Validators.phone('abcdefghij'), isNotNull);
        expect(Validators.phone('123-456-7890'), isNotNull);
      });
    });
  });
}
