import '../../../core/constants/hi_six_theme.dart';
import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';
import '../../../core/utils/date_labels.dart';
import 'post.dart';

/// Reads and writes posts in Supabase.
class PostRepository {
  /// Members' posts, newest first. [before] fetches the next page.
  Future<List<Post>> feed({
    required int limit,
    HiSixTheme? theme,
    DateTime? before,
  }) {
    return guard(() async {
      // Rows without an author are FeelTok's tips, which live in Notifications.
      var query = SupabaseService.client
          .from('feed_items')
          .select()
          .not('author_id', 'is', null);
      if (theme != null) query = query.eq('theme', theme.name);
      if (before != null) {
        query = query.lt('created_at', before.toUtc().toIso8601String());
      }
      final rows = await query
          .order('created_at', ascending: false)
          .limit(limit);
      return _posts(rows);
    });
  }

  Future<List<Post>> mine() {
    return guard(() async {
      final rows = await SupabaseService.client
          .from('feed_items')
          .select()
          .eq('author_id', SupabaseService.userId)
          .order('created_at', ascending: false);
      return _posts(rows);
    });
  }

  /// Creates the post and the emotion log for [day] in one step, so the
  /// calendar and the Emotions Index count it.
  Future<Post> create({
    required HiSixTheme theme,
    required String body,
    required DateTime day,
  }) {
    return guard(() async {
      final row = await SupabaseService.client.rpc(
        'create_post',
        params: {
          'post_theme': theme.name,
          'post_body': body,
          'post_day': DateLabels.isoDate(day),
        },
      );
      return Post.fromRow(
        row as Map<String, dynamic>,
        myId: SupabaseService.userId,
      );
    });
  }

  /// Adds or removes the signed-in person's like. The database keeps one like
  /// per person per post and counts them in the feed.
  Future<void> setLiked(String postId, {required bool liked}) {
    return guard(() async {
      final likes = SupabaseService.client.from('post_likes');
      if (liked) {
        await likes.upsert(
          {'post_id': postId},
          onConflict: 'post_id,user_id',
          ignoreDuplicates: true,
        );
      } else {
        await likes
            .delete()
            .eq('post_id', postId)
            .eq('user_id', SupabaseService.userId);
      }
    });
  }

  Future<void> delete(String id) {
    return guard(
      () => SupabaseService.client.from('posts').delete().eq('id', id),
    );
  }

  List<Post> _posts(List<Map<String, dynamic>> rows) => [
    for (final row in rows) Post.fromRow(row, myId: SupabaseService.userId),
  ];
}
