import 'package:feeltok/core/routes/app_router.dart';
import 'package:feeltok/core/routes/app_routes.dart';
import 'package:feeltok/core/routes/auth_state_notifier.dart';
import 'package:feeltok/core/styles/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _SignedInAuth extends ChangeNotifier implements RouterAuth {
  @override
  bool get isSignedIn => true;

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

  Future<AppRouter> start(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final appRouter = AppRouter(_SignedInAuth());
    appRouter.router.go(AppRoutes.feed);
    await tester.pumpWidget(
      CupertinoApp.router(
        theme: AppTheme.of(Brightness.light),
        routerConfig: appRouter.router,
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    return appRouter;
  }

  testWidgets('each tab shows its own screen', (tester) async {
    await start(tester);

    // The feed has the notifications bell; its header has no text title.
    expect(find.bySemanticsLabel('Notifications'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Calendar'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Happiness Calendar'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Groups'));
    // The first pump builds the screen, the second lets its loading finish.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('My Best Friends (MBFs)'), findsOneWidget);
    expect(find.text('Happiness Calendar'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Settings'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Invite Friends'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);
  });

  testWidgets('every pushed screen opens', (tester) async {
    final appRouter = await start(tester);

    final screens = <String, String>{
      AppRoutes.notifications: 'Notifications',
      AppRoutes.createPost: 'New Post',
      AppRoutes.logEmotion: 'Log emotion',
      AppRoutes.insights: 'Emotions Index',
      AppRoutes.newGroup: 'New group',
      AppRoutes.groupChatPath('g1'): 'My Best Friends (MBFs)',
      AppRoutes.groupInfoPath('g1'): 'Group info',
      AppRoutes.editGroupPath('g1'): 'Edit group',
      AppRoutes.editProfile: 'Edit profile',
      AppRoutes.inviteFriends: 'Invite Friends',
      AppRoutes.myPosts: 'My posts',
      AppRoutes.themes: 'Themes',
      AppRoutes.notificationSettings: 'Notifications',
    };

    for (final entry in screens.entries) {
      appRouter.router.push(entry.key);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));

      expect(
        find.text(entry.value),
        findsWidgets,
        reason: '${entry.key} should show "${entry.value}"',
      );
      expect(find.textContaining('Page Not Found'), findsNothing);

      appRouter.router.pop();
      await tester.pump(const Duration(seconds: 1));
    }
  });
}
