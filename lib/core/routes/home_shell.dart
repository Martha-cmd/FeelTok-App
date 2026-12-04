import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/floating_tab_bar.dart';
import '../styles/app_spacing.dart';
import 'app_routes.dart';

/// Holds the four tabs and floats the bottom bar above them.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  /// The "+" button offers the two things a person can add.
  void _showAddSheet(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (sheetContext) {
        void open(String route) {
          Navigator.of(sheetContext).pop();
          context.push(route);
        }

        return CupertinoActionSheet(
          actions: [
            CupertinoActionSheetAction(
              onPressed: () => open(AppRoutes.createPost),
              child: const Text('Post a Hi Six'),
            ),
            CupertinoActionSheetAction(
              onPressed: () => open(AppRoutes.logEmotion),
              child: const Text('Log an emotion'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.of(sheetContext).pop(),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return CupertinoPageScaffold(
      child: Stack(
        children: [
          Positioned.fill(child: navigationShell),
          Positioned(
            left: 0,
            right: 0,
            bottom: bottomInset + AppSpacing.lg,
            child: Center(
              child: FloatingTabBar(
                currentIndex: navigationShell.currentIndex,
                onTabSelected: (index) => navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                ),
                onAddPressed: () => _showAddSheet(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
