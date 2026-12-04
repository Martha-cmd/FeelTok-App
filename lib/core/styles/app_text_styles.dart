import 'package:flutter/cupertino.dart';

import 'app_colors.dart';

/// Text styles that follow Apple's iOS type scale (Human Interface Guidelines):
/// Screen headings and onboarding headlines 24, Body and Headline 17, Subhead 15, Footnote 13.
/// Geist is a variable font, so each weight is also set on its weight axis.
abstract final class AppTextStyles {
  static const String fontFamily = 'Geist';
  static const String logoFontFamily = 'DancingScript';

  static TextStyle _geist(
    double size,
    FontWeight weight, {
    Color color = AppColors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      fontVariations: [FontVariation('wght', weight.value.toDouble())],
      color: color,
    );
  }

  /// Onboarding headlines.
  static final TextStyle onboardingTitle = _geist(24, FontWeight.w700);

  /// Form screen headings.
  static final TextStyle title = _geist(24, FontWeight.w600);

  /// Body: text typed into fields and normal reading text.
  static final TextStyle body = _geist(17, FontWeight.w400);

  /// Headline (semibold): text inside buttons, as on iOS.
  static final TextStyle button = _geist(17, FontWeight.w600);

  /// Subhead: subtitles under headings.
  static final TextStyle subhead = _geist(
    15,
    FontWeight.w400,
    color: AppColors.textSecondary,
  );

  /// Subhead, medium: field labels and text links.
  static final TextStyle label = _geist(15, FontWeight.w500);

  /// Footnote: helper text, counters and notices.
  static final TextStyle caption = _geist(
    13,
    FontWeight.w400,
    color: AppColors.textSecondary,
  );

  /// Tab bar labels sit at 11, the smallest size Apple allows.
  static final TextStyle tabLabel = _geist(11, FontWeight.w500);

  static final TextStyle error = _geist(
    13,
    FontWeight.w400,
    color: AppColors.red,
  );

  static final TextStyle logo = TextStyle(
    fontFamily: logoFontFamily,
    fontSize: 48,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );
}
