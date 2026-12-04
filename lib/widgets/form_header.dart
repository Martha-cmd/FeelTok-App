import 'package:flutter/cupertino.dart';

import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// Centered title and subtitle at the top of a form screen.
class FormHeader extends StatelessWidget {
  const FormHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: AppTextStyles.title, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.sm),
        Text(
          subtitle,
          style: AppTextStyles.subhead.secondary(context),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
