import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/dev_flags.dart';
import '../network/mock_session.dart';
import '../network/session_data.dart';
import '../network/supabase_service.dart';
import '../storage/onboarding_flag.dart';

/// What the router needs to know about the signed-in state.
abstract interface class RouterAuth implements Listenable {
  bool get isSignedIn;

  /// True when the person arrived from a password-reset email and still needs
  /// to choose a new password.
  bool get isRecovering;
}

/// Tells the router whether someone is signed in, using Supabase.
class AuthStateNotifier extends ChangeNotifier implements RouterAuth {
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

  @override
  bool get isSignedIn => _isSignedIn || MockSession.isSignedIn.value;
  @override
  bool get isRecovering => _isRecovering;

  void _onChange(AuthState state) {
    _isSignedIn = state.session != null;
    // Someone who has signed in does not need the introduction again.
    if (_isSignedIn) OnboardingFlag.markSeen();

    if (!DevFlags.mockBackend) {
      if (state.event == AuthChangeEvent.signedOut) {
        SessionData.clear();
      } else if (state.session != null &&
          (state.event == AuthChangeEvent.initialSession ||
              state.event == AuthChangeEvent.signedIn)) {
        SessionData.start();
      }
    }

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
