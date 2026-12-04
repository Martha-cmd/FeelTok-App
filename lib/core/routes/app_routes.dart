/// Route paths, so no screen hard-codes a string.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String invite = '/invite';
  static const String register = '/register';
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  static const String feed = '/feed';
  static const String chat = '/chat';
  static const String calendar = '/calendar';
  static const String profile = '/profile';

  /// Pages a signed-out visitor may open.
  static const Set<String> public = {
    splash,
    onboarding,
    invite,
    register,
    login,
    forgotPassword,
  };
}
