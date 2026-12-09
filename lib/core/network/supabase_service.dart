import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env.dart';

/// Starts Supabase once and gives the rest of the app one shared client.
abstract final class SupabaseService {
  static Future<void> initialize() {
    // Placeholders let the mock backend run in builds that have no keys.
    return Supabase.initialize(
      url: Env.isConfigured ? Env.supabaseUrl : 'https://example.supabase.co',
      publishableKey: Env.isConfigured ? Env.supabaseAnonKey : 'mock-key',
    );
  }

  static SupabaseClient get client => Supabase.instance.client;

  /// The signed-in person's id. Only call this on screens behind sign-in.
  static String get userId => client.auth.currentUser!.id;
}
