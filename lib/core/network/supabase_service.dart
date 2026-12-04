import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env.dart';

/// Starts Supabase once and gives the rest of the app one shared client.
abstract final class SupabaseService {
  static Future<void> initialize() {
    return Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
