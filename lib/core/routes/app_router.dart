import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/calendar/screens/calendar_screen.dart';
import '../../features/feed/screens/feed_screen.dart';
import '../../features/groups/screens/chat_list_screen.dart';
import '../../features/invite/screens/invite_code_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/onboarding/screens/splash_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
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
                  path: AppRoutes.chat,
                  builder: (_, _) => const ChatListScreen(),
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
                  path: AppRoutes.profile,
                  builder: (_, _) => const ProfileScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  final AuthStateNotifier _auth;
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
      if (!AppRoutes.public.contains(location)) return AppRoutes.onboarding;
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
