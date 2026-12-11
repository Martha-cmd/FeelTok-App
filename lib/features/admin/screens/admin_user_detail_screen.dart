import 'package:flutter/cupertino.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/utils/date_labels.dart';
import '../data/admin_activity.dart';
import '../data/admin_repository.dart';
import '../data/admin_user.dart';
import '../widget/activity_tile.dart';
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
        navigationBar: const CupertinoNavigationBar(
          middle: Text('User details'),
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
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppException.from(snapshot.error!).message),
            CupertinoButton(
              onPressed: () => setState(() => _details = _load()),
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }
    final user = snapshot.data!.user;
    if (user == null) return const Center(child: Text('User not found.'));
    final activity = snapshot.data!.activity;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              user.displayName,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: StatusBadge(status: user.status),
            ),
            const SizedBox(height: 12),
            Text('Registered ${DateLabels.isoDate(user.createdAt)}'),
            Text('Posts: ${user.postCount} · Emotion logs: ${user.logCount}'),
            if (user.lastActive case final date?)
              Text('Last active ${DateLabels.isoDate(date)}'),
            const SizedBox(height: 24),
            const Text(
              'Recent activity',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            if (activity.isEmpty) const Text('No recent activity.'),
            for (final entry in activity) ActivityTile(activity: entry),
          ],
        ),
      ),
    );
  }
}
