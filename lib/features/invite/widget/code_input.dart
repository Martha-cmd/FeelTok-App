import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../domain/invite_code.dart';

/// Six boxes split 3-3 around a dash. One hidden text field receives the
/// typing, so pasting and the keyboard both work.
class CodeInput extends StatelessWidget {
  const CodeInput({
    super.key,
    required this.controller,
    required this.focusNode,
    this.hasError = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasError;
  final ValueChanged<String>? onChanged;

  static const double _boxSize = 44;
  static const int _groupSize = InviteCode.length ~/ 2;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Invitation code, ${InviteCode.length} characters',
      textField: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: focusNode.requestFocus,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ListenableBuilder(
              listenable: Listenable.merge([controller, focusNode]),
              builder: (_, _) => _boxes(),
            ),
            Positioned.fill(child: _hiddenField()),
          ],
        ),
      ),
    );
  }

  Widget _hiddenField() {
    return Opacity(
      opacity: 0,
      child: CupertinoTextField(
        controller: controller,
        focusNode: focusNode,
        autocorrect: false,
        enableSuggestions: false,
        showCursor: false,
        keyboardType: TextInputType.visiblePassword,
        textCapitalization: TextCapitalization.characters,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
          TextInputFormatter.withFunction(
            (_, next) => next.copyWith(text: next.text.toUpperCase()),
          ),
          LengthLimitingTextInputFormatter(InviteCode.length),
        ],
        onChanged: onChanged,
      ),
    );
  }

  Widget _boxes() {
    final text = controller.text;
    final activeIndex = focusNode.hasFocus
        ? text.length.clamp(0, InviteCode.length - 1)
        : -1;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < InviteCode.length; i++) ...[
          if (i == _groupSize) _dash(),
          _box(
            character: i < text.length ? text[i] : '',
            isActive: i == activeIndex,
          ),
          if (i != InviteCode.length - 1 && i != _groupSize - 1)
            const SizedBox(width: AppSpacing.sm),
        ],
      ],
    );
  }

  Widget _box({required String character, required bool isActive}) {
    final borderColor = hasError ? AppColors.red : AppColors.border;

    return Container(
      width: _boxSize,
      height: _boxSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadii.card + 4),
        border: Border.all(
          color: borderColor,
          width: isActive ? 1.5 : AppSizes.inputBorderWidth,
        ),
      ),
      child: Text(character, style: AppTextStyles.title),
    );
  }

  Widget _dash() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Text('–', style: AppTextStyles.title),
    );
  }
}
