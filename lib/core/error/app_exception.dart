import 'package:supabase_flutter/supabase_flutter.dart';

/// An error with a message that is safe and clear to show to the user.
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  /// Turns any thrown error into a plain-language [AppException].
  factory AppException.from(Object error) {
    if (error is AppException) return error;
    if (error is AuthException) return AppException(_authMessage(error));
    if (error is FunctionException) {
      final details = error.details;
      if (details is Map && details['error'] is String) {
        return AppException(details['error'] as String);
      }
      return const AppException('Something went wrong. Please try again.');
    }
    if (error is PostgrestException) {
      return const AppException('Something went wrong. Please try again.');
    }
    return const AppException(
      'We could not reach FeelTok. Check your connection and try again.',
    );
  }

  static String _authMessage(AuthException error) {
    final code = error.code ?? '';
    switch (code) {
      case 'invalid_credentials':
        return 'The email or password is not right.';
      case 'email_exists':
      case 'user_already_exists':
        return 'An account with this email already exists.';
      case 'weak_password':
        return 'That password is too weak. Try a longer one.';
      case 'same_password':
        return 'Choose a password you have not used before.';
      case 'over_request_rate_limit':
      case 'over_email_send_rate_limit':
        return 'Too many attempts. Please wait a moment and try again.';
    }
    return error.message;
  }

  @override
  String toString() => message;
}
