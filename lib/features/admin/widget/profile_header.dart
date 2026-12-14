import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_avatar.dart';
import '../data/admin_user.dart';
import 'status_badge.dart';

/// The member's avatar, name, status and role.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.user});

  final AdminUser user;

  @override
  Widget build(BuildContext context) {
    final role = user.role == 'super_admin' ? 'Super Admin' : 'Member';

    return Row(
      children: [
        AppAvatar(name: user.displayName, size: 64),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(user.displayName, style: AppTextStyles.title),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  StatusBadge(status: user.status),
                  const SizedBox(width: AppSpacing.sm),
                  Text(role, style: AppTextStyles.caption.secondary(context)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
