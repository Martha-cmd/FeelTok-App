import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../../core/constants/hi_six_theme.dart';
import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';
import '../../../core/utils/date_labels.dart';
import '../../calendar/data/emotion_log_store.dart';
import '../domain/emotion_stats.dart';

/// Figures for the Emotions Index. The database does the counting (FA-9); the
/// mock backend counts the sample logs with the same rules.
class StatsRepository {
  Future<EmotionStats> fetch(StatsPeriod period, DateTime today) {
    if (DevFlags.mockBackend) {
      return SynchronousFuture(
        EmotionStats.compute(
          EmotionLogStore.instance.all,
          today: today,
          period: period,
        ),
      );
    }

    return guard(() async {
      final day = DateLabels.isoDate(today);
      final rows =
          await SupabaseService.client.rpc(
                'emotion_counts',
                params: {'period': period.name, 'today': day},
              )
              as List<dynamic>;
      final streak =
          await SupabaseService.client.rpc(
                'emotion_streak',
                params: {'today': day},
              )
              as int;

      final counts = {for (final theme in HiSixTheme.values) theme: 0};
      for (final row in rows.cast<Map<String, dynamic>>()) {
        final theme = HiSixTheme.values.byName(row['theme'] as String);
        counts[theme] = row['total'] as int;
      }

      return EmotionStats(
        total: counts.values.fold(0, (sum, count) => sum + count),
        counts: counts,
        streak: streak,
      );
    });
  }
}
