import 'package:flutter/cupertino.dart';

import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// The heading row at the top of a tab screen: a title with optional buttons
/// on the right.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    this.trailing = const [],
  });

  final String title;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles.title)),
          ...trailing,
        ],
      ),
    );
  }
}
