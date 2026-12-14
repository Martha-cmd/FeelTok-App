import 'package:feeltok/features/admin/data/admin_repository.dart';
import 'package:feeltok/features/admin/data/admin_user.dart';
import 'package:feeltok/features/admin/screens/admin_users_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

class TestAdminRepository extends AdminRepository {
  TestAdminRepository({this.denied = false});
  final bool denied;

  @override
  Future<List<AdminUser>> users() async {
    if (denied) throw const AdminAccessDenied();
    return [
      AdminUser(
        id: 'demo',
        displayName: 'Demo Member',
        role: 'user',
        status: 'suspended',
        createdAt: DateTime(2026, 12, 8),
        postCount: 0,
        logCount: 0,
      ),
    ];
  }
}

void main() {
  testWidgets('shows member name, registration date and status', (
    tester,
  ) async {
    await tester.pumpWidget(
      CupertinoApp(
        home: AdminUsersScreen(
          repository: TestAdminRepository(),
          onSignOut: () async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Demo Member'), findsOneWidget);
    expect(find.text('Registered 2026-12-08'), findsOneWidget);
    expect(find.text('Suspended'), findsOneWidget);
  });

  testWidgets('shows summary totals and filters members by name', (
    tester,
  ) async {
    await tester.pumpWidget(
      CupertinoApp(
        home: AdminUsersScreen(
          repository: TestAdminRepository(),
          onSignOut: () async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Suspended members'), findsOneWidget);
    expect(find.text('1 registered user'), findsOneWidget);

    await tester.enterText(find.byType(CupertinoSearchTextField), 'xyz');
    await tester.pumpAndSettle();
    expect(find.text('Demo Member'), findsNothing);
    expect(find.text('No members match "xyz".'), findsOneWidget);

    await tester.enterText(find.byType(CupertinoSearchTextField), 'demo');
    await tester.pumpAndSettle();
    expect(find.text('Demo Member'), findsOneWidget);
  });

  testWidgets('shows Access denied on a rejected request and allows sign-out', (
    tester,
  ) async {
    var signedOut = false;
    await tester.pumpWidget(
      CupertinoApp(
        home: AdminUsersScreen(
          repository: TestAdminRepository(denied: true),
          onSignOut: () async {
            signedOut = true;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Access denied'), findsOneWidget);
    expect(find.text('Demo Member'), findsNothing);
    await tester.tap(find.text('Sign out'));
    expect(signedOut, isTrue);
  });
}
