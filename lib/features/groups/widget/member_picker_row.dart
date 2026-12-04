import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_avatar.dart';

/// A person in the "add members" list, with a checkmark when selected.
class MemberPickerRow extends StatelessWidget {
  const MemberPickerRow({
    super.key,
    required this.name,
    required this.isSelected,
    required this.onTap,
  });

  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: name,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: context.palette.separator, width: 0.5),
            ),
          ),
          child: Row(
            children: [
              AppAvatar(name: name, size: 36),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: ExcludeSemantics(
                  child: Text(name, style: AppTextStyles.body),
                ),
              ),
              Icon(
                isSelected
                    ? CupertinoIcons.checkmark_circle_fill
                    : CupertinoIcons.circle,
                size: 26,
                color: isSelected
                    ? context.palette.label
                    : context.palette.secondaryLabel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
