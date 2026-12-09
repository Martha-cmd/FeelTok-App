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

/// Signs a returning user in with email and password.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthRepository _repository = AuthRepository();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      await _repository.signIn(email: _email.text, password: _password.text);
      // The router sends the signed-in user to the feed.
    } on AppException catch (error) {
      if (mounted) {
        await showAppAlert(
          context,
          title: 'Could not sign in',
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
          title: 'Sign in',
          subtitle: "Welcome back. Let's get you back to your account",
        ),
        const SizedBox(height: AppSpacing.xl),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                label: 'Password',
                placeholder: 'Enter your password',
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: Validators.requiredPassword,
                autofillHints: const [AutofillHints.password],
                onSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
        TextLink(
          label: 'Forgot password?',
          alignment: Alignment.centerRight,
          onPressed: () => context.push(AppRoutes.forgotPassword),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(label: 'Sign in', isLoading: _isLoading, onPressed: _submit),
        TextLink(
          prefix: "Don't have an account?",
          label: 'Enter invite code',
          onPressed: () => context.push(AppRoutes.invite),
        ),
      ],
    );
  }
}
