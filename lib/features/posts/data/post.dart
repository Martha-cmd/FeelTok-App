import '../../../core/constants/hi_six_theme.dart';

/// A short public message under one Hi Six theme, or a curated story.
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
