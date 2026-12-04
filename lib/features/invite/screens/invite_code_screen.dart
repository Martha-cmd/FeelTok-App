import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/form_header.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/text_link.dart';
import '../data/invite_repository.dart';
import '../domain/invite_code.dart';
import '../widget/code_input.dart';

/// Asks for the invite code and checks it on the server before registration.
class InviteCodeScreen extends StatefulWidget {
  const InviteCodeScreen({super.key});

  @override
  State<InviteCodeScreen> createState() => _InviteCodeScreenState();
}

class _InviteCodeScreenState extends State<InviteCodeScreen> {
  final InviteRepository _repository = InviteRepository();
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  bool _isLoading = false;
  bool _didRequestFocus = false;
  String? _error;

  bool get _canSubmit => InviteCode.isComplete(_controller.text) && !_isLoading;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _focusAfterTransition();
  }

  /// Opens the keyboard only once the screen has finished sliding in, so the
  /// two animations do not compete and make the transition stutter.
  void _focusAfterTransition() {
    if (_didRequestFocus) return;
    _didRequestFocus = true;

    final animation = ModalRoute.of(context)?.animation;
    if (animation == null || animation.isCompleted) {
      _focusNode.requestFocus();
      return;
    }
    void onStatus(AnimationStatus status) {
      if (status != AnimationStatus.completed) return;
      animation.removeStatusListener(onStatus);
      if (mounted) _focusNode.requestFocus();
    }

    animation.addStatusListener(onStatus);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final code = InviteCode.clean(_controller.text);
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final isValid = await _repository.verify(code);
      if (!mounted) return;
      if (isValid) {
        context.push(AppRoutes.register, extra: code);
      } else {
        setState(
          () => _error =
              'This code is not valid, has expired or was already used.',
        );
      }
    } on AppException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      children: [
        const FormHeader(
          title: 'Enter invitation code',
          subtitle: 'Enter the code your friend sent to you',
        ),
        const SizedBox(height: AppSpacing.xxl),
        CodeInput(
          controller: _controller,
          focusNode: _focusNode,
          hasError: _error != null,
          onChanged: (_) => setState(() => _error = null),
        ),
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            _error!,
            style: AppTextStyles.error,
            textAlign: TextAlign.center,
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: 'Confirm code',
          isLoading: _isLoading,
          onPressed: _canSubmit ? _confirm : null,
        ),
        const SizedBox(height: AppSpacing.lg),
        TextLink(
          prefix: 'Already have an account?',
          label: 'Log in',
          onPressed: () => context.push(AppRoutes.login),
        ),
      ],
    );
  }
}
