import '../../features/calendar/data/emotion_log_store.dart';
import '../../features/groups/data/group_store.dart';
import '../../features/posts/data/post_store.dart';
import '../../features/profile/data/profile_store.dart';

/// Loads and forgets what belongs to the signed-in person.
abstract final class SessionData {
  static Future<void> start() async {
    try {
      await ProfileStore.instance.load();
    } catch (_) {
      // Settings loads the profile again and shows the error there.
    }
  }

  /// So the next person to sign in on this phone sees none of it.
  static void clear() {
    ProfileStore.instance.clear();
    PostStore.instance.clear();
    EmotionLogStore.instance.clear();
    GroupStore.instance.clear();
  }
}
