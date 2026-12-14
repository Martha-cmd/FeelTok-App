import 'package:flutter/cupertino.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../../widgets/feeltok_logo.dart';
import '../../auth/data/auth_repository.dart';
import '../../auth/domain/validators.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key, required this.auth});
  final AuthRepository auth;

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_busy || !_formKey.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.auth.signIn(
        email: _email.text.trim(),
        password: _password.text,
      );
    } catch (error) {
      if (mounted) setState(() => _error = AppException.from(error).message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return CupertinoPageScaffold(
      backgroundColor: palette.background,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('FeelTok Admin'),
      ),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: FeelTokLogo(color: palette.label)),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Super Admin sign-in',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'For FeelTok administrators only.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.subhead.secondary(context),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppTextField(
                            controller: _email,
                            label: 'Email',
                            placeholder: 'admin@example.com',
                            validator: Validators.email,
                            keyboardType: TextInputType.emailAddress,
                            autofillHints: const [AutofillHints.username],
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            controller: _password,
                            label: 'Password',
                            placeholder: 'Password',
                            validator: Validators.requiredPassword,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.password],
                            onSubmitted: (_) => _signIn(),
                          ),
                        ],
                      ),
                    ),
                    if (_error case final message?) ...[
                      const SizedBox(height: AppSpacing.md),
                      Text(message, style: AppTextStyles.error),
                    ],
                    const SizedBox(height: AppSpacing.xl),
                    AppButton(
                      label: 'Sign in',
                      isLoading: _busy,
                      onPressed: _signIn,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
