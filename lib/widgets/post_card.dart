import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';
import '../core/utils/date_labels.dart';
import '../features/posts/data/post.dart';
import 'app_avatar.dart';

/// One post or curated story in a list. A post shows its author. A curated
/// story shows FeelTok as the source, with its title and no author. A heart
/// shows when [onLike] is given, and a delete button when [onDelete] is.
class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post, this.onLike, this.onDelete});

  final Post post;
  final VoidCallback? onLike;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final kind = post.isCurated
        ? 'Curated story · ${post.theme.label}'
        : '${post.theme.label} post';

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
              if (post.isCurated)
                const _FeelTokBadge()
              else
                AppAvatar(name: post.authorName, size: 36),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.isCurated ? 'FeelTok' : post.authorName,
                      style: AppTextStyles.label,
                    ),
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
              if (onLike != null)
                _likeButton(context)
              else if (post.likeCount > 0)
                _likeCount(context),
            ],
          ),
        ],
      ),
    );
  }

  /// A read-only count, for lists where the person cannot like (their own
  /// posts), so they can still see who appreciated what they shared.
  Widget _likeCount(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      child: Semantics(
        label: '${post.likeCount} likes',
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                CupertinoIcons.heart_fill,
                size: 22,
                color: AppColors.red,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text('${post.likeCount}', style: AppTextStyles.caption),
            ],
          ),
        ),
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

/// The round mark that stands in for an author on curated stories.
class _FeelTokBadge extends StatelessWidget {
  const _FeelTokBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: AppColors.green,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        CupertinoIcons.sparkles,
        size: 20,
        color: AppColors.onAccent,
      ),
    );
  }
}
