import 'package:flutter/foundation.dart';

/// The signed-in person's profile, kept in memory while the backend is mocked.
class ProfileStore extends ChangeNotifier {
  ProfileStore._();

  static final ProfileStore instance = ProfileStore._();

  String _displayName = 'Amara';
  String _email = 'amara@example.com';
  String _story = 'A teacher who loves saying thank you.';

  String get displayName => _displayName;
  String get email => _email;
  String get story => _story;

  void update({String? displayName, String? email, String? story}) {
    _displayName = displayName?.trim() ?? _displayName;
    _email = email?.trim() ?? _email;
    _story = story?.trim() ?? _story;
    notifyListeners();
  }
}
