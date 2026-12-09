import 'package:flutter/painting.dart';

import '../constants/hi_six_theme.dart';
import 'app_colors.dart';

/// The colour that stands for each Hi Six theme, such as on the calendar. All
/// are light enough for black text, in both light and dark mode.
extension HiSixThemeColor on HiSixTheme {
  Color get color => switch (this) {
    HiSixTheme.love => AppColors.avatarPink,
    HiSixTheme.gratitude => AppColors.yellow,
    HiSixTheme.apology => const Color(0xFFA8DDF7),
    HiSixTheme.appreciation => const Color(0xFFFFB366),
    HiSixTheme.mindfulness => const Color(0xFFC3B1F0),
    HiSixTheme.thankYou => AppColors.green,
  };
}
