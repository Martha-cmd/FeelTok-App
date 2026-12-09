import 'package:feeltok/features/admin/admin_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the admin app starts', (tester) async {
    await tester.pumpWidget(const AdminApp());

    expect(find.text('FeelTok Admin'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
