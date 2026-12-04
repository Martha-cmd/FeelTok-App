import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';
import '../core/utils/date_labels.dart';
import '../features/posts/data/post.dart';
import 'app_avatar.dart';

/// One post or curated story in a list. Shows a heart, and a delete button
/// when [onDelete] is given.
class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post, this.onLike, this.onDelete});

  final Post post;
  final VoidCallback? onLike;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final kind = post.isCurated ? 'Curated story' : '${post.theme.label} post';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAvatar(name: post.authorName, size: 36),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.authorName, style: AppTextStyles.label),
                    Text(kind, style: AppTextStyles.caption.secondary(context)),
                  ],
                ),
              ),
              Text(
                DateLabels.relative(post.createdAt, DateTime.now()),
                style: AppTextStyles.caption.secondary(context),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (post.title != null) ...[
            Text(post.title!, style: AppTextStyles.headline),
            const SizedBox(height: AppSpacing.xs),
          ],
          Text(post.body, style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (onDelete != null)
                _action(
                  context,
                  icon: CupertinoIcons.delete,
                  label: 'Delete post',
                  onPressed: onDelete,
                ),
              if (onLike != null) _likeButton(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _likeButton(BuildContext context) {
    return Semantics(
      button: true,
      label: post.likedByMe ? 'Remove like' : 'Like',
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        minimumSize: const Size(44, 44),
        onPressed: onLike,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              post.likedByMe ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
              size: 22,
              color: post.likedByMe ? AppColors.red : context.palette.label,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text('${post.likeCount}', style: AppTextStyles.caption),
          ],
        ),
      ),
    );
  }

  Widget _action(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
  }) {
    return Semantics(
      button: true,
      label: label,
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        minimumSize: const Size(44, 44),
        onPressed: onPressed,
        child: Icon(icon, size: 22, color: context.palette.label),
      ),
    );
  }
}
