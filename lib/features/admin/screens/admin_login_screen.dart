import 'package:flutter/cupertino.dart';

import '../../../core/error/app_exception.dart';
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
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('FeelTok Admin')),
    child: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Super Admin sign-in',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  CupertinoTextField(
                    controller: _email,
                    placeholder: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.username],
                    padding: const EdgeInsets.all(14),
                  ),
                  const SizedBox(height: 12),
                  CupertinoTextField(
                    controller: _password,
                    placeholder: 'Password',
                    obscureText: true,
                    autofillHints: const [AutofillHints.password],
                    padding: const EdgeInsets.all(14),
                    onSubmitted: (_) => _signIn(),
                  ),
                  const SizedBox(height: 16),
                  if (_error case final message?) Text(message),
                  const SizedBox(height: 12),
                  CupertinoButton.filled(
                    onPressed: _busy ? null : _signIn,
                    child: _busy
                        ? const CupertinoActivityIndicator()
                        : const Text('Sign in'),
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
