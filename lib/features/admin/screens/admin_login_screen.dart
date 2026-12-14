import 'package:flutter/cupertino.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/feeltok_logo.dart';
import '../../auth/data/auth_repository.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key, required this.auth});
  final AuthRepository auth;

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;
  bool _busy = false;
  bool _hidePassword = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_busy) return;
    final email = _email.text.trim();
    final password = _password.text;
    if (email.isEmpty || password.isEmpty) {
      setState(() => _error = 'Enter your email and password.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.auth.signIn(email: email, password: password);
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
                    Text('Email', style: AppTextStyles.label),
                    const SizedBox(height: AppSpacing.sm),
                    _field(
                      controller: _email,
                      placeholder: 'admin@example.com',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.username],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Password', style: AppTextStyles.label),
                    const SizedBox(height: AppSpacing.sm),
                    _field(
                      controller: _password,
                      placeholder: 'Password',
                      obscureText: _hidePassword,
                      autofillHints: const [AutofillHints.password],
                      onSubmitted: (_) => _signIn(),
                      suffix: CupertinoButton(
                        padding: const EdgeInsets.only(right: AppSpacing.sm),
                        onPressed: () =>
                            setState(() => _hidePassword = !_hidePassword),
                        child: Icon(
                          _hidePassword
                              ? CupertinoIcons.eye
                              : CupertinoIcons.eye_slash,
                          size: 18,
                          color: palette.secondaryLabel,
                          semanticLabel: _hidePassword
                              ? 'Show password'
                              : 'Hide password',
                        ),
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

  Widget _field({
    required TextEditingController controller,
    required String placeholder,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.done,
    Iterable<String>? autofillHints,
    bool obscureText = false,
    ValueChanged<String>? onSubmitted,
    Widget? suffix,
  }) {
    final palette = context.palette;
    return CupertinoTextField(
      controller: controller,
      placeholder: placeholder,
      placeholderStyle: AppTextStyles.body.copyWith(color: palette.placeholder),
      style: AppTextStyles.body.copyWith(color: palette.label),
      cursorColor: palette.label,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      obscureText: obscureText,
      autocorrect: !obscureText,
      enableSuggestions: !obscureText,
      onSubmitted: onSubmitted,
      suffix: suffix,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: BorderRadius.circular(AppRadii.input),
        border: Border.all(
          color: palette.border,
          width: AppSizes.inputBorderWidth,
        ),
      ),
    );
  }
}
