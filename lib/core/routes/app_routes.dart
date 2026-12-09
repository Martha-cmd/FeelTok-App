import '../storage/onboarding_flag.dart';

/// Route paths, so no screen hard-codes a string.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String invite = '/invite';
  static const String register = '/register';
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  // The four tabs.
  static const String feed = '/feed';
  static const String calendar = '/calendar';
  static const String groups = '/groups';
  static const String settings = '/settings';

  // Screens opened on top of the tabs.
  static const String notifications = '/notifications';
  static const String createPost = '/posts/new';
  static const String logEmotion = '/log-emotion';
  static const String dayEntries = '/calendar/day';
  static const String insights = '/insights';
  static const String newGroup = '/group/new';
  static const String editProfile = '/settings/edit-profile';
  static const String inviteFriends = '/settings/invite-friends';
  static const String myPosts = '/settings/my-posts';
  static const String themes = '/settings/themes';
  static const String notificationSettings = '/settings/notifications';

  static const String groupIdParam = 'id';
  static const String groupChat = '/group/:$groupIdParam';
  static const String groupInfo = '/group/:$groupIdParam/info';
  static const String editGroup = '/group/:$groupIdParam/edit';

  static String groupChatPath(String id) => '/group/$id';
  static String groupInfoPath(String id) => '/group/$id/info';
  static String editGroupPath(String id) => '/group/$id/edit';

  /// Where a signed-out visitor lands: onboarding the first time, then sign in.
  static String get signedOutHome => OnboardingFlag.isSeen ? login : onboarding;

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
