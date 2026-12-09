import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../../widgets/emotion_colors_sheet.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/run_with_alert.dart';
import '../../../widgets/state_message.dart';
import '../data/emotion_log.dart';
import '../data/emotion_log_store.dart';
import '../widget/log_entry_card.dart';

/// Every emotion logged on one day.
class DayEntriesScreen extends StatelessWidget {
  const DayEntriesScreen({super.key, required this.day});

  final DateTime day;

  Future<void> _delete(BuildContext context, EmotionLog log) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Delete this emotion?',
      message:
          'It will be removed from your calendar and your Emotions Index. '
          'This cannot be undone.',
      confirmLabel: 'Delete',
    );
    if (!confirmed || !context.mounted) return;
    await runWithAlert(context, () => EmotionLogStore.instance.delete(log.id));
  }

  @override
  Widget build(BuildContext context) {
    final store = EmotionLogStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final logs = store.logsOn(day);

        return PageScaffold(
          title: DateLabels.dayLong(day),
          trailing: AppIconButton(
            icon: CupertinoIcons.info,
            semanticLabel: 'Emotion colours',
            onPressed: () => showEmotionColorsSheet(context),
          ),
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
              LogEntryCard(
                log: log,
                onDelete: log.deletableFor(DateTime.now()) == null
                    ? null
                    : () => _delete(context, log),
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
