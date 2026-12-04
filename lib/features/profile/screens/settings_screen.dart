import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_alert.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../../widgets/screen_header.dart';
import '../../../widgets/settings_section.dart';
import '../../auth/data/auth_repository.dart';
import '../data/profile_store.dart';
import '../widget/profile_card.dart';

/// The Settings tab: profile, preferences, log out and delete account.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logOut(BuildContext context) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Log out?',
      message: 'You will need to sign in again to use FeelTok.',
      confirmLabel: 'Log out',
    );
    if (!confirmed || !context.mounted) return;
    await _run(context, AuthRepository().signOut);
  }

  Future<void> _deleteAccount(BuildContext context) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Delete your account?',
      message:
          'This permanently removes your account, posts and emotion logs. '
          'It cannot be undone.',
      confirmLabel: 'Delete account',
    );
    if (!confirmed || !context.mounted) return;
    await _run(context, AuthRepository().deleteAccount);
  }

  Future<void> _run(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      // The router sends the signed-out person back to onboarding.
    } on AppException catch (error) {
      if (context.mounted) {
        await showAppAlert(
          context,
          title: 'Something went wrong',
          message: error.message,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ProfileStore.instance;

    return CupertinoPageScaffold(
      backgroundColor: context.palette.background,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const ScreenHeader(title: 'Settings'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.md,
                  AppSpacing.xl,
                  AppSizes.tabBarClearance + AppSpacing.xl,
                ),
                child: ListenableBuilder(
                  listenable: profile,
                  builder: (context, _) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ProfileCard(
                        name: profile.displayName,
                        email: profile.email,
                        onTap: () => context.push(AppRoutes.editProfile),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      SettingsSection(
                        children: [
                          SettingsTile(
                            title: 'Invite Friends',
                            onTap: () => context.push(AppRoutes.inviteFriends),
                          ),
                          SettingsTile(
                            title: 'My posts',
                            onTap: () => context.push(AppRoutes.myPosts),
                          ),
                          SettingsTile(
                            title: 'Themes',
                            onTap: () => context.push(AppRoutes.themes),
                          ),
                          SettingsTile(
                            title: 'Notifications',
                            onTap: () =>
                                context.push(AppRoutes.notificationSettings),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SettingsSection(
                        children: [
                          SettingsTile(
                            title: 'Log out',
                            onTap: () => _logOut(context),
                          ),
                          SettingsTile(
                            title: 'Delete Account',
                            isDestructive: true,
                            onTap: () => _deleteAccount(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
