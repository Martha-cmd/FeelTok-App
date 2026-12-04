/// Form checks that return a message when the value is wrong, or null when it
/// is fine. Plain Dart, so they can be unit tested.
abstract final class Validators {
  static const int minUsername = 2;
  static const int maxUsername = 30;
  static const int minPassword = 8;
  static const int minStory = 10;
  static const int maxStory = 500;

  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? username(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Enter a username.';
    if (text.length < minUsername) {
      return 'Your username needs at least $minUsername characters.';
    }
    if (text.length > maxUsername) {
      return 'Your username can have at most $maxUsername characters.';
    }
    return null;
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Enter your email.';
    if (!_email.hasMatch(text)) return 'Enter a valid email address.';
    return null;
  }

  /// For choosing a new password: length and a mix of letters and digits.
  static String? newPassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Create a password.';
    if (text.length < minPassword) {
      return 'Use at least $minPassword characters.';
    }
    if (!text.contains(RegExp(r'[A-Za-z]')) ||
        !text.contains(RegExp(r'[0-9]'))) {
      return 'Use both letters and numbers.';
    }
    return null;
  }

  /// For signing in: only checks that something was typed.
  static String? requiredPassword(String? value) {
    if (value == null || value.isEmpty) return 'Enter your password.';
    return null;
  }

  static String? Function(String?) confirmPassword(String Function() original) {
    return (value) {
      if (value == null || value.isEmpty) return 'Confirm your password.';
      if (value != original()) return 'The passwords do not match.';
      return null;
    };
  }

  static String? story(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Tell us a little about yourself.';
    if (text.length < minStory) {
      return 'Write at least $minStory characters.';
    }
    if (text.length > maxStory) {
      return 'Keep your story under $maxStory characters.';
    }
    return null;
  }
}
