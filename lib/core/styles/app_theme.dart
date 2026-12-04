import 'package:flutter/cupertino.dart';

import 'app_colors.dart';
import 'app_palette.dart';
import 'app_text_styles.dart';

/// The Cupertino theme for the whole app, following Apple's design guidelines.
abstract final class AppTheme {
  static CupertinoThemeData of(Brightness brightness) {
    final palette = AppPalette.of(brightness);

    return CupertinoThemeData(
      brightness: brightness,
      primaryColor: palette.label,
      primaryContrastingColor: AppColors.green,
      scaffoldBackgroundColor: palette.background,
      barBackgroundColor: palette.background,
      textTheme: CupertinoTextThemeData(
        textStyle: AppTextStyles.body.copyWith(color: palette.label),
        actionTextStyle: AppTextStyles.body.copyWith(color: palette.label),
        navTitleTextStyle: AppTextStyles.headline.copyWith(
          color: palette.label,
        ),
      ),
    );
  }
}
