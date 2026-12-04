import 'package:flutter/cupertino.dart';

import '../styles/app_spacing.dart';
import '../styles/app_text_styles.dart';
import '../styles/app_theme.dart';

/// Shown instead of the app when the Supabase keys were not passed at build time.
class MissingConfigApp extends StatelessWidget {
  const MissingConfigApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.of(Brightness.light),
      home: CupertinoPageScaffold(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Supabase is not set up', style: AppTextStyles.title),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Copy .env.example to .env, add your Supabase URL and anon key, '
                    'then run: flutter run --dart-define-from-file=.env',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
