import 'package:flutter/widgets.dart';

import 'app.dart';
import 'core/config/env.dart';
import 'core/config/missing_config_app.dart';
import 'core/network/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!Env.isConfigured) {
    runApp(const MissingConfigApp());
    return;
  }

  await SupabaseService.initialize();
  runApp(const FeelTokApp());
}
