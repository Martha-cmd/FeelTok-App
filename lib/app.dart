import 'package:flutter/cupertino.dart';

import 'core/routes/app_router.dart';
import 'core/routes/auth_state_notifier.dart';
import 'core/styles/app_theme.dart';

/// The root of the user app.
class FeelTokApp extends StatefulWidget {
  const FeelTokApp({super.key});

  @override
  State<FeelTokApp> createState() => _FeelTokAppState();
}

class _FeelTokAppState extends State<FeelTokApp> {
  late final AuthStateNotifier _auth = AuthStateNotifier();
  late final AppRouter _appRouter = AppRouter(_auth);

  @override
  void dispose() {
    _appRouter.router.dispose();
    _auth.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoApp.router(
      title: 'FeelTok',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _appRouter.router,
    );
  }
}
