import '../../../core/constants/hi_six_theme.dart';
import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';
import 'post.dart';

/// Reads and writes posts in Supabase.
class PostRepository {
  /// Posts and curated stories, newest first. [before] fetches the next page.
  Future<List<Post>> feed({
    required int limit,
    HiSixTheme? theme,
    DateTime? before,
  }) {
    return guard(() async {
      var query = SupabaseService.client.from('feed_items').select();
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

  Future<Post> create({required HiSixTheme theme, required String body}) {
    return guard(() async {
      final row = await SupabaseService.client
          .from('posts')
          .insert({'theme': theme.name, 'body': body})
          .select('*, profiles(display_name)')
          .single();
      return Post.fromRow({
        ...row,
        'author_name': (row['profiles'] as Map)['display_name'],
      }, myId: SupabaseService.userId);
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
