import 'package:flutter/cupertino.dart';

import 'core/routes/app_router.dart';
import 'core/routes/auth_state_notifier.dart';
import 'core/styles/app_theme.dart';
import 'core/styles/theme_controller.dart';
import 'widgets/demo_data_banner.dart';

/// The root of the user app.
class FeelTokApp extends StatefulWidget {
  const FeelTokApp({super.key});

  @override
  State<FeelTokApp> createState() => _FeelTokAppState();
}

class _FeelTokAppState extends State<FeelTokApp> with WidgetsBindingObserver {
  final ThemeController _themeController = ThemeController.instance;
  late final AuthStateNotifier _auth = AuthStateNotifier();
  late final AppRouter _appRouter = AppRouter(_auth);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _themeController.addListener(_refresh);
  }

  @override
  void didChangePlatformBrightness() => _refresh();

  void _refresh() => setState(() {});

  Brightness get _brightness {
    switch (_themeController.mode) {
      case AppThemeMode.light:
        return Brightness.light;
      case AppThemeMode.dark:
        return Brightness.dark;
      case AppThemeMode.system:
        return WidgetsBinding.instance.platformDispatcher.platformBrightness;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _themeController.removeListener(_refresh);
    _appRouter.router.dispose();
    _auth.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoApp.router(
      title: 'FeelTok',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.of(_brightness),
      routerConfig: _appRouter.router,
      builder: (_, child) => DemoDataBanner(child: child!),
    );
  }
}
