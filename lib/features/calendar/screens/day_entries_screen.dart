import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/outlined_card.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/state_message.dart';
import '../data/emotion_log_store.dart';

/// Every emotion logged on one day.
class DayEntriesScreen extends StatelessWidget {
  const DayEntriesScreen({super.key, required this.day});

  final DateTime day;

  @override
  Widget build(BuildContext context) {
    final store = EmotionLogStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final logs = store.logsOn(day);

        return PageScaffold(
          title: DateLabels.dayLong(day),
          topPadding: AppSpacing.lg,
          children: [
            if (logs.isEmpty)
              const SizedBox(
                height: 320,
                child: StateMessage(
                  icon: CupertinoIcons.calendar,
                  title: 'Nothing logged',
                  message: 'You have not logged an emotion on this day.',
                ),
              ),
            for (final log in logs) ...[
              OutlinedCard(
                padding: const EdgeInsets.all(AppSpacing.md),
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
                      DateLabels.time(log.createdAt),
                      style: AppTextStyles.caption.secondary(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: logs.isEmpty
                  ? '+ Log an emotion'
                  : '+ Log another emotion',
              onPressed: () => context.push(AppRoutes.logEmotion, extra: day),
            ),
          ],
        );
      },
    );
  }
}
