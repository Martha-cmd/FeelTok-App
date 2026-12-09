import 'package:shared_preferences/shared_preferences.dart';

/// Remembers on this device that the onboarding screens have been seen, so they
/// only show once. After that, a signed-out visitor goes straight to sign in.
abstract final class OnboardingFlag {
  static const String _key = 'onboarding_seen';

  static SharedPreferences? _prefs;
  static bool _isSeen = false;

  /// Reads the saved value. Call once before the app starts.
  static Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    _isSeen = _prefs?.getBool(_key) ?? false;
  }

  static bool get isSeen => _isSeen;

  static Future<void> markSeen() async {
    if (_isSeen) return;
    _isSeen = true;
    await _prefs?.setBool(_key, true);
  }

  /// For tests: forget that onboarding was seen.
  static void reset() {
    _isSeen = false;
    _prefs = null;
  }
}
