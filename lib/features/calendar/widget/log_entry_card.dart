import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/styles/theme_colors.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/outlined_card.dart';
import '../data/emotion_log.dart';

/// One emotion logged on a day: its colour, theme, note and time. While the
/// log can still be deleted, it shows how long is left and a delete button.
class LogEntryCard extends StatelessWidget {
  const LogEntryCard({super.key, required this.log, this.onDelete});

  final EmotionLog log;

  /// Null once the delete window has closed.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final left = onDelete == null ? null : log.deletableFor(DateTime.now());

    return OutlinedCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 4, right: AppSpacing.sm),
            decoration: BoxDecoration(
              color: log.theme.color,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(log.theme.label, style: AppTextStyles.label),
                if (log.note.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text('“${log.note}”', style: AppTextStyles.subhead),
                ],
                const SizedBox(height: AppSpacing.sm),
                Text(
                  left == null
                      ? DateLabels.time(log.createdAt)
                      : '${DateLabels.time(log.createdAt)} · can be deleted '
                            'for ${_left(left)}',
                  style: AppTextStyles.caption.secondary(context),
                ),
              ],
            ),
          ),
          if (left != null)
            Semantics(
              button: true,
              label: 'Delete this emotion',
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                minimumSize: const Size(44, 44),
                onPressed: onDelete,
                child: const Icon(
                  CupertinoIcons.delete,
                  size: 22,
                  color: CupertinoColors.destructiveRed,
                ),
              ),
            ),
        ],
      ),
    );
  }

  static String _left(Duration left) {
    final hours = left.inHours;
    final minutes = left.inMinutes % 60;
    if (hours == 0) return '${left.inMinutes.clamp(1, 59)} min';
    return minutes == 0 ? '${hours}h' : '${hours}h ${minutes}m';
  }
}
