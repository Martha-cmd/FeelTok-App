import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_alert.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/form_header.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/text_link.dart';
import '../data/auth_repository.dart';
import '../domain/validators.dart';
import '../widget/terms_notice.dart';

/// Creates the account. Only reachable with a code the server accepted.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.inviteCode});

  final String inviteCode;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final AuthRepository _repository = AuthRepository();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  final TextEditingController _story = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _username.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    _story.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      await _repository.register(
        inviteCode: widget.inviteCode,
        username: _username.text,
        email: _email.text,
        password: _password.text,
        story: _story.text,
      );
      // The router sends the signed-in user to the feed.
    } on AppException catch (error) {
      if (mounted) {
        await showAppAlert(
          context,
          title: 'Could not create account',
          message: error.message,
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      children: [
        const FormHeader(
          title: 'Create an account',
          subtitle: 'This will be used to identify your account on the app',
        ),
        const SizedBox(height: AppSpacing.xl),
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
                autofillHints: const [AutofillHints.newUsername],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _email,
                label: 'Email',
                placeholder: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
                autofillHints: const [AutofillHints.email],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _password,
                label: 'Create password',
                placeholder: 'Create your password',
                isPassword: true,
                validator: Validators.newPassword,
                autofillHints: const [AutofillHints.newPassword],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _confirmPassword,
                label: 'Confirm password',
                placeholder: 'Confirm your password',
                isPassword: true,
                validator: Validators.confirmPassword(() => _password.text),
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
        const SizedBox(height: AppSpacing.lg),
        const TermsNotice(),
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: 'Create account',
          isLoading: _isLoading,
          onPressed: _submit,
        ),
        const SizedBox(height: AppSpacing.sm),
        TextLink(
          prefix: 'Already have an account?',
          label: 'Log in',
          onPressed: () => context.go(AppRoutes.login),
        ),
      ],
    );
  }
}
