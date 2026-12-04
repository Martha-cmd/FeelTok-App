import 'package:flutter/foundation.dart';

/// Which notifications the person wants. Kept in memory; push notifications
/// themselves are a later release (FA-12).
class NotificationPreferences extends ChangeNotifier {
  NotificationPreferences._();

  static final NotificationPreferences instance = NotificationPreferences._();

  bool _likes = true;
  bool _groupMessages = true;
  bool _dailyReminder = false;

  bool get likes => _likes;
  bool get groupMessages => _groupMessages;
  bool get dailyReminder => _dailyReminder;

  set likes(bool value) => _set(() => _likes = value);
  set groupMessages(bool value) => _set(() => _groupMessages = value);
  set dailyReminder(bool value) => _set(() => _dailyReminder = value);

  void _set(VoidCallback change) {
    change();
    notifyListeners();
  }
}
