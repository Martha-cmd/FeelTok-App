import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// A labelled text field with an error line, for use inside a [Form].
/// Passwords get a show/hide toggle.
class AppTextField extends FormField<String> {
  AppTextField({
    super.key,
    required TextEditingController controller,
    required String label,
    required String placeholder,
    super.validator,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.next,
    Iterable<String>? autofillHints,
    bool isPassword = false,
    int maxLines = 1,
    int? maxLength,
    ValueChanged<String>? onSubmitted,
  }) : super(
         initialValue: controller.text,
         autovalidateMode: AutovalidateMode.onUserInteraction,
         builder: (state) => _AppTextFieldBody(
           state: state,
           controller: controller,
           label: label,
           placeholder: placeholder,
           keyboardType: keyboardType,
           textInputAction: textInputAction,
           autofillHints: autofillHints,
           isPassword: isPassword,
           maxLines: maxLines,
           maxLength: maxLength,
           onSubmitted: onSubmitted,
         ),
       );
}

class _AppTextFieldBody extends StatefulWidget {
  const _AppTextFieldBody({
    required this.state,
    required this.controller,
    required this.label,
    required this.placeholder,
    required this.keyboardType,
    required this.textInputAction,
    required this.autofillHints,
    required this.isPassword,
    required this.maxLines,
    required this.maxLength,
    required this.onSubmitted,
  });

  final FormFieldState<String> state;
  final TextEditingController controller;
  final String label;
  final String placeholder;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final Iterable<String>? autofillHints;
  final bool isPassword;
  final int maxLines;
  final int? maxLength;
  final ValueChanged<String>? onSubmitted;

  @override
  State<_AppTextFieldBody> createState() => _AppTextFieldBodyState();
}

class _AppTextFieldBodyState extends State<_AppTextFieldBody> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final error = widget.state.errorText;
    final borderColor = error == null ? AppColors.border : AppColors.red;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.sm),
        CupertinoTextField(
          controller: widget.controller,
          placeholder: widget.placeholder,
          placeholderStyle: AppTextStyles.body.copyWith(
            color: AppColors.placeholder,
          ),
          style: AppTextStyles.body,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          obscureText: widget.isPassword && _hidden,
          autocorrect: !widget.isPassword,
          enableSuggestions: !widget.isPassword,
          maxLines: widget.isPassword ? 1 : widget.maxLines,
          minLines: widget.maxLines > 1 ? 4 : 1,
          inputFormatters: [
            if (widget.maxLength != null)
              LengthLimitingTextInputFormatter(widget.maxLength),
          ],
          onChanged: widget.state.didChange,
          onSubmitted: widget.onSubmitted,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: 12,
          ),
          suffix: widget.isPassword ? _visibilityToggle() : null,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppRadii.input),
            border: Border.all(
              color: borderColor,
              width: AppSizes.inputBorderWidth,
            ),
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(error, style: AppTextStyles.error),
        ],
        if (widget.maxLength != null) _counter(),
      ],
    );
  }

  Widget _visibilityToggle() {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: const Size(AppSizes.controlHeight, AppSizes.controlHeight),
      onPressed: () => setState(() => _hidden = !_hidden),
      child: Icon(
        _hidden ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
        size: 18,
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _counter() {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Align(
        alignment: Alignment.centerRight,
        child: ValueListenableBuilder<TextEditingValue>(
          valueListenable: widget.controller,
          builder: (_, value, _) => Text(
            '${value.text.length} / ${widget.maxLength}',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
