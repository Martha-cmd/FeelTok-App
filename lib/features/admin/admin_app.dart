import 'package:flutter/cupertino.dart';

import '../../core/config/dev_flags.dart';
import '../../core/config/env.dart';
import '../../core/styles/app_theme.dart';
import 'admin_router.dart';
import 'screens/setup_required_screen.dart';

class AdminApp extends StatefulWidget {
  const AdminApp({super.key});

  @override
  State<AdminApp> createState() => _AdminAppState();
}

class _AdminAppState extends State<AdminApp> {
  final AdminRouter? _navigation = Env.isConfigured && !DevFlags.mockBackend
      ? AdminRouter()
      : null;

  @override
  void dispose() {
    _navigation?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final theme = AppTheme.of(brightness);
    final navigation = _navigation;
    if (navigation == null) {
      return CupertinoApp(
        title: 'FeelTok Admin',
        debugShowCheckedModeBanner: false,
        theme: theme,
        home: const SetupRequiredScreen(),
      );
    }
    return CupertinoApp.router(
      title: 'FeelTok Admin',
      debugShowCheckedModeBanner: false,
      theme: theme,
      routerConfig: navigation.router,
    );
  }
}
