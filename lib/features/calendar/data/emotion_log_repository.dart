import '../../../core/constants/hi_six_theme.dart';
import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';
import '../../../core/utils/date_labels.dart';
import 'emotion_log.dart';

/// Reads and writes the signed-in person's emotion logs.
class EmotionLogRepository {
  /// Filtered by user as well as by Row Level Security, because a Super Admin
  /// is allowed to read everyone's logs.
  Future<List<EmotionLog>> mine() {
    return guard(() async {
      final rows = await SupabaseService.client
          .from('emotion_logs')
          .select()
          .eq('user_id', SupabaseService.userId)
          .order('log_date', ascending: false);
      return [for (final row in rows) EmotionLog.fromRow(row)];
    });
  }

  Future<EmotionLog> create({
    required HiSixTheme theme,
    required DateTime date,
    required String note,
  }) {
    return guard(() async {
      final row = await SupabaseService.client
          .from('emotion_logs')
          .insert({
            'theme': theme.name,
            'log_date': DateLabels.isoDate(date),
            'note': note,
          })
          .select()
          .single();
      return EmotionLog.fromRow(row);
    });
  }
}
