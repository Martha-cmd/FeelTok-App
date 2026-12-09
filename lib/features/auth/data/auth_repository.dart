import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/config/dev_flags.dart';
import '../../../core/error/app_exception.dart';
import '../../../core/network/mock_session.dart';
import '../../../core/network/supabase_service.dart';
import '../../invite/domain/invite_code.dart';
import '../../profile/data/profile_store.dart';

/// Everything the app asks of Supabase Auth.
class AuthRepository {
  GoTrueClient get _auth => SupabaseService.client.auth;

  Future<void> signIn({required String email, required String password}) async {
    if (DevFlags.mockBackend) {
      ProfileStore.instance.update(email: email);
      return _mockSignIn();
    }

    try {
      await _auth.signInWithPassword(email: email.trim(), password: password);
    } catch (error) {
      throw AppException.from(error);
    }
  }

  /// Creates the account through the `register` Edge Function, which checks
  /// the invite code again and marks it used only if everything succeeds.
  /// Then signs the new user in.
  Future<void> register({
    required String inviteCode,
    required String username,
    required String email,
    required String password,
    required String story,
  }) async {
    if (DevFlags.mockBackend) {
      ProfileStore.instance.update(
        displayName: username,
        email: email,
        story: story,
      );
      return _mockSignIn();
    }

    try {
      await SupabaseService.client.functions.invoke(
        'register',
        body: {
          'code': InviteCode.clean(inviteCode),
          'display_name': username.trim(),
          'email': email.trim(),
          'password': password,
          'story': story.trim(),
        },
      );
      await _auth.signInWithPassword(email: email.trim(), password: password);
    } catch (error) {
      throw AppException.from(error);
    }
  }

  Future<void> sendPasswordReset(String email) async {
    if (DevFlags.mockBackend) return DevFlags.simulateNetwork();

    try {
      // The emailed link brings the person back to the app to choose a new
      // password. Both addresses must be allowed in the Supabase dashboard.
      await _auth.resetPasswordForEmail(
        email.trim(),
        redirectTo: kIsWeb ? Uri.base.origin : 'feeltok://reset-password',
      );
    } catch (error) {
      throw AppException.from(error);
    }
  }

  Future<void> updatePassword(String newPassword) async {
    if (DevFlags.mockBackend) return _mockSignIn();

    try {
      await _auth.updateUser(UserAttributes(password: newPassword));
    } catch (error) {
      throw AppException.from(error);
    }
  }

  Future<void> signOut() async {
    if (DevFlags.mockBackend) {
      MockSession.isSignedIn.value = false;
      return;
    }

    try {
      await _auth.signOut();
    } catch (error) {
      throw AppException.from(error);
    }
  }

  /// Removes the account. Real deletion needs a server function, because the
  /// app is not allowed to delete users itself.
  Future<void> deleteAccount() async {
    if (DevFlags.mockBackend) return signOut();

    try {
      await SupabaseService.client.functions.invoke('delete-account');
      // The account is gone, so only this phone's session needs removing.
      await _auth.signOut(scope: SignOutScope.local);
    } catch (error) {
      throw AppException.from(error);
    }
  }

  Future<void> _mockSignIn() async {
    await DevFlags.simulateNetwork();
    MockSession.isSignedIn.value = true;
  }
}
