import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../data/group.dart';

/// A chat bubble. The person's own messages are green and on the right.
class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final GroupMessage message;

  @override
  Widget build(BuildContext context) {
    final isMine = message.isMine;
    final background = isMine ? AppColors.green : context.palette.surface;
    final textColor = isMine ? AppColors.onAccent : context.palette.label;

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.75,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isMine)
                Text(
                  message.senderName,
                  style: AppTextStyles.caption.copyWith(
                    color: context.palette.secondaryLabel,
                  ),
                ),
              Text(
                message.body,
                style: AppTextStyles.body.copyWith(color: textColor),
              ),
              const SizedBox(height: 2),
              Text(
                DateLabels.time(message.sentAt),
                style: AppTextStyles.tabLabel.copyWith(
                  color: textColor.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
