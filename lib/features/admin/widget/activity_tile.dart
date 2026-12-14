import 'package:flutter/cupertino.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/styles/theme_colors.dart';
import '../../../core/utils/date_labels.dart';
import '../data/admin_activity.dart';

/// One post or emotion log in a member's recent activity. The circle uses the
/// Hi Six colour of its theme, as on the calendar.
class ActivityTile extends StatelessWidget {
  const ActivityTile({super.key, required this.activity});
  final AdminActivity activity;

  @override
  Widget build(BuildContext context) {
    final isPost = activity.kind == 'post';
    final kind = isPost ? 'Post' : 'Emotion log';
    final theme = HiSixTheme.values.asNameMap()[activity.theme];
    final themeLabel = theme?.label ?? activity.theme;
    final body = activity.body;
    final date = activity.createdAt;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: theme?.color ?? context.palette.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isPost ? CupertinoIcons.square_pencil : CupertinoIcons.smiley,
              size: 18,
              color: AppColors.onAccent,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$kind · $themeLabel',
                  style: AppTextStyles.label.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${DateLabels.isoDate(date)} · ${DateLabels.time(date)}',
                  style: AppTextStyles.caption.secondary(context),
                ),
                if (body != null && body.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(body, style: AppTextStyles.subhead),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
