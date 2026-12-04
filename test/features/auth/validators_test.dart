import 'package:feeltok/features/auth/domain/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('username', () {
    test('rejects empty and too short', () {
      expect(Validators.username(''), isNotNull);
      expect(Validators.username(' a '), isNotNull);
    });
    test('accepts a normal name', () {
      expect(Validators.username('Amara'), isNull);
    });
  });

  group('email', () {
    test('rejects empty and malformed', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('amara@'), isNotNull);
      expect(Validators.email('amara example.com'), isNotNull);
    });
    test('accepts a valid address', () {
      expect(Validators.email('amara@example.com'), isNull);
    });
  });

  group('newPassword', () {
    test('rejects short, letters-only and digits-only', () {
      expect(Validators.newPassword('abc1'), isNotNull);
      expect(Validators.newPassword('abcdefgh'), isNotNull);
      expect(Validators.newPassword('12345678'), isNotNull);
    });
    test('accepts letters and numbers', () {
      expect(Validators.newPassword('feelings2026'), isNull);
    });
  });

  group('confirmPassword', () {
    test('requires a match', () {
      final check = Validators.confirmPassword(() => 'feelings2026');
      expect(check(''), isNotNull);
      expect(check('other'), isNotNull);
      expect(check('feelings2026'), isNull);
    });
  });

  group('story', () {
    test('rejects empty, too short and too long', () {
      expect(Validators.story(''), isNotNull);
      expect(Validators.story('short'), isNotNull);
      expect(Validators.story('a' * (Validators.maxStory + 1)), isNotNull);
    });
    test('accepts a short story', () {
      expect(
        Validators.story('I am a teacher who loves to say thank you.'),
        isNull,
      );
    });
  });
}
