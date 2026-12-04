import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/floating_tab_bar.dart';
import '../styles/app_spacing.dart';

/// Holds the four tabs and floats the bottom bar above them.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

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
                // Wired up when Create post (FA-4) and Log emotion (FA-6) land.
                onAddPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
