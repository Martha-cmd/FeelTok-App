import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/loading_view.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/emotion_colors_sheet.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/state_message.dart';
import '../../calendar/data/emotion_log_store.dart';
import '../data/stats_repository.dart';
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
  final StatsRepository _repository = StatsRepository();

  StatsPeriod _period = StatsPeriod.month;
  late Future<EmotionStats> _stats = _fetch();

  @override
  void initState() {
    super.initState();
    // A newly logged emotion changes the figures.
    _store.addListener(_reload);
  }

  @override
  void dispose() {
    _store.removeListener(_reload);
    super.dispose();
  }

  Future<EmotionStats> _fetch() => _repository.fetch(_period, DateTime.now());

  void _reload() {
    setState(() {
      _stats = _fetch();
    });
  }

  void _changePeriod(StatsPeriod period) {
    _period = period;
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Emotions Index',
      trailing: AppIconButton(
        icon: CupertinoIcons.info,
        semanticLabel: 'Emotion colours',
        onPressed: () => showEmotionColorsSheet(context),
      ),
      topPadding: AppSpacing.lg,
      children: [
        PeriodSelector(period: _period, onChanged: _changePeriod),
        const SizedBox(height: AppSpacing.lg),
        FutureBuilder<EmotionStats>(
          future: _stats,
          builder: (context, snapshot) {
            if (snapshot.hasError) return _error();
            final stats = snapshot.data;
            if (stats == null) {
              return const SizedBox(height: 320, child: LoadingView());
            }
            return _figures(context, stats);
          },
        ),
      ],
    );
  }

  Widget _error() {
    return SizedBox(
      height: 360,
      child: StateMessage(
        icon: CupertinoIcons.wifi_exclamationmark,
        title: 'Could not load your index',
        message: 'Check your connection and try again.',
        actionLabel: 'Try again',
        onAction: _reload,
      ),
    );
  }

  Widget _figures(BuildContext context, EmotionStats stats) {
    final periodName = _period == StatsPeriod.week
        ? 'this week'
        : DateLabels.monthName(DateTime.now().month);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StatsSummaryCard(total: stats.total, streak: stats.streak),
        const SizedBox(height: AppSpacing.lg),
        ThemeBarsCard(title: 'Your Hi Six · $periodName', counts: stats.counts),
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
  }
}
