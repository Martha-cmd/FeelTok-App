import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/feeltok_logo.dart';

/// The top row of the feed: filter button, logo and notifications bell.
class FeedHeader extends StatelessWidget {
  const FeedHeader({
    super.key,
    required this.onFilterPressed,
    required this.onNotificationsPressed,
    required this.hasUnread,
    required this.isFiltered,
  });

  final VoidCallback onFilterPressed;
  final VoidCallback onNotificationsPressed;
  final bool hasUnread;
  final bool isFiltered;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          AppIconButton(
            icon: isFiltered
                ? CupertinoIcons.line_horizontal_3_decrease_circle_fill
                : CupertinoIcons.slider_horizontal_3,
            semanticLabel: 'Filter feed',
            onPressed: onFilterPressed,
          ),
          Expanded(
            child: Center(
              child: FeelTokLogo(fontSize: 34, color: context.palette.label),
            ),
          ),
          AppIconButton(
            icon: CupertinoIcons.bell,
            semanticLabel: 'Notifications',
            showBadge: hasUnread,
            onPressed: onNotificationsPressed,
          ),
        ],
      ),
    );
  }
}
