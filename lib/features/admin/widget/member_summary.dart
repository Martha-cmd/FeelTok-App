import 'package:flutter/cupertino.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/theme_colors.dart';
import '../data/admin_user.dart';
import 'admin_stat_card.dart';

/// Totals across all members. The labels avoid the bare words "Active" and
/// "Suspended" so they are never confused with a member's status badge.
class MemberSummary extends StatelessWidget {
  const MemberSummary({super.key, required this.users});

  final List<AdminUser> users;

  @override
  Widget build(BuildContext context) {
    final active = users.where((user) => user.status == 'active').length;
    final suspended = users.where((user) => user.status == 'suspended').length;
    final posts = users.fold<int>(0, (sum, user) => sum + user.postCount);
    final logs = users.fold<int>(0, (sum, user) => sum + user.logCount);

    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: [
        AdminStatCard(
          icon: CupertinoIcons.person_2,
          value: '${users.length}',
          label: 'Members',
        ),
        AdminStatCard(
          icon: CupertinoIcons.checkmark_seal,
          value: '$active',
          label: 'Active members',
          accent: HiSixTheme.apology.color,
        ),
        AdminStatCard(
          icon: CupertinoIcons.pause_circle,
          value: '$suspended',
          label: 'Suspended members',
          accent: HiSixTheme.appreciation.color,
        ),
        AdminStatCard(
          icon: CupertinoIcons.square_pencil,
          value: '$posts',
          label: 'Posts',
          accent: HiSixTheme.gratitude.color,
        ),
        AdminStatCard(
          icon: CupertinoIcons.smiley,
          value: '$logs',
          label: 'Emotion logs',
          accent: HiSixTheme.mindfulness.color,
        ),
      ],
    );
  }
}
