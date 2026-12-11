import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../data/admin_repository.dart';
import '../data/admin_user.dart';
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
        navigationBar: CupertinoNavigationBar(
          middle: const Text('Registered users'),
          trailing: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _signOut,
            child: const Text('Sign out'),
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
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppException.from(snapshot.error!).message),
            CupertinoButton(
              onPressed: _refresh,
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }
    final users = snapshot.data!;
    if (users.isEmpty) return const Center(child: Text('No registered users.'));
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: users.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final user = users[index];
            return AdminUserTile(
              user: user,
              onTap: () => context.push(
                '/users/${Uri.encodeComponent(user.id)}',
                extra: user,
              ),
            );
          },
        ),
      ),
    );
  }
}
