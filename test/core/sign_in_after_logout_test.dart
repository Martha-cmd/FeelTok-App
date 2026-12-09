import 'package:feeltok/core/routes/app_router.dart';
import 'package:feeltok/core/routes/app_routes.dart';
import 'package:feeltok/core/routes/auth_state_notifier.dart';
import 'package:feeltok/core/storage/onboarding_flag.dart';
import 'package:feeltok/core/styles/app_theme.dart';
import 'package:feeltok/widgets/app_back_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _Auth extends ChangeNotifier implements RouterAuth {
  bool signedIn = true;

  void signOut() {
    signedIn = false;
    notifyListeners();
  }

  @override
  bool get isSignedIn => signedIn;

  @override
  bool get isRecovering => false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final geist = FontLoader('Geist')
      ..addFont(rootBundle.load('assets/fonts/Geist.ttf'));
    await geist.load();
  });

  testWidgets('logging out opens sign in without a back button or an error', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await OnboardingFlag.markSeen();
    addTearDown(OnboardingFlag.reset);

    final auth = _Auth();
    final appRouter = AppRouter(auth);
    appRouter.router.go(AppRoutes.settings);
    await tester.pumpWidget(
      CupertinoApp.router(
        theme: AppTheme.of(Brightness.light),
        routerConfig: appRouter.router,
      ),
    );

    await tester.pump(const Duration(seconds: 1));
    auth.signOut();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
    expect(find.text('Sign in'), findsWidgets);
    expect(find.byType(AppBackButton), findsNothing);
  });

  testWidgets('opening the app signed out after onboarding shows sign in', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await OnboardingFlag.markSeen();
    addTearDown(OnboardingFlag.reset);

    final auth = _Auth()..signedIn = false;
    final appRouter = AppRouter(auth);
    await tester.pumpWidget(
      CupertinoApp.router(
        theme: AppTheme.of(Brightness.light),
        routerConfig: appRouter.router,
      ),
    );

    // The splash screen waits, then opens sign in.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
    expect(find.text('Sign in'), findsWidgets);
    expect(find.byType(AppBackButton), findsNothing);
  });

  testWidgets('going to the invite code screen and back from sign in', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await OnboardingFlag.markSeen();
    addTearDown(OnboardingFlag.reset);

    final auth = _Auth()..signedIn = false;
    final appRouter = AppRouter(auth);
    await tester.pumpWidget(
      CupertinoApp.router(
        theme: AppTheme.of(Brightness.light),
        routerConfig: appRouter.router,
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(
      find.textContaining('Enter invite code', findRichText: true),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    expect(find.byType(AppBackButton), findsOneWidget);

    await tester.tap(find.byType(AppBackButton));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    expect(find.byType(AppBackButton), findsNothing);
  });
}
