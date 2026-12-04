import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/post_card.dart';
import '../../../widgets/state_message.dart';
import '../../posts/data/post.dart';
import '../../posts/data/post_store.dart';

/// The person's own posts, each with a delete button.
class MyPostsScreen extends StatelessWidget {
  const MyPostsScreen({super.key});

  Future<void> _delete(BuildContext context, Post post) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Delete this post?',
      message: 'It will be removed from the feed for everyone.',
      confirmLabel: 'Delete post',
    );
    if (confirmed) PostStore.instance.delete(post.id);
  }

  @override
  Widget build(BuildContext context) {
    final store = PostStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final posts = store.mine
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

        return PageScaffold(
          title: 'My posts',
          topPadding: AppSpacing.lg,
          children: [
            if (posts.isEmpty)
              const SizedBox(
                height: 420,
                child: StateMessage(
                  icon: CupertinoIcons.square_pencil,
                  title: 'No posts yet',
                  message:
                      'Tap + and choose Post a Hi Six to share how you feel.',
                ),
              ),
            for (final post in posts) ...[
              PostCard(post: post, onDelete: () => _delete(context, post)),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
        );
      },
    );
  }
}
