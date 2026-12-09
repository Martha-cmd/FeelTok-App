import 'package:flutter/cupertino.dart';

import '../core/styles/app_palette.dart';

/// The back chevron for [buildAppNavigationBar]. Flutter's own back button
/// asserts that it sits inside a route that can be popped, but the navigation
/// bar also rebuilds its buttons in an overlay while screens slide, where there
/// is no route. This one has no such requirement.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: const Size(44, 44),
      onPressed: () => Navigator.maybePop(context),
      child: Icon(
        CupertinoIcons.chevron_back,
        size: 28,
        color: context.palette.label,
        semanticLabel: 'Back',
      ),
    );
  }
}
