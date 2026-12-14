import 'package:flutter/cupertino.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_avatar.dart';
import '../../../widgets/outlined_card.dart';
import '../../../widgets/state_message.dart';
import '../data/admin_activity.dart';
import '../data/admin_repository.dart';
import '../data/admin_user.dart';
import '../widget/activity_tile.dart';
import '../widget/admin_stat_card.dart';
import '../widget/status_badge.dart';
import 'access_denied_screen.dart';

class AdminUserDetailScreen extends StatefulWidget {
  const AdminUserDetailScreen({
    super.key,
    required this.repository,
    required this.userId,
    required this.onSignOut,
    this.user,
  });
  final AdminRepository repository;
  final String userId;
  final AdminUser? user;
  final Future<void> Function() onSignOut;

  @override
  State<AdminUserDetailScreen> createState() => _AdminUserDetailScreenState();
}

class _AdminUserDetailScreenState extends State<AdminUserDetailScreen> {
  late Future<({AdminUser? user, List<AdminActivity> activity})> _details =
      _load();

  Future<({AdminUser? user, List<AdminActivity> activity})> _load() async {
    final user =
        widget.user ??
        (await widget.repository.users())
            .where((user) => user.id == widget.userId)
            .firstOrNull;
    final activity = user == null
        ? <AdminActivity>[]
        : await widget.repository.activity(user.id);
    return (user: user, activity: activity);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _details,
    builder: (context, snapshot) {
      if (snapshot.error is AdminAccessDenied) {
        return AccessDeniedScreen(onSignOut: widget.onSignOut);
      }
      return CupertinoPageScaffold(
        backgroundColor: context.palette.background,
        navigationBar: const CupertinoNavigationBar(
          middle: Text('Member details'),
        ),
        child: SafeArea(child: _body(snapshot)),
      );
    },
  );

  Widget _body(
    AsyncSnapshot<({AdminUser? user, List<AdminActivity> activity})> snapshot,
  ) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(child: CupertinoActivityIndicator());
    }
    if (snapshot.hasError) {
      return StateMessage(
        icon: CupertinoIcons.exclamationmark_triangle,
        title: 'Could not load this member',
        message: AppException.from(snapshot.error!).message,
        actionLabel: 'Try again',
        onAction: () => setState(() => _details = _load()),
      );
    }
    final user = snapshot.data!.user;
    if (user == null) {
      return const StateMessage(
        icon: CupertinoIcons.person_crop_circle_badge_xmark,
        title: 'User not found.',
        message: 'This account may have been deleted.',
      );
    }
    final activity = snapshot.data!.activity;
    final lastActive = user.lastActive;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          children: [
            _profileHeader(user),
            const SizedBox(height: AppSpacing.xl),
            Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                AdminStatCard(
                  icon: CupertinoIcons.square_pencil,
                  value: '${user.postCount}',
                  label: 'Posts',
                  accent: AppColors.yellow,
                ),
                AdminStatCard(
                  icon: CupertinoIcons.smiley,
                  value: '${user.logCount}',
                  label: 'Emotion logs',
                  accent: const Color(0xFFC3B1F0),
                ),
                AdminStatCard(
                  icon: CupertinoIcons.calendar,
                  value: DateLabels.isoDate(user.createdAt),
                  label: 'Registered',
                ),
                AdminStatCard(
                  icon: CupertinoIcons.clock,
                  value: lastActive == null
                      ? 'Never'
                      : DateLabels.isoDate(lastActive),
                  label: 'Last active',
                  accent: const Color(0xFFA8DDF7),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            Row(
              children: [
                Expanded(
                  child: Text('Recent activity', style: AppTextStyles.title),
                ),
                Text(
                  activity.isEmpty ? '' : 'Latest ${activity.length}',
                  style: AppTextStyles.caption.secondary(context),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Posts and emotion logs, newest first. Private group messages '
              'are never shown here.',
              style: AppTextStyles.caption.secondary(context),
            ),
            const SizedBox(height: AppSpacing.md),
            if (activity.isEmpty)
              OutlinedCard(
                child: Text(
                  'No recent activity.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.subhead.secondary(context),
                ),
              )
            else
              OutlinedCard(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Column(
                  children: [
                    for (var i = 0; i < activity.length; i++) ...[
                      if (i > 0)
                        Container(height: 0.5, color: context.palette.separator),
                      ActivityTile(activity: activity[i]),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _profileHeader(AdminUser user) {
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
