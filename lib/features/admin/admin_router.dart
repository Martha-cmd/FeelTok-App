import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/network/supabase_service.dart';
import '../auth/data/auth_repository.dart';
import 'data/admin_repository.dart';
import 'data/admin_user.dart';
import 'screens/access_denied_screen.dart';
import 'screens/admin_login_screen.dart';
import 'screens/admin_user_detail_screen.dart';
import 'screens/admin_users_screen.dart';

enum _Access { signedOut, checking, allowed, denied, error }

class AdminRouter {
  AdminRouter() {
    final client = SupabaseService.client;
    _subscription = client.auth.onAuthStateChange.listen(
      (state) => _updateUser(state.session?.user.id),
      onError: (Object error) => _setAccess(_Access.error),
    );
    unawaited(_updateUser(client.auth.currentSession?.user.id));
  }

  final _auth = AuthRepository();
  final _repository = AdminRepository();
  final _access = ValueNotifier(_Access.signedOut);
  late final StreamSubscription<AuthState> _subscription;
  String? _userId;
  int _checkNumber = 0;
  bool _disposed = false;

  late final GoRouter router = GoRouter(
    refreshListenable: _access,
    redirect: (context, state) {
      final path = state.uri.path;
      return switch (_access.value) {
        _Access.signedOut => path == '/login' ? null : '/login',
        _Access.checking ||
        _Access.error => path == '/checking' ? null : '/checking',
        _Access.denied => path == '/denied' ? null : '/denied',
        _Access.allowed =>
          path == '/users' || path.startsWith('/users/') ? null : '/users',
      };
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SizedBox.shrink()),
      GoRoute(
        path: '/login',
        builder: (context, state) => AdminLoginScreen(auth: _auth),
      ),
      GoRoute(
        path: '/checking',
        builder: (context, state) => CupertinoPageScaffold(
          navigationBar: const CupertinoNavigationBar(
            middle: Text('FeelTok Admin'),
          ),
          child: Center(
            child: ValueListenableBuilder(
              valueListenable: _access,
              builder: (context, access, child) => access == _Access.error
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('We could not verify your access.'),
                        CupertinoButton(
                          onPressed: () => _updateUser(
                            SupabaseService.client.auth.currentSession?.user.id,
                            force: true,
                          ),
                          child: const Text('Try again'),
                        ),
                      ],
                    )
                  : const CupertinoActivityIndicator(),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/denied',
        builder: (context, state) =>
            AccessDeniedScreen(onSignOut: _auth.signOut),
      ),
      GoRoute(
        path: '/users',
        builder: (context, state) =>
            AdminUsersScreen(repository: _repository, onSignOut: _auth.signOut),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, state) {
              final extra = state.extra;
              return AdminUserDetailScreen(
                repository: _repository,
                userId: state.pathParameters['id']!,
                user: extra is AdminUser ? extra : null,
                onSignOut: _auth.signOut,
              );
            },
          ),
        ],
      ),
    ],
  );

  Future<void> _updateUser(String? userId, {bool force = false}) async {
    if (_disposed ||
        (!force && _userId == userId && _access.value != _Access.error)) {
      return;
    }
    _userId = userId;
    final currentCheck = ++_checkNumber;
    if (userId == null) {
      _setAccess(_Access.signedOut);
      return;
    }
    _setAccess(_Access.checking);
    try {
      final allowed = await _repository.isSuperAdmin(userId);
      if (currentCheck == _checkNumber) {
        _setAccess(allowed ? _Access.allowed : _Access.denied);
      }
    } catch (_) {
      if (currentCheck == _checkNumber) _setAccess(_Access.error);
    }
  }

  void _setAccess(_Access access) {
    if (!_disposed) _access.value = access;
  }

  void dispose() {
    _disposed = true;
    unawaited(_subscription.cancel());
    router.dispose();
    _access.dispose();
  }
}
