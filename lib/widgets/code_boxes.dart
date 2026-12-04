import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// Six boxes split 3-3 around a dash, showing an invite code. Used to type a
/// code and to display one.
class CodeBoxes extends StatelessWidget {
  const CodeBoxes({
    super.key,
    required this.code,
    this.activeIndex = -1,
    this.hasError = false,
    this.length = 6,
  });

  final String code;
  final int activeIndex;
  final bool hasError;
  final int length;

  static const double _boxSize = 44;

  @override
  Widget build(BuildContext context) {
    final groupSize = length ~/ 2;

    // Scales down on narrow screens instead of overflowing.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < length; i++) ...[
            if (i == groupSize)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                child: Text('–', style: AppTextStyles.title),
              ),
            _box(
              context,
              character: i < code.length ? code[i] : '',
              isActive: i == activeIndex,
            ),
            if (i != length - 1 && i != groupSize - 1)
              const SizedBox(width: AppSpacing.sm),
          ],
        ],
      ),
    );
  }

  Widget _box(
    BuildContext context, {
    required String character,
    required bool isActive,
  }) {
    final borderColor = hasError ? AppColors.red : context.palette.border;

    return Container(
      width: _boxSize,
      height: _boxSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.palette.background,
        borderRadius: BorderRadius.circular(AppRadii.card + 4),
        border: Border.all(
          color: borderColor,
          width: isActive ? 1.5 : AppSizes.inputBorderWidth,
        ),
      ),
      child: Text(character, style: AppTextStyles.title),
    );
  }
}
