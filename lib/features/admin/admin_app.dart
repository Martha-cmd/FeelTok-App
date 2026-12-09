import 'package:flutter/cupertino.dart';

import '../../core/styles/app_palette.dart';
import '../../core/styles/app_text_styles.dart';
import '../../core/styles/app_theme.dart';

/// The root of the Super Admin web panel (FA-11). The screens (admin login,
/// users list and user detail) are built under FA-11 and replace the
/// placeholder below. The server only returns admin data to a Super Admin, so
/// every screen must also handle being refused.
class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;

    return CupertinoApp(
      title: 'FeelTok Admin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.of(brightness),
      home: const _Placeholder(),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: context.palette.background,
      child: Center(child: Text('FeelTok Admin', style: AppTextStyles.title)),
    );
  }
}
