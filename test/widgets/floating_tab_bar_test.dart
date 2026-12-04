import 'package:feeltok/widgets/floating_tab_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('reports tab taps and add taps', (tester) async {
    int? tapped;
    var addTaps = 0;

    await tester.pumpWidget(
      CupertinoApp(
        home: Center(
          child: FloatingTabBar(
            currentIndex: 0,
            onTabSelected: (index) => tapped = index,
            onAddPressed: () => addTaps++,
          ),
        ),
      ),
    );

    await tester.tap(find.bySemanticsLabel('Calendar'));
    expect(tapped, 2);

    await tester.tap(find.bySemanticsLabel('Add'));
    expect(addTaps, 1);
  });
}
