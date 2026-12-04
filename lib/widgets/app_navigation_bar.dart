import 'package:flutter/cupertino.dart';

import '../core/styles/app_palette.dart';
import '../core/styles/app_text_styles.dart';

/// A transparent iOS navigation bar with a back button in the theme's label
/// colour. The back button only appears when there is a screen to go back to.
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
    leading: Navigator.canPop(context)
        ? CupertinoNavigationBarBackButton(color: label)
        : null,
    middle: title == null
        ? null
        : Text(title, style: AppTextStyles.headline.copyWith(color: label)),
    trailing: trailing,
  );
}
