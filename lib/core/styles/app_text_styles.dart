import 'package:flutter/cupertino.dart';

import 'app_colors.dart';
import 'app_palette.dart';

/// Text styles that follow Apple's iOS type scale (Human Interface Guidelines).
/// Geist is a variable font, so each weight is also set on its weight axis.
/// Styles have no colour of their own and take the theme's label colour.
abstract final class AppTextStyles {
  static const String fontFamily = 'Geist';
  static const String logoFontFamily = 'DancingScript';

  static TextStyle _geist(double size, FontWeight weight, {Color? color}) {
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

  /// Screen headings.
  static final TextStyle title = _geist(24, FontWeight.w600);

  /// Headline: navigation bar titles and list titles.
  static final TextStyle headline = _geist(17, FontWeight.w600);

  /// Body: text typed into fields and normal reading text.
  static final TextStyle body = _geist(17, FontWeight.w400);

  /// Button labels. Buttons are green or white, so the text stays black.
  static final TextStyle button = _geist(
    17,
    FontWeight.w600,
    color: AppColors.onAccent,
  );

  /// Subhead: subtitles under headings.
  static final TextStyle subhead = _geist(15, FontWeight.w400);

  /// Subhead, medium: field labels and text links.
  static final TextStyle label = _geist(15, FontWeight.w500);

  /// Footnote: helper text, counters and notices.
  static final TextStyle caption = _geist(13, FontWeight.w400);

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

extension TextStyleColors on TextStyle {
  /// The softer text colour for subtitles and helper text.
  TextStyle secondary(BuildContext context) =>
      copyWith(color: context.palette.secondaryLabel);
}
