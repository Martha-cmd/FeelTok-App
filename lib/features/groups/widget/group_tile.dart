import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_avatar.dart';
import '../data/group.dart';

/// One row in the groups list: avatar, name, unread badge, last message and time.
class GroupTile extends StatelessWidget {
  const GroupTile({
    super.key,
    required this.group,
    required this.lastMessage,
    required this.onTap,
  });

  final Group group;
  final GroupMessage? lastMessage;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final message = lastMessage;
    final preview = message == null
        ? 'No messages yet'
        : '${message.isMine ? 'You' : message.senderName}: ${message.body}';

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: context.palette.separator, width: 0.5),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAvatar(name: group.name, size: 48),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          group.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.headline,
                        ),
                      ),
                      if (group.unreadCount > 0) ...[
                        const SizedBox(width: AppSpacing.sm),
                        _badge(),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    preview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.subhead.secondary(context),
                  ),
                ],
              ),
            ),
            if (message != null) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(
                DateLabels.time(message.sentAt),
                style: AppTextStyles.caption.secondary(context),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _badge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: AppColors.red,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '${group.unreadCount}',
        style: AppTextStyles.tabLabel.copyWith(color: AppColors.white),
      ),
    );
  }
}
