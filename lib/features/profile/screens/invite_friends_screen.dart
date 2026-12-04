import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_alert.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/code_boxes.dart';
import '../../../widgets/outlined_card.dart';
import '../../../widgets/page_scaffold.dart';

/// Shows a sample invite code to share. Screen only: invite-a-friend (FA-13)
/// is a later release, so the code here is made up.
class InviteFriendsScreen extends StatelessWidget {
  const InviteFriendsScreen({super.key});

  static const String _code = 'K7M2QX';

  Future<void> _copy(
    BuildContext context, {
    required String text,
    required String title,
    required String message,
  }) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      await showAppAlert(context, title: title, message: message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Invite Friends',
      topPadding: AppSpacing.xl,
      children: [
        Text(
          'FeelTok is invite-only. Share your code with someone you care '
          'about so they can join you.',
          style: AppTextStyles.subhead.secondary(context),
        ),
        const SizedBox(height: AppSpacing.xl),
        OutlinedCard(
          child: Column(
            children: [
              Text(
                'Your invite code',
                style: AppTextStyles.caption.secondary(context),
              ),
              const SizedBox(height: AppSpacing.md),
              const CodeBoxes(code: _code),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Each code works once and expires in 7 days',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.secondary(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Copy code',
                style: AppButtonStyle.outlined,
                onPressed: () => _copy(
                  context,
                  text: _code,
                  title: 'Code copied',
                  message: 'Paste it into a message to your friend.',
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton(
                label: 'Share',
                onPressed: () => _copy(
                  context,
                  text:
                      'Join me on FeelTok, an invite-only app for sharing what '
                      'you feel. Use my invite code: K7M-2QX',
                  title: 'Message copied',
                  message: 'Paste it into any app to send your invite.',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
