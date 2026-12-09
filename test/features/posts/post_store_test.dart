import 'package:feeltok/core/constants/hi_six_theme.dart';
import 'package:feeltok/features/posts/data/post_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final store = PostStore.instance;

  test('a new post appears first and is mine', () async {
    await store.add(theme: HiSixTheme.love, body: '  Hello  ');
    final newest = store.filtered(null).first;

    expect(newest.body, 'Hello');
    expect(newest.isMine, isTrue);
    expect(store.mine, contains(newest));
  });

  test('filtering keeps only the chosen theme', () {
    final filtered = store.filtered(HiSixTheme.gratitude);

    expect(filtered, isNotEmpty);
    expect(
      filtered.every((post) => post.theme == HiSixTheme.gratitude),
      isTrue,
    );
  });

  test('deleting removes the post', () async {
    await store.add(theme: HiSixTheme.apology, body: 'Sorry');
    final post = store.mine.firstWhere((p) => p.body == 'Sorry');
    await store.delete(post.id);

    expect(store.all.any((p) => p.id == post.id), isFalse);
  });

  test('liking toggles the count', () async {
    final post = store.all.first;
    final before = post.likeCount;
    await store.toggleLike(post.id);
    final liked = store.all.firstWhere((p) => p.id == post.id);

    expect(liked.likedByMe, isTrue);
    expect(liked.likeCount, before + 1);
    await store.toggleLike(post.id);
  });
}
