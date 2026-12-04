import 'package:flutter/cupertino.dart';

/// Brand colours from the Figma file. They look the same in light and dark.
/// Colours that change with the theme are in [AppPalette].
abstract final class AppColors {
  static const Color green = Color(0xFFA2FD7B);
  static const Color yellow = Color(0xFFFFD000);
  static const Color red = Color(0xFFFB1717);
  static const Color avatarPink = Color(0xFFEBA1A1);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);

  /// Text and icons that sit on green or yellow stay black in both themes.
  static const Color onAccent = black;
}
