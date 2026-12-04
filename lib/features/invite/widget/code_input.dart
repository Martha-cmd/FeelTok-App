import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../../widgets/code_boxes.dart';
import '../domain/invite_code.dart';

/// Six code boxes fed by one hidden text field, so pasting and the keyboard
/// both work.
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
              builder: (_, _) => CodeBoxes(
                code: controller.text,
                hasError: hasError,
                activeIndex: focusNode.hasFocus
                    ? controller.text.length.clamp(0, InviteCode.length - 1)
                    : -1,
              ),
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
}
