import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_alert.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/code_boxes.dart';
import '../../../widgets/loading_view.dart';
import '../../../widgets/outlined_card.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/state_message.dart';
import '../../invite/data/invite_repository.dart';

/// Shows the person's own invite code to share. A code works once; when it has
/// been used, opening this screen again gives a new one (FA-13).
class InviteFriendsScreen extends StatefulWidget {
  const InviteFriendsScreen({super.key});

  @override
  State<InviteFriendsScreen> createState() => _InviteFriendsScreenState();
}

class _InviteFriendsScreenState extends State<InviteFriendsScreen> {
  final InviteRepository _repository = InviteRepository();
  late Future<String> _code = _repository.myCode();

  void _retry() => setState(() => _code = _repository.myCode());

  Future<void> _copy(
    String text, {
    required String title,
    required String message,
  }) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) await showAppAlert(context, title: title, message: message);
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
        FutureBuilder<String>(
          future: _code,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return SizedBox(
                height: 320,
                child: StateMessage(
                  icon: CupertinoIcons.wifi_exclamationmark,
                  title: 'Could not get your code',
                  message: 'Check your connection and try again.',
                  actionLabel: 'Try again',
                  onAction: _retry,
                ),
              );
            }
            final code = snapshot.data;
            if (code == null) {
              return const SizedBox(height: 240, child: LoadingView());
            }
            return _codeSection(context, code);
          },
        ),
      ],
    );
  }

  Widget _codeSection(BuildContext context, String code) {
    final shown = '${code.substring(0, 3)}-${code.substring(3)}';

    return Column(
      children: [
        OutlinedCard(
          child: Column(
            children: [
              Text(
                'Your invite code',
                style: AppTextStyles.caption.secondary(context),
              ),
              const SizedBox(height: AppSpacing.md),
              CodeBoxes(code: code),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Works once and expires in 7 days. When it is used, you get '
                'a new one.',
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
                  shown,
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
                  'Join me on FeelTok, an invite-only app for sharing what '
                  'you feel. Use my invite code: $shown',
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
