import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/theme_colors.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/load_gate.dart';
import '../../../widgets/screen_header.dart';
import '../data/emotion_log_store.dart';
import '../domain/calendar_month.dart';
import '../widget/emotions_block.dart';
import '../widget/month_grid.dart';
import '../widget/month_header.dart';

/// The Happiness Calendar tab.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final EmotionLogStore _store = EmotionLogStore.instance;

  late DateTime _month = shiftMonth(DateTime.now(), 0);
  late DateTime _selectedDay = DateLabels.dateOnly(DateTime.now());

  void _changeMonth(int delta) {
    setState(() => _month = shiftMonth(_month, delta));
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: context.palette.background,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ScreenHeader(
              title: 'Happiness Calendar',
              trailing: [
                AppIconButton(
                  icon: CupertinoIcons.chart_bar,
                  semanticLabel: 'Emotions Index',
                  onPressed: () => context.push(AppRoutes.insights),
                ),
              ],
            ),
            Expanded(
              child: LoadGate(
                load: _store.load,
                hasData: () => _store.isLoaded,
                errorTitle: 'Could not load your calendar',
                builder: (_) => ListenableBuilder(
                  listenable: _store,
                  builder: (_, _) => _content(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content() {
    final hasAnyLogs = _store.all.isNotEmpty;
    final logs = _store.logsOn(_selectedDay);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
        AppSizes.tabBarClearance + AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MonthHeader(
            month: _month,
            onPrevious: () => _changeMonth(-1),
            onNext: () => _changeMonth(1),
          ),
          const SizedBox(height: AppSpacing.md),
          MonthGrid(
            month: _month,
            selectedDay: _selectedDay,
            markerColorOn: (day) => _store.themeOn(day)?.color,
            onDaySelected: (day) => setState(() => _selectedDay = day),
          ),
          const SizedBox(height: AppSpacing.xl),
          EmotionsBlock(
            day: _selectedDay,
            logs: logs,
            hasAnyLogs: hasAnyLogs,
            onTap: () =>
                context.push(AppRoutes.dayEntries, extra: _selectedDay),
          ),
          if (!hasAnyLogs) ...[
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: '+ Log your first emotion',
              onPressed: () => context.push(AppRoutes.logEmotion),
            ),
          ],
        ],
      ),
    );
  }
}
