import 'package:flutter/cupertino.dart';

import '../../../core/constants/hi_six_theme.dart';

/// Shows an iOS action sheet listing the six themes. Calls [onSelected] with
/// the chosen theme, or with null when the filter is cleared.
Future<void> showThemeFilterSheet(
  BuildContext context, {
  required HiSixTheme? selected,
  required ValueChanged<HiSixTheme?> onSelected,
}) {
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (sheetContext) {
      void choose(HiSixTheme? theme) {
        Navigator.of(sheetContext).pop();
        onSelected(theme);
      }

      return CupertinoActionSheet(
        title: const Text('Filter your feed'),
        actions: [
          for (final theme in HiSixTheme.values)
            CupertinoActionSheetAction(
              isDefaultAction: theme == selected,
              onPressed: () => choose(theme),
              child: Text(theme.label),
            ),
          if (selected != null)
            CupertinoActionSheetAction(
              isDestructiveAction: true,
              onPressed: () => choose(null),
              child: const Text('Clear filter'),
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
