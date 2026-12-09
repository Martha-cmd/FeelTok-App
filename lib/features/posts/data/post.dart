import '../../../core/constants/hi_six_theme.dart';

/// A short public message under one Hi Six theme, or a curated story from
/// FeelTok (which has a title and no author).
class Post {
  const Post({
    required this.id,
    required this.authorName,
    required this.theme,
    required this.body,
    required this.createdAt,
    this.title,
    this.isMine = false,
    this.likeCount = 0,
    this.likedByMe = false,
  });

  /// A row of the `feed_items` view.
  factory Post.fromRow(Map<String, dynamic> row, {required String myId}) {
    return Post(
      id: row['id'] as String,
      authorName: row['author_name'] as String,
      theme: HiSixTheme.values.byName(row['theme'] as String),
      body: row['body'] as String,
      title: row['title'] as String?,
      createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
      isMine: row['author_id'] == myId,
      likeCount: (row['like_count'] as num?)?.toInt() ?? 0,
      likedByMe: row['liked_by_me'] as bool? ?? false,
    );
  }

  final String id;
  final String authorName;
  final HiSixTheme theme;
  final String body;
  final DateTime createdAt;

  /// Only curated stories have a title.
  final String? title;
  final bool isMine;
  final int likeCount;
  final bool likedByMe;

  bool get isCurated => title != null;

  Post toggleLike() => Post(
    id: id,
    authorName: authorName,
    theme: theme,
    body: body,
    createdAt: createdAt,
    title: title,
    isMine: isMine,
    likeCount: likedByMe ? likeCount - 1 : likeCount + 1,
    likedByMe: !likedByMe,
  );
}
