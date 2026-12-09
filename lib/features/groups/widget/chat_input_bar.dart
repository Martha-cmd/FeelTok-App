import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';

/// The message box at the bottom of a chat, with a send button.
class ChatInputBar extends StatefulWidget {
  const ChatInputBar({super.key, required this.onSend});

  /// Returns true when the message was sent.
  final Future<bool> Function(String text) onSend;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final TextEditingController _controller = TextEditingController();
  bool _isSending = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// The text stays in the box if sending fails, so it can be tried again.
  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _isSending) return;
    _isSending = true;
    final sent = await widget.onSend(text);
    _isSending = false;
    if (sent && mounted) _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: palette.background,
        border: Border(top: BorderSide(color: palette.separator, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: CupertinoTextField(
                controller: _controller,
                placeholder: 'Message',
                placeholderStyle: AppTextStyles.body.copyWith(
                  color: palette.placeholder,
                ),
                style: AppTextStyles.body.copyWith(color: palette.label),
                cursorColor: palette.label,
                minLines: 1,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: palette.surface,
                  borderRadius: BorderRadius.circular(AppRadii.input),
                ),
              ),
            ),
            ListenableBuilder(
              listenable: _controller,
              builder: (_, _) {
                final canSend = _controller.text.trim().isNotEmpty;
                return Semantics(
                  button: true,
                  label: 'Send message',
                  child: CupertinoButton(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(44, 44),
                    onPressed: canSend ? _send : null,
                    child: Icon(
                      CupertinoIcons.arrow_up_circle_fill,
                      size: 34,
                      color: canSend ? AppColors.green : palette.placeholder,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
