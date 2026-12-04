import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_text_styles.dart';

/// A rounded group of settings rows, in the iOS inset-grouped style.
class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key, required this.children, this.footer});

  final List<Widget> children;
  final String? footer;

  @override
  Widget build(BuildContext context) {
    return CupertinoListSection.insetGrouped(
      margin: EdgeInsets.zero,
      backgroundColor: CupertinoColors.transparent,
      footer: footer == null
          ? null
          : Text(footer!, style: AppTextStyles.caption.secondary(context)),
      children: children,
    );
  }
}

/// One row in a [SettingsSection]. Shows a chevron when it opens something,
/// or any [trailing] widget (a switch, a checkmark).
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.title,
    this.onTap,
    this.trailing,
    this.isDestructive = false,
    this.showChevron = true,
  });

  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool isDestructive;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return CupertinoListTile.notched(
      backgroundColor: context.palette.surface,
      title: Text(
        title,
        style: AppTextStyles.body.copyWith(
          color: isDestructive ? AppColors.red : context.palette.label,
        ),
      ),
      trailing:
          trailing ?? (showChevron ? const CupertinoListTileChevron() : null),
      onTap: onTap,
    );
  }
}
