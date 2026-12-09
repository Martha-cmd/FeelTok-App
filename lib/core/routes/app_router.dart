import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/calendar/screens/calendar_screen.dart';
import '../../features/calendar/screens/day_entries_screen.dart';
import '../../features/calendar/screens/log_emotion_screen.dart';
import '../../features/feed/screens/feed_screen.dart';
import '../../features/groups/screens/group_chat_screen.dart';
import '../../features/groups/screens/group_editor_screen.dart';
import '../../features/groups/screens/group_info_screen.dart';
import '../../features/groups/screens/groups_screen.dart';
import '../../features/insights/screens/emotions_index_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/posts/screens/create_post_screen.dart';
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/profile/screens/invite_friends_screen.dart';
import '../../features/profile/screens/my_posts_screen.dart';
import '../../features/profile/screens/notification_settings_screen.dart';
import '../../features/profile/screens/themes_screen.dart';
import '../../features/invite/screens/invite_code_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/onboarding/screens/splash_screen.dart';
import '../../features/profile/screens/settings_screen.dart';
import '../config/dev_flags.dart';
import 'app_routes.dart';
import 'auth_state_notifier.dart';
import 'home_shell.dart';

/// Builds the app's router and the guards that decide who can open what.
class AppRouter {
  AppRouter(this._auth) {
    router = GoRouter(
      initialLocation: AppRoutes.splash,
      refreshListenable: _auth,
      redirect: _redirect,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (_, _) => SplashScreen(isSignedIn: () => _auth.isSignedIn),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          pageBuilder: (_, state) => CustomTransitionPage<void>(
            key: state.pageKey,
            transitionDuration: const Duration(milliseconds: 500),
            child: const OnboardingScreen(),
            transitionsBuilder: (_, animation, _, child) =>
                FadeTransition(opacity: animation, child: child),
          ),
        ),
        GoRoute(
          path: AppRoutes.invite,
          builder: (_, _) => const InviteCodeScreen(),
        ),
        GoRoute(
          path: AppRoutes.register,
          builder: (_, state) =>
              RegisterScreen(inviteCode: state.extra! as String),
        ),
        GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
        GoRoute(
          path: AppRoutes.forgotPassword,
          builder: (_, _) => const ForgotPasswordScreen(),
        ),
        GoRoute(
          path: AppRoutes.resetPassword,
          builder: (_, _) => const ResetPasswordScreen(),
        ),
        GoRoute(
          path: AppRoutes.notifications,
          builder: (_, _) => const NotificationsScreen(),
        ),
        GoRoute(
          path: AppRoutes.createPost,
          builder: (_, _) => const CreatePostScreen(),
        ),
        GoRoute(
          path: AppRoutes.logEmotion,
          builder: (_, state) =>
              LogEmotionScreen(day: state.extra as DateTime?),
        ),
        GoRoute(
          path: AppRoutes.dayEntries,
          builder: (_, state) =>
              DayEntriesScreen(day: state.extra as DateTime? ?? DateTime.now()),
        ),
        GoRoute(
          path: AppRoutes.insights,
          builder: (_, _) => const EmotionsIndexScreen(),
        ),
        GoRoute(
          path: AppRoutes.newGroup,
          builder: (_, _) => const GroupEditorScreen(),
        ),
        GoRoute(
          path: AppRoutes.groupChat,
          builder: (_, state) => GroupChatScreen(
            groupId: state.pathParameters[AppRoutes.groupIdParam]!,
          ),
        ),
        GoRoute(
          path: AppRoutes.groupInfo,
          builder: (_, state) => GroupInfoScreen(
            groupId: state.pathParameters[AppRoutes.groupIdParam]!,
          ),
        ),
        GoRoute(
          path: AppRoutes.editGroup,
          builder: (_, state) => GroupEditorScreen(
            groupId: state.pathParameters[AppRoutes.groupIdParam],
          ),
        ),
        GoRoute(
          path: AppRoutes.editProfile,
          builder: (_, _) => const EditProfileScreen(),
        ),
        GoRoute(
          path: AppRoutes.inviteFriends,
          builder: (_, _) => const InviteFriendsScreen(),
        ),
        GoRoute(
          path: AppRoutes.myPosts,
          builder: (_, _) => const MyPostsScreen(),
        ),
        GoRoute(
          path: AppRoutes.themes,
          builder: (_, _) => const ThemesScreen(),
        ),
        GoRoute(
          path: AppRoutes.notificationSettings,
          builder: (_, _) => const NotificationSettingsScreen(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => HomeShell(navigationShell: shell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.feed,
                  builder: (_, _) => const FeedScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.calendar,
                  builder: (_, _) => const CalendarScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.groups,
                  builder: (_, _) => const GroupsScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.settings,
                  builder: (_, _) => const SettingsScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  final RouterAuth _auth;
  late final GoRouter router;

  String? _redirect(BuildContext context, GoRouterState state) {
    final location = state.matchedLocation;

    // Someone who followed a reset-password email can only choose a new password.
    if (_auth.isRecovering) {
      return location == AppRoutes.resetPassword
          ? null
          : AppRoutes.resetPassword;
    }

    if (location == AppRoutes.resetPassword) {
      // While the backend is mocked, the screen can be opened directly.
      if (DevFlags.mockBackend && !_auth.isSignedIn) return null;
      return _auth.isSignedIn ? AppRoutes.feed : AppRoutes.login;
    }

    if (!_auth.isSignedIn) {
      if (!AppRoutes.public.contains(location)) return AppRoutes.signedOutHome;
      // Registration is only reachable with a code the server accepted.
      if (location == AppRoutes.register && state.extra is! String) {
        return AppRoutes.invite;
      }
      return null;
    }

    final isPublicPage =
        AppRoutes.public.contains(location) && location != AppRoutes.splash;
    return isPublicPage ? AppRoutes.feed : null;
  }
}
