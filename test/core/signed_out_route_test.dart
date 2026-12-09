import 'package:feeltok/core/routes/app_routes.dart';
import 'package:feeltok/core/storage/onboarding_flag.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(OnboardingFlag.reset);

  test('a first-time visitor starts at onboarding', () async {
    SharedPreferences.setMockInitialValues({});
    await OnboardingFlag.load();

    expect(AppRoutes.signedOutHome, AppRoutes.onboarding);
  });

  test(
    'once onboarding has been seen, a signed-out visitor goes to sign in',
    () async {
      SharedPreferences.setMockInitialValues({});
      await OnboardingFlag.load();
      await OnboardingFlag.markSeen();

      expect(AppRoutes.signedOutHome, AppRoutes.login);
    },
  );

  test('the choice is remembered the next time the app starts', () async {
    SharedPreferences.setMockInitialValues({'onboarding_seen': true});
    await OnboardingFlag.load();

    expect(AppRoutes.signedOutHome, AppRoutes.login);
  });
}
