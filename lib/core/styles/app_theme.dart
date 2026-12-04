import 'package:flutter/cupertino.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// The Cupertino theme for the whole app, following Apple's design guidelines.
abstract final class AppTheme {
  static final CupertinoThemeData light = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.black,
    primaryContrastingColor: AppColors.green,
    scaffoldBackgroundColor: AppColors.white,
    barBackgroundColor: AppColors.white,
    textTheme: CupertinoTextThemeData(
      textStyle: AppTextStyles.body,
      actionTextStyle: AppTextStyles.body,
      navTitleTextStyle: AppTextStyles.title,
    ),
  );
}
