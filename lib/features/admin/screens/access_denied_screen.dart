import 'package:flutter/cupertino.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_button.dart';

class AccessDeniedScreen extends StatelessWidget {
  const AccessDeniedScreen({super.key, required this.onSignOut});
  final Future<void> Function() onSignOut;

  Future<void> _signOut(BuildContext context) async {
    try {
      await onSignOut();
    } catch (error) {
      if (!context.mounted) return;
      await showCupertinoDialog<void>(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          content: Text(AppException.from(error).message),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    backgroundColor: context.palette.background,
    navigationBar: const CupertinoNavigationBar(middle: Text('FeelTok Admin')),
    child: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  CupertinoIcons.lock_shield,
                  size: 48,
                  color: context.palette.secondaryLabel,
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Access denied', style: AppTextStyles.title),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Only Super Admin accounts can open this panel. Sign out and '
                  'sign in with an admin account.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.subhead.secondary(context),
                ),
                const SizedBox(height: AppSpacing.xl),
                AppButton(
                  label: 'Sign out',
                  style: AppButtonStyle.outlined,
                  onPressed: () => _signOut(context),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
