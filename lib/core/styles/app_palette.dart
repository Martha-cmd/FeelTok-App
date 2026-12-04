import 'package:flutter/cupertino.dart';

/// Colours that change between the light and dark theme.
class AppPalette {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.label,
    required this.secondaryLabel,
    required this.placeholder,
    required this.border,
    required this.separator,
    required this.tint,
  });

  final Color background;
  final Color surface;
  final Color label;
  final Color secondaryLabel;
  final Color placeholder;
  final Color border;
  final Color separator;

  /// A soft green wash, used at the bottom of the splash screen.
  final Color tint;

  static const AppPalette light = AppPalette(
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFF0F0F0),
    label: Color(0xFF000000),
    secondaryLabel: Color(0x99000000),
    placeholder: Color(0x73000000),
    border: Color(0xFF000000),
    separator: Color(0x1F000000),
    tint: Color(0xFFEAFCDF),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF000000),
    surface: Color(0xFF1C1C1E),
    label: Color(0xFFFFFFFF),
    secondaryLabel: Color(0x99FFFFFF),
    placeholder: Color(0x73FFFFFF),
    border: Color(0x66FFFFFF),
    separator: Color(0x33FFFFFF),
    tint: Color(0xFF0F1F0B),
  );

  static AppPalette of(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

extension AppPaletteContext on BuildContext {
  /// The colours for the current light or dark theme.
  AppPalette get palette => AppPalette.of(CupertinoTheme.brightnessOf(this));
}
