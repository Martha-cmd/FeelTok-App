import 'package:flutter/cupertino.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_alert.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/form_header.dart';
import '../../../widgets/page_scaffold.dart';
import '../data/auth_repository.dart';
import '../domain/validators.dart';

/// Lets someone who opened the reset link choose a new password.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final AuthRepository _repository = AuthRepository();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      await _repository.updatePassword(_password.text);
      // The router sends the user to the feed once the update is confirmed.
    } on AppException catch (error) {
      if (mounted) {
        await showAppAlert(
          context,
          title: 'Could not reset password',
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
          title: 'Reset password',
          subtitle: 'Choose a new password for your account',
        ),
        const SizedBox(height: AppSpacing.xl),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                controller: _password,
                label: 'New password',
                placeholder: 'Create your new password',
                isPassword: true,
                validator: Validators.newPassword,
                autofillHints: const [AutofillHints.newPassword],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _confirmPassword,
                label: 'Confirm password',
                placeholder: 'Confirm your new password',
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: Validators.confirmPassword(() => _password.text),
                onSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: 'Reset password',
          isLoading: _isLoading,
          onPressed: _submit,
        ),
      ],
    );
  }
}
