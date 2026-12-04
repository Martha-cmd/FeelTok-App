import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

class _TabItem {
  const _TabItem(this.icon, this.activeIcon, this.label);

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// The floating bottom bar: Feed and Calendar on the left, a green "+" button
/// in the middle, Groups and Settings on the right.
class FloatingTabBar extends StatelessWidget {
  const FloatingTabBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.onAddPressed,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onAddPressed;

  static const List<_TabItem> _tabs = [
    _TabItem(CupertinoIcons.house, CupertinoIcons.house_fill, 'Feed'),
    _TabItem(CupertinoIcons.calendar, CupertinoIcons.calendar, 'Calendar'),
    _TabItem(CupertinoIcons.person_2, CupertinoIcons.person_2_fill, 'Groups'),
    _TabItem(CupertinoIcons.gear, CupertinoIcons.gear_solid, 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.tabBarWidth,
      height: AppSizes.tabBarHeight,
      decoration: BoxDecoration(
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.bar),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _tab(context, 0),
          _tab(context, 1),
          _addButton(),
          _tab(context, 2),
          _tab(context, 3),
        ],
      ),
    );
  }

  Widget _tab(BuildContext context, int index) {
    final tab = _tabs[index];
    final isActive = index == currentIndex;
    final color = isActive
        ? context.palette.label
        : context.palette.secondaryLabel;

    return Expanded(
      child: Semantics(
        button: true,
        selected: isActive,
        label: tab.label,
        child: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: const Size.fromHeight(AppSizes.tabBarHeight),
          onPressed: () => onTabSelected(index),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isActive ? tab.activeIcon : tab.icon,
                size: 24,
                color: color,
              ),
              const SizedBox(height: 2),
              ExcludeSemantics(
                child: Text(
                  tab.label,
                  style: AppTextStyles.tabLabel.copyWith(color: color),
                ),
              ),
              const SizedBox(height: 3),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isActive ? 16 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: AppColors.green,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addButton() {
    return Semantics(
      button: true,
      label: 'Add',
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        minimumSize: const Size(AppSizes.addButton, AppSizes.addButton),
        onPressed: onAddPressed,
        child: Container(
          width: AppSizes.addButton,
          height: AppSizes.addButton,
          decoration: const BoxDecoration(
            color: AppColors.green,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            CupertinoIcons.add,
            size: 26,
            color: AppColors.onAccent,
          ),
        ),
      ),
    );
  }
}
