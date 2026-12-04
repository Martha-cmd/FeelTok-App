/// Spacing steps used for padding and gaps.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Corner radii.
abstract final class AppRadii {
  static const double card = 8;
  static const double input = 20;
  static const double bar = 40;
}

/// Fixed control sizes. Touch targets are at least 44 high.
abstract final class AppSizes {
  static const double controlHeight = 44;
  static const double tabBarWidth = 340;
  static const double tabBarHeight = 64;
  static const double addButton = 52;

  /// Space to leave at the bottom of a tab screen so the floating bar does
  /// not cover the last item.
  static const double tabBarClearance = tabBarHeight + 48;
  static const double inputBorderWidth = 0.5;
}
