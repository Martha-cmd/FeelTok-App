import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/state_message.dart';
import '../data/admin_repository.dart';
import '../data/admin_user.dart';
import '../widget/admin_stat_card.dart';
import '../widget/admin_user_tile.dart';
import 'access_denied_screen.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({
    super.key,
    required this.repository,
    required this.onSignOut,
  });
  final AdminRepository repository;
  final Future<void> Function() onSignOut;

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  late Future<List<AdminUser>> _users = widget.repository.users();
  final _search = TextEditingController();
  String _query = '';

  /// Content is centred and kept to a readable width on large screens.
  static const double _maxWidth = 960;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _refresh() => setState(() => _users = widget.repository.users());

  Future<void> _signOut() async {
    try {
      await widget.onSignOut();
    } catch (error) {
      if (!mounted) return;
      await showCupertinoDialog<void>(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          content: Text(AppException.from(error).message),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<AdminUser>>(
    future: _users,
    builder: (context, snapshot) {
      if (snapshot.error is AdminAccessDenied) {
        return AccessDeniedScreen(onSignOut: widget.onSignOut);
      }
      return CupertinoPageScaffold(
        backgroundColor: context.palette.background,
        navigationBar: CupertinoNavigationBar(
          middle: const Text('Super Admin'),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _refresh,
            child: Icon(
              CupertinoIcons.arrow_clockwise,
              size: 20,
              color: context.palette.label,
              semanticLabel: 'Refresh',
            ),
          ),
          trailing: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _signOut,
            child: Text(
              'Sign out',
              style: AppTextStyles.label.copyWith(color: context.palette.label),
            ),
          ),
        ),
        child: SafeArea(child: _body(snapshot)),
      );
    },
  );

  Widget _body(AsyncSnapshot<List<AdminUser>> snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(child: CupertinoActivityIndicator());
    }
    if (snapshot.hasError) {
      return StateMessage(
        icon: CupertinoIcons.exclamationmark_triangle,
        title: 'Could not load members',
        message: AppException.from(snapshot.error!).message,
        actionLabel: 'Try again',
        onAction: _refresh,
      );
    }
    final users = snapshot.data!;
    if (users.isEmpty) {
      return const StateMessage(
        icon: CupertinoIcons.person_2,
        title: 'No members yet',
        message: 'Registered users will appear here once they join FeelTok.',
      );
    }

    final query = _query.trim().toLowerCase();
    final shown = query.isEmpty
        ? users
        : users
              .where((user) => user.displayName.toLowerCase().contains(query))
              .toList();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          children: [
            Text('Members', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Monitor everyone registered on FeelTok and open a member to '
              'see their recent posts and emotion logs.',
              style: AppTextStyles.subhead.secondary(context),
            ),
            const SizedBox(height: AppSpacing.xl),
            _summary(users),
            const SizedBox(height: AppSpacing.xl),
            CupertinoSearchTextField(
              controller: _search,
              placeholder: 'Search members by name',
              style: AppTextStyles.body.copyWith(color: context.palette.label),
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              query.isEmpty
                  ? '${users.length} registered '
                        '${users.length == 1 ? 'user' : 'users'}'
                  : '${shown.length} of ${users.length} users',
              style: AppTextStyles.caption.secondary(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (shown.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
                child: Text(
                  'No members match "${_query.trim()}".',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.subhead.secondary(context),
                ),
              ),
            for (final user in shown) ...[
              AdminUserTile(
                user: user,
                onTap: () => context.push(
                  '/users/${Uri.encodeComponent(user.id)}',
                  extra: user,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ],
        ),
      ),
    );
  }

  /// Totals across all members. The labels avoid the bare words "Active" and
  /// "Suspended" so they are never confused with a member's status badge.
  Widget _summary(List<AdminUser> users) {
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
          accent: const Color(0xFFA8DDF7),
        ),
        AdminStatCard(
          icon: CupertinoIcons.pause_circle,
          value: '$suspended',
          label: 'Suspended members',
          accent: const Color(0xFFFFB366),
        ),
        AdminStatCard(
          icon: CupertinoIcons.square_pencil,
          value: '$posts',
          label: 'Posts',
          accent: AppColors.yellow,
        ),
        AdminStatCard(
          icon: CupertinoIcons.smiley,
          value: '$logs',
          label: 'Emotion logs',
          accent: const Color(0xFFC3B1F0),
        ),
      ],
    );
  }
}
