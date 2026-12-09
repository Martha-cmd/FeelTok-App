import 'package:feeltok/core/constants/hi_six_theme.dart';
import 'package:feeltok/core/styles/app_theme.dart';
import 'package:feeltok/features/calendar/data/emotion_log.dart';
import 'package:feeltok/features/calendar/widget/log_entry_card.dart';
import 'package:feeltok/widgets/emotion_colors_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget child) => CupertinoApp(
  theme: AppTheme.of(Brightness.light),
  home: CupertinoPageScaffold(child: SafeArea(child: child)),
);

EmotionLog _log(Duration ago) => EmotionLog(
  id: '1',
  date: DateTime.now(),
  theme: HiSixTheme.love,
  note: 'Called my gran',
  createdAt: DateTime.now().subtract(ago),
);

void main() {
  testWidgets('the colour guide explains all six emotions', (tester) async {
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => CupertinoButton(
            onPressed: () => showEmotionColorsSheet(context),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Emotion colours'), findsOneWidget);
    for (final theme in HiSixTheme.values) {
      expect(find.text(theme.label), findsOneWidget);
      expect(find.text(theme.meaning), findsOneWidget);
    }

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Emotion colours'), findsNothing);
  });

  testWidgets('a fresh log shows a delete button and the time left', (
    tester,
  ) async {
    var deleted = false;
    await tester.pumpWidget(
      _app(
        LogEntryCard(
          log: _log(const Duration(hours: 1)),
          onDelete: () => deleted = true,
        ),
      ),
    );

    expect(find.textContaining('can be deleted for'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Delete this emotion'));
    expect(deleted, isTrue);
  });

  testWidgets('a log older than 5 hours has no delete button', (tester) async {
    await tester.pumpWidget(
      _app(LogEntryCard(log: _log(const Duration(hours: 6)), onDelete: () {})),
    );

    expect(find.bySemanticsLabel('Delete this emotion'), findsNothing);
    expect(find.textContaining('can be deleted'), findsNothing);
  });
}
