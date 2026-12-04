import 'package:flutter/cupertino.dart';

import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// An empty tab screen shown until the feature for that tab is built.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: AppTextStyles.title),
              const SizedBox(height: AppSpacing.sm),
              Text('Coming soon', style: AppTextStyles.caption),
            ],
          ),
        ),
      ),
    );
  }
}
