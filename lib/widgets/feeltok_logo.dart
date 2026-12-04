import 'package:flutter/cupertino.dart';

import '../core/styles/app_text_styles.dart';

/// The "feeltok" wordmark.
class FeelTokLogo extends StatelessWidget {
  const FeelTokLogo({super.key, this.fontSize = 48});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      'feeltok',
      style: AppTextStyles.logo.copyWith(fontSize: fontSize),
    );
  }
}
