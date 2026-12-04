import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/page_scaffold.dart';
import '../../calendar/data/emotion_log_store.dart';
import '../domain/emotion_stats.dart';
import '../widget/period_selector.dart';
import '../widget/stats_summary_card.dart';
import '../widget/theme_bars_card.dart';

/// How often each emotion was logged, for this week or this month.
class EmotionsIndexScreen extends StatefulWidget {
  const EmotionsIndexScreen({super.key});

  @override
  State<EmotionsIndexScreen> createState() => _EmotionsIndexScreenState();
}

class _EmotionsIndexScreenState extends State<EmotionsIndexScreen> {
  final EmotionLogStore _store = EmotionLogStore.instance;

  StatsPeriod _period = StatsPeriod.month;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _store,
      builder: (context, _) {
        final now = DateTime.now();
        final stats = EmotionStats.compute(
          _store.all,
          today: now,
          period: _period,
        );
        final periodName = _period == StatsPeriod.week
            ? 'this week'
            : DateLabels.monthName(now.month);

        return PageScaffold(
          title: 'Emotions Index',
          topPadding: AppSpacing.lg,
          children: [
            PeriodSelector(
              period: _period,
              onChanged: (period) => setState(() => _period = period),
            ),
            const SizedBox(height: AppSpacing.lg),
            StatsSummaryCard(total: stats.total, streak: stats.streak),
            const SizedBox(height: AppSpacing.lg),
            ThemeBarsCard(
              title: 'Your Hi Six · $periodName',
              counts: stats.counts,
            ),
            if (stats.total == 0) ...[
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Nothing logged $periodName yet. Log an emotion to see your pattern.',
                textAlign: TextAlign.center,
                style: AppTextStyles.subhead.secondary(context),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: '+ Log an emotion',
                onPressed: () => context.push(AppRoutes.logEmotion),
              ),
            ],
          ],
        );
      },
    );
  }
}
