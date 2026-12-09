/// Switches for building the UI before the backend exists.
abstract final class DevFlags {
  /// When true, the app runs on made-up data in memory and never calls
  /// Supabase. Set MOCK_BACKEND=false in .env once the database and functions
  /// in `supabase/` are deployed. Tests keep the default.
  static const bool mockBackend = bool.fromEnvironment(
    'MOCK_BACKEND',
    defaultValue: true,
  );

  /// Short pause so loading states are visible while the backend is mocked.
  static Future<void> simulateNetwork() =>
      Future<void>.delayed(const Duration(milliseconds: 600));
}
