import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_spacing.dart';

/// Page frame shared by the invite, sign-up, sign-in and password screens:
/// a transparent back bar, a scrollable column and tap-to-dismiss keyboard.
class FormScreen extends StatelessWidget {
  const FormScreen({super.key, required this.children});

  final List<Widget> children;

  static const double _maxWidth = 420;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.white,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.transparent,
        border: null,
        automaticallyImplyLeading: false,
        leading: Navigator.canPop(context)
            ? const CupertinoNavigationBarBackButton(color: AppColors.black)
            : null,
      ),
      child: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => FocusScope.of(context).unfocus(),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.xxl,
                  AppSpacing.xl,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
