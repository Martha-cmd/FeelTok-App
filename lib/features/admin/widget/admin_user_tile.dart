import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_avatar.dart';
import '../../../widgets/outlined_card.dart';
import '../data/admin_user.dart';
import 'status_badge.dart';

/// One member in the Super Admin list: avatar, name, registration date,
/// activity counts and status.
class AdminUserTile extends StatelessWidget {
  const AdminUserTile({super.key, required this.user, required this.onTap});
  final AdminUser user;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final secondary = AppTextStyles.caption.secondary(context);
    return Semantics(
      button: true,
      label: 'Open ${user.displayName}',
      child: OutlinedCard(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            AppAvatar(name: user.displayName, size: 44),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.displayName,
                    style: AppTextStyles.headline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Registered ${DateLabels.isoDate(user.createdAt)}',
                    style: secondary,
                  ),
                  Text(
                    '${user.postCount} posts · ${user.logCount} emotion logs',
                    style: secondary,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            StatusBadge(status: user.status),
            const SizedBox(width: AppSpacing.sm),
            Icon(
              CupertinoIcons.chevron_right,
              size: 16,
              color: context.palette.secondaryLabel,
            ),
          ],
        ),
      ),
    );
  }
}
