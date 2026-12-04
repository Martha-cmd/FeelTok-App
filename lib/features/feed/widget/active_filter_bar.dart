import 'package:flutter/cupertino.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';

/// Shows which theme the feed is filtered by, with a Clear button.
class ActiveFilterBar extends StatelessWidget {
  const ActiveFilterBar({
    super.key,
    required this.theme,
    required this.onClear,
  });

  final HiSixTheme theme;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Showing ${theme.label} posts',
              style: AppTextStyles.subhead.secondary(context),
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(44, 44),
            onPressed: onClear,
            child: Text('Clear', style: AppTextStyles.label),
          ),
        ],
      ),
    );
  }
}
