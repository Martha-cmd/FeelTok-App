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
    return OutlinedCard(
      onTap: logs.isEmpty ? null : onTap,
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

  Widget _top(BuildContext context) {
    final subtitle = logs.isEmpty
        ? (hasAnyLogs
              ? '${DateLabels.dayLong(day)} · No entries'
              : 'No happy days yet')
        : '${DateLabels.dayLong(day)} · Tap to see entries';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Emotions Block', style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.xs),
        Text(subtitle, style: AppTextStyles.caption.secondary(context)),
        if (logs.isNotEmpty) ...[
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
      ],
    );
  }

  String _bottomText() {
    if (logs.isEmpty) {
      return hasAnyLogs
          ? 'Tap a highlighted day to see what you logged.'
          : 'Log a happy emotion and the day will light up here.';
    }
    final note = logs
        .firstWhere((log) => log.note.isNotEmpty, orElse: () => logs.first)
        .note;
    return note.isEmpty ? 'No note for this day.' : '“$note”';
  }
}
