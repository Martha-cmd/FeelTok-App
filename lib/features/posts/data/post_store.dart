import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../../core/constants/hi_six_theme.dart';
import '../../calendar/data/emotion_log_store.dart';
import '../../profile/data/profile_store.dart';
import 'post.dart';
import 'post_repository.dart';

/// The posts the screens show. With the mock backend they are made up and kept
/// in memory; otherwise they come from Supabase.
class PostStore extends ChangeNotifier {
  PostStore._();

  static final PostStore instance = PostStore._();

  static const int pageSize = 20;

  final PostRepository _repository = PostRepository();

  late List<Post> _posts = _initialPosts();
  List<Post> _mine = [];
  HiSixTheme? _theme;
  bool _hasMore = false;
  bool _isLoadingMore = false;
  bool _mineLoaded = false;

  /// Counts feed requests, so a slow, outdated answer is ignored.
  int _request = 0;

  List<Post> get all => List.unmodifiable(_posts);

  List<Post> get mine => DevFlags.mockBackend
      ? _posts.where((post) => post.isMine).toList()
      : List.of(_mine);

  bool get isMineLoaded => DevFlags.mockBackend || _mineLoaded;

  /// Newest first, optionally only one theme.
  List<Post> filtered(HiSixTheme? theme) {
    final items = theme == null
        ? _posts
        : _posts.where((post) => post.theme == theme);
    return items.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Fetches the first page of the feed.
  Future<void> load({HiSixTheme? theme}) async {
    if (DevFlags.mockBackend) return DevFlags.simulateNetwork();

    final request = ++_request;
    final page = await _repository.feed(limit: pageSize, theme: theme);
    if (request != _request) return;

    _theme = theme;
    _posts = page;
    _hasMore = page.length == pageSize;
    notifyListeners();
  }

  /// Fetches the next page when the person nears the end of the list.
  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore || _posts.isEmpty) return;
    _isLoadingMore = true;
    final request = _request;
    try {
      final page = await _repository.feed(
        limit: pageSize,
        theme: _theme,
        before: filtered(null).last.createdAt,
      );
      if (request != _request) return;
      _posts = [..._posts, ...page];
      _hasMore = page.length == pageSize;
      notifyListeners();
    } finally {
      _isLoadingMore = false;
    }
  }

  Future<void> loadMine() async {
    if (DevFlags.mockBackend) return;
    _mine = await _repository.mine();
    _mineLoaded = true;
    notifyListeners();
  }

  /// Posts to the feed and logs the same emotion for [day] (today by default).
  Future<void> add({
    required HiSixTheme theme,
    required String body,
    DateTime? day,
  }) async {
    final date = day ?? DateTime.now();
    final Post post;
    if (DevFlags.mockBackend) {
      await EmotionLogStore.instance.add(theme: theme, date: date, note: body);
      post = Post(
        id: 'p${DateTime.now().microsecondsSinceEpoch}',
        authorName: ProfileStore.instance.displayName,
        theme: theme,
        body: body.trim(),
        createdAt: DateTime.now(),
        isMine: true,
      );
    } else {
      post = await _repository.create(
        theme: theme,
        body: body.trim(),
        day: date,
      );
      _mine = [post, ..._mine];
      // The database logged the emotion too; fetch it for the calendar.
      await EmotionLogStore.instance.refresh();
    }
    _posts = [post, ..._posts];
    notifyListeners();
  }

  /// Deleting a post does not delete the emotion log it created: that is the
  /// person's own record of the day.
  Future<void> delete(String id) async {
    if (!DevFlags.mockBackend) await _repository.delete(id);
    _posts = _posts.where((post) => post.id != id).toList();
    _mine = _mine.where((post) => post.id != id).toList();
    notifyListeners();
  }

  /// Shows the like at once, then saves it. If saving fails, the like is taken
  /// back and the error is thrown for the screen to explain.
  Future<void> toggleLike(String id) async {
    final before = _posts.where((post) => post.id == id).firstOrNull;
    if (before == null) return;
    _replace(before.toggleLike());

    if (DevFlags.mockBackend) return;
    try {
      await _repository.setLiked(id, liked: !before.likedByMe);
    } catch (_) {
      _replace(before);
      rethrow;
    }
  }

  /// Swaps in a changed post in both lists.
  void _replace(Post post) {
    _posts = [for (final p in _posts) p.id == post.id ? post : p];
    _mine = [for (final p in _mine) p.id == post.id ? post : p];
    notifyListeners();
  }

  void clear() {
    _request++;
    _posts = _initialPosts();
    _mine = [];
    _theme = null;
    _hasMore = false;
    _mineLoaded = false;
    notifyListeners();
  }

  static List<Post> _initialPosts() =>
      DevFlags.mockBackend ? _samplePosts() : [];

  static List<Post> _samplePosts() {
    final now = DateTime.now();
    return [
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
      Post(
        id: 'c2',
        authorName: 'FeelTok',
        theme: HiSixTheme.thankYou,
        title: 'Say the name',
        body:
            'A thank you lands better when you say who it is for and what they did. Try it once today.',
        createdAt: now.subtract(const Duration(days: 3)),
      ),
      Post(
        id: 'c3',
        authorName: 'FeelTok',
        theme: HiSixTheme.apology,
        title: 'An apology without a but',
        body:
            'Say what happened and how you will do better. Leave out the explanation until they ask for it.',
        createdAt: now.subtract(const Duration(days: 4)),
      ),
    ];
  }
}
