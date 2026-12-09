import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../../core/network/supabase_service.dart';
import 'profile_repository.dart';

/// The signed-in person's profile.
class ProfileStore extends ChangeNotifier {
  ProfileStore._();

  static final ProfileStore instance = ProfileStore._();

  final ProfileRepository _repository = ProfileRepository();

  String _displayName = DevFlags.mockBackend ? 'Amara' : '';
  String _email = DevFlags.mockBackend ? 'amara@example.com' : '';
  String _story = DevFlags.mockBackend
      ? 'A teacher who loves saying thank you.'
      : '';
  bool _isLoaded = false;

  bool get isLoaded => DevFlags.mockBackend || _isLoaded;
  String get displayName => _displayName;
  String get email => _email;
  String get story => _story;

  Future<void> load() async {
    if (DevFlags.mockBackend) return;
    final profile = await _repository.mine();
    _displayName = profile.name;
    _story = profile.story;
    // The email belongs to Supabase Auth, not the public profile.
    _email = SupabaseService.client.auth.currentUser?.email ?? '';
    _isLoaded = true;
    notifyListeners();
  }

  /// Saves the editable parts of the profile.
  Future<void> save({
    required String displayName,
    required String story,
  }) async {
    if (!DevFlags.mockBackend) {
      await _repository.update(name: displayName.trim(), story: story.trim());
    }
    update(displayName: displayName, story: story);
  }

  /// Changes what is held in memory only.
  void update({String? displayName, String? email, String? story}) {
    _displayName = displayName?.trim() ?? _displayName;
    _email = email?.trim() ?? _email;
    _story = story?.trim() ?? _story;
    notifyListeners();
  }

  void clear() {
    if (DevFlags.mockBackend) return;
    _displayName = '';
    _email = '';
    _story = '';
    _isLoaded = false;
    notifyListeners();
  }
}
