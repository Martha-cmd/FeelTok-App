import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_alert.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/form_header.dart';
import '../../../widgets/page_scaffold.dart';
import '../data/auth_repository.dart';
import '../domain/validators.dart';

/// Sends a password-reset link to the email address.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final AuthRepository _repository = AuthRepository();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      await _repository.sendPasswordReset(_email.text);
      if (!mounted) return;
      // The same message is shown whether or not the email has an account.
      await showAppAlert(
        context,
        title: 'Check your email',
        message:
            'If an account exists for that email, we sent a link to reset your password.',
      );
      if (mounted) context.pop();
    } on AppException catch (error) {
      if (mounted) {
        await showAppAlert(
          context,
          title: 'Could not send the link',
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
          title: 'Forgot password?',
          subtitle: "Enter your email and we'll send you a link to reset it",
        ),
        const SizedBox(height: AppSpacing.xl),
        Form(
          key: _formKey,
          child: AppTextField(
            controller: _email,
            label: 'Email',
            placeholder: 'Enter your email',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            validator: Validators.email,
            autofillHints: const [AutofillHints.email],
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: 'Send reset link',
          isLoading: _isLoading,
          onPressed: _submit,
        ),
      ],
    );
  }
}
