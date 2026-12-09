import 'package:feeltok/core/constants/hi_six_theme.dart';
import 'package:feeltok/core/styles/app_theme.dart';
import 'package:feeltok/features/feed/screens/feed_screen.dart';
import 'package:feeltok/features/posts/data/post.dart';
import 'package:feeltok/features/posts/data/post_store.dart';
import 'package:feeltok/widgets/post_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Post _story() => Post(
  id: 'c',
  authorName: 'FeelTok',
  theme: HiSixTheme.mindfulness,
  title: 'Three slow breaths',
  body: 'Breathe in for four counts.',
  createdAt: DateTime.now(),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final geist = FontLoader('Geist')
      ..addFont(rootBundle.load('assets/fonts/Geist.ttf'));
    await geist.load();
  });

  Widget app(Widget child) => CupertinoApp(
    theme: AppTheme.of(Brightness.light),
    home: CupertinoPageScaffold(child: SingleChildScrollView(child: child)),
  );

  testWidgets('a curated story shows FeelTok, its title and no like button', (
    tester,
  ) async {
    await tester.pumpWidget(app(PostCard(post: _story())));

    expect(find.text('FeelTok'), findsOneWidget);
    expect(find.text('Three slow breaths'), findsOneWidget);
    expect(find.textContaining('Curated story'), findsOneWidget);
    expect(find.bySemanticsLabel('Like'), findsNothing);
  });

  testWidgets('a member post shows its author and a like button', (
    tester,
  ) async {
    final post = Post(
      id: 'p',
      authorName: 'Dio',
      theme: HiSixTheme.love,
      body: 'Hello',
      createdAt: DateTime.now(),
    );
    await tester.pumpWidget(app(PostCard(post: post, onLike: () {})));

    expect(find.text('Dio'), findsOneWidget);
    expect(find.bySemanticsLabel('Like'), findsOneWidget);
  });

  test('the theme filter applies to posts and curated stories alike', () {
    final store = PostStore.instance;

    final mindful = store.filtered(HiSixTheme.mindfulness);
    expect(mindful.any((p) => p.isCurated), isTrue);
    expect(mindful.every((p) => p.theme == HiSixTheme.mindfulness), isTrue);

    final thanks = store.filtered(HiSixTheme.thankYou);
    expect(thanks.any((p) => p.isCurated), isTrue);
    expect(thanks.any((p) => !p.isCurated), isTrue);
  });

  test('curated stories are mixed into the feed, newest first', () {
    final all = PostStore.instance.filtered(null);

    expect(all.any((p) => p.isCurated), isTrue);
    expect(all.any((p) => !p.isCurated), isTrue);
    for (var i = 1; i < all.length; i++) {
      expect(all[i - 1].createdAt.isBefore(all[i].createdAt), isFalse);
    }
  });

  testWidgets('the feed screen shows a curated story among the posts', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 7000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      CupertinoApp(
        theme: AppTheme.of(Brightness.light),
        home: const FeedScreen(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Three slow breaths'), findsOneWidget);
    expect(find.text('FeelTok'), findsWidgets);
  });
}
