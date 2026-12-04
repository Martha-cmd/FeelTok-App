import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../data/notification_item.dart';

/// One row in the notifications list: a coloured circle, the text, the time
/// and a green dot when it has not been read.
class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.item, required this.now});

  final NotificationItem item;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final isToday = DateLabels.sameDay(item.createdAt, now);
    final time = isToday
        ? (now.difference(item.createdAt).inHours < 12
              ? DateLabels.relative(item.createdAt, now)
              : DateLabels.time(item.createdAt))
        : DateLabels.relative(item.createdAt, now);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.palette.separator, width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: item.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.text, style: AppTextStyles.subhead),
                const SizedBox(height: AppSpacing.xs),
                Text(time, style: AppTextStyles.caption.secondary(context)),
              ],
            ),
          ),
          if (item.isUnread)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: AppSpacing.sm),
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
