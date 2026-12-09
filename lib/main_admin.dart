import 'package:flutter/widgets.dart';

import 'core/config/dev_flags.dart';
import 'core/config/env.dart';
import 'core/config/missing_config_app.dart';
import 'core/network/supabase_service.dart';
import 'features/admin/admin_app.dart';

/// Entry point of the Super Admin web panel (FA-11). Run it with
/// `flutter run -d chrome -t lib/main_admin.dart --dart-define-from-file=.env`.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!Env.isConfigured && !DevFlags.mockBackend) {
    runApp(const MissingConfigApp());
    return;
  }

  await SupabaseService.initialize();
  runApp(const AdminApp());
}
