import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/hi_six_picker.dart';
import '../../../widgets/page_scaffold.dart';
import '../data/post_store.dart';

/// Lets a person post under one Hi Six theme.
class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  static const int _maxLength = 280;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _message = TextEditingController();

  HiSixTheme? _theme;
  bool _themeMissing = false;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  String? _validateMessage(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Write a message before you post.';
    if (text.length > _maxLength) {
      return 'Keep your message under $_maxLength characters.';
    }
    return null;
  }

  void _submit() {
    final isValid = _formKey.currentState!.validate();
    setState(() => _themeMissing = _theme == null);
    if (!isValid || _theme == null) return;

    PostStore.instance.add(theme: _theme!, body: _message.text);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'New Post',
      topPadding: AppSpacing.xl,
      children: [
        Text('How are you feeling today?', style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.md),
        HiSixPicker(
          selected: _theme,
          onChanged: (theme) => setState(() {
            _theme = theme;
            _themeMissing = false;
          }),
        ),
        if (_themeMissing) ...[
          const SizedBox(height: AppSpacing.sm),
          Text('Choose how you feel.', style: AppTextStyles.error),
        ],
        const SizedBox(height: AppSpacing.xl),
        Form(
          key: _formKey,
          child: AppTextField(
            controller: _message,
            label: 'Your message',
            placeholder: 'Share what is on your heart…',
            maxLines: 5,
            maxLength: _maxLength,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            validator: _validateMessage,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(label: 'Create post', onPressed: _submit),
      ],
    );
  }
}
