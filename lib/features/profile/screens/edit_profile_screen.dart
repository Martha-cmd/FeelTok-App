import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/run_with_alert.dart';
import '../../auth/domain/validators.dart';
import '../data/profile_store.dart';

/// Change the username and the story shown on the profile.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final ProfileStore _profile = ProfileStore.instance;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _username;
  late final TextEditingController _story;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _username = TextEditingController(text: _profile.displayName);
    _story = TextEditingController(text: _profile.story);
  }

  @override
  void dispose() {
    _username.dispose();
    _story.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    final saved = await runWithAlert(
      context,
      () => _profile.save(displayName: _username.text, story: _story.text),
    );
    if (!mounted) return;
    setState(() => _isSaving = false);
    if (saved) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Edit profile',
      topPadding: AppSpacing.xl,
      children: [
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                controller: _username,
                label: 'Username',
                placeholder: 'Enter your username',
                validator: Validators.username,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _story,
                label: 'Your story',
                placeholder: 'Tell us a little about yourself',
                maxLines: 5,
                maxLength: Validators.maxStory,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                validator: Validators.story,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(label: 'Save', isLoading: _isSaving, onPressed: _save),
      ],
    );
  }
}
