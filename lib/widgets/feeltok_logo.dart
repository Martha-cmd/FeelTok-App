import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';

/// The "feeltok" wordmark. It is black by default, for the green splash
/// screen; pass [color] to match the theme elsewhere.
class FeelTokLogo extends StatelessWidget {
  const FeelTokLogo({
    super.key,
    this.fontSize = 48,
    this.color = AppColors.black,
  });

  final double fontSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      'feeltok',
      style: AppTextStyles.logo.copyWith(fontSize: fontSize, color: color),
    );
  }
}
