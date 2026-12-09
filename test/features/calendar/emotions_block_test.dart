import 'package:feeltok/core/styles/app_theme.dart';
import 'package:feeltok/features/calendar/widget/emotions_block.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> show(WidgetTester tester, {required bool hasAnyLogs}) {
    return tester.pumpWidget(
      CupertinoApp(
        theme: AppTheme.of(Brightness.light),
        home: CupertinoPageScaffold(
          child: EmotionsBlock(
            day: DateTime(2026, 12, 9),
            logs: const [],
            hasAnyLogs: hasAnyLogs,
            onTap: () {},
          ),
        ),
      ),
    );
  }

  testWidgets('with nothing logged it shows only the title and one line', (
    tester,
  ) async {
    await show(tester, hasAnyLogs: false);

    expect(find.text('Emotions Block'), findsOneWidget);
    expect(find.text('No happy days logged yet'), findsOneWidget);
    expect(find.textContaining('light up'), findsNothing);
    expect(find.textContaining('highlighted'), findsNothing);
  });

  testWidgets('an empty day among logged ones says there are no entries', (
    tester,
  ) async {
    await show(tester, hasAnyLogs: true);

    expect(find.textContaining('No entries'), findsOneWidget);
    expect(find.textContaining('highlighted'), findsNothing);
  });
}
