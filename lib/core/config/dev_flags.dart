/// Switches for building the UI before the backend exists.
abstract final class DevFlags {
  /// When true, invite codes are not checked and sign-up, sign-in and the
  /// password screens succeed without calling Supabase. Set to false once the
  /// Supabase functions and tables are ready.
  static const bool mockBackend = true;

  /// Short pause so loading states are visible while the backend is mocked.
  static Future<void> simulateNetwork() =>
      Future<void>.delayed(const Duration(milliseconds: 600));
}
