import 'package:flutter/foundation.dart';

/// Stands in for a Supabase session while [DevFlags.mockBackend] is on.
abstract final class MockSession {
  static final ValueNotifier<bool> isSignedIn = ValueNotifier<bool>(false);
}
