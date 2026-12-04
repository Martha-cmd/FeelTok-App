import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../../core/constants/hi_six_theme.dart';
import '../../profile/data/profile_store.dart';
import 'post.dart';

/// Holds the posts in memory while the backend is mocked.
class PostStore extends ChangeNotifier {
  PostStore._() {
    final now = DateTime.now();
    _posts = [
      Post(
        id: 'p1',
        authorName: 'Dio',
        theme: HiSixTheme.gratitude,
        body: 'I feel so grateful for everyone who showed up for me today.',
        createdAt: now.subtract(const Duration(hours: 2)),
        likeCount: 4,
      ),
      Post(
        id: 'p2',
        authorName: 'Ken',
        theme: HiSixTheme.apology,
        body:
            'I am sorry I missed your call last night. I should have made time.',
        createdAt: now.subtract(const Duration(hours: 5)),
        likeCount: 2,
      ),
      Post(
        id: 'c1',
        authorName: 'FeelTok',
        theme: HiSixTheme.mindfulness,
        title: 'Three slow breaths',
        body:
            'Before you reply to a hard message, breathe in for four counts and out for six. Do it three times. The reply you write after will be kinder.',
        createdAt: now.subtract(const Duration(hours: 9)),
        likeCount: 11,
      ),
      Post(
        id: 'p3',
        authorName: 'Mrs Okafor',
        theme: HiSixTheme.love,
        body: 'My grandchildren called today and the whole house felt warmer.',
        createdAt: now.subtract(const Duration(days: 1, hours: 3)),
        likeCount: 8,
      ),
      Post(
        id: 'p4',
        authorName: 'Tunde',
        theme: HiSixTheme.appreciation,
        body:
            'Appreciating my team today. They carried a hard week without complaint.',
        createdAt: now.subtract(const Duration(days: 2)),
        likeCount: 3,
      ),
      Post(
        id: 'p5',
        authorName: 'Amara',
        theme: HiSixTheme.thankYou,
        body: 'Thank you to my mentor for believing in me before I did.',
        createdAt: now.subtract(const Duration(days: 3)),
        likeCount: 6,
      ),
    ];
  }

  static final PostStore instance = PostStore._();

  late List<Post> _posts;

  List<Post> get all => List.unmodifiable(_posts);

  List<Post> get mine => _posts.where((post) => post.isMine).toList();

  /// Newest first, optionally only one theme.
  List<Post> filtered(HiSixTheme? theme) {
    final items = theme == null
        ? _posts
        : _posts.where((post) => post.theme == theme);
    return items.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Simulates fetching the feed.
  Future<void> load() => DevFlags.simulateNetwork();

  void add({required HiSixTheme theme, required String body}) {
    _posts.add(
      Post(
        id: 'p${DateTime.now().microsecondsSinceEpoch}',
        authorName: ProfileStore.instance.displayName,
        theme: theme,
        body: body.trim(),
        createdAt: DateTime.now(),
        isMine: true,
      ),
    );
    notifyListeners();
  }

  void delete(String id) {
    _posts.removeWhere((post) => post.id == id);
    notifyListeners();
  }

  void toggleLike(String id) {
    final index = _posts.indexWhere((post) => post.id == id);
    if (index == -1) return;
    _posts[index] = _posts[index].toggleLike();
    notifyListeners();
  }
}
