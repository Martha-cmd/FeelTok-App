import 'package:flutter/widgets.dart';

import 'app.dart';
import 'core/config/dev_flags.dart';
import 'core/config/env.dart';
import 'core/config/missing_config_app.dart';
import 'core/network/supabase_service.dart';
import 'core/storage/onboarding_flag.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // With the mock backend the app runs without keys, so shared builds work.
  if (!Env.isConfigured && !DevFlags.mockBackend) {
    runApp(const MissingConfigApp());
    return;
  }

  await OnboardingFlag.load();
  await SupabaseService.initialize();
  runApp(const FeelTokApp());
}
