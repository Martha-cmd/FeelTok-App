import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/outlined_card.dart';
import '../../../widgets/theme_tag.dart';
import '../data/emotion_log.dart';

/// The card under the calendar. It shows the emotions logged on the selected
/// day, or an empty message. Tapping it opens the day's entries.
class EmotionsBlock extends StatelessWidget {
  const EmotionsBlock({
    super.key,
    required this.day,
    required this.logs,
    required this.hasAnyLogs,
    required this.onTap,
  });

  final DateTime day;
  final List<EmotionLog> logs;
  final bool hasAnyLogs;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (logs.isEmpty) return _empty(context);

    return OutlinedCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: _top(context),
          ),
          Container(height: 0.5, color: context.palette.separator),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text(_bottomText(), style: AppTextStyles.subhead),
          ),
        ],
      ),
    );
  }

  /// Nothing logged: the title and one line, centred, so it cannot be mistaken
  /// for a logged emotion.
  Widget _empty(BuildContext context) {
    final subtitle = hasAnyLogs
        ? '${DateLabels.dayLong(day)} · No entries'
        : 'No happy days logged yet';

    return OutlinedCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Emotions Block', style: AppTextStyles.label),
          const SizedBox(height: AppSpacing.xs),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.secondary(context),
          ),
        ],
      ),
    );
  }

  Widget _top(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Emotions Block', style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.xs),
        Text(
          '${DateLabels.dayLong(day)} · Tap to see entries',
          style: AppTextStyles.caption.secondary(context),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final theme in {for (final log in logs) log.theme})
              ThemeTag(label: theme.label),
          ],
        ),
      ],
    );
  }

  String _bottomText() {
    final note = logs
        .firstWhere((log) => log.note.isNotEmpty, orElse: () => logs.first)
        .note;
    return note.isEmpty ? 'No note for this day.' : '“$note”';
  }
}
