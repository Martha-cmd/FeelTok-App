import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../network/mock_session.dart';
import '../network/supabase_service.dart';

/// Tells the router whether someone is signed in, and whether they arrived
/// from a password-reset email and still need to choose a new password.
class AuthStateNotifier extends ChangeNotifier {
  AuthStateNotifier() {
    _isSignedIn = SupabaseService.client.auth.currentSession != null;
    _subscription = SupabaseService.client.auth.onAuthStateChange.listen(
      _onChange,
    );
    MockSession.isSignedIn.addListener(notifyListeners);
  }

  late final StreamSubscription<AuthState> _subscription;
  late bool _isSignedIn;
  bool _isRecovering = false;

  bool get isSignedIn => _isSignedIn || MockSession.isSignedIn.value;
  bool get isRecovering => _isRecovering;

  void _onChange(AuthState state) {
    _isSignedIn = state.session != null;

    if (state.event == AuthChangeEvent.passwordRecovery) {
      _isRecovering = true;
    } else if (state.event == AuthChangeEvent.userUpdated ||
        state.event == AuthChangeEvent.signedOut) {
      _isRecovering = false;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    MockSession.isSignedIn.removeListener(notifyListeners);
    _subscription.cancel();
    super.dispose();
  }
}
