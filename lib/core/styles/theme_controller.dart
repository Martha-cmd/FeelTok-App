import 'package:flutter/foundation.dart';

enum AppThemeMode { system, light, dark }

/// Holds the person's choice of System, Light or Dark. The choice is kept
/// only while the app is open.
class ThemeController extends ChangeNotifier {
  ThemeController._();

  static final ThemeController instance = ThemeController._();

  AppThemeMode _mode = AppThemeMode.system;

  AppThemeMode get mode => _mode;

  void setMode(AppThemeMode mode) {
    if (mode == _mode) return;
    _mode = mode;
    notifyListeners();
  }
}
