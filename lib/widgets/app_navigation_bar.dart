import 'package:flutter/cupertino.dart';

import '../core/styles/app_palette.dart';
import '../core/styles/app_text_styles.dart';
import 'app_back_button.dart';

/// A transparent iOS navigation bar with a back button in the theme's label
/// colour. The back button only appears when this screen's route can be popped.
/// A screen opened with `go`, such as sign in after logging out, has nothing
/// behind it.
CupertinoNavigationBar buildAppNavigationBar(
  BuildContext context, {
  String? title,
  Widget? trailing,
}) {
  final label = context.palette.label;

  return CupertinoNavigationBar(
    backgroundColor: CupertinoColors.transparent,
    border: null,
    automaticallyImplyLeading: false,
    leading: (ModalRoute.of(context)?.canPop ?? false)
        ? const AppBackButton()
        : null,
    middle: title == null
        ? null
        : Text(title, style: AppTextStyles.headline.copyWith(color: label)),
    trailing: trailing,
  );
}
