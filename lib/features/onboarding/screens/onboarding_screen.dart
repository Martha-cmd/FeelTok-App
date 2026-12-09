import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/text_link.dart';
import '../../../core/storage/onboarding_flag.dart';
import '../data/onboarding_pages.dart';
import '../widget/onboarding_page.dart';
import '../widget/onboarding_progress.dart';

/// Three swipeable pages. The last one offers "Create an account" and "Log in".
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const double _maxContentWidth = 420;
  // Button (44) + link slot (44) + gap (16) + progress bar (8).
  static const double _controlsHeight = 112;
  static const double _bottomMargin = AppSpacing.xl;
  static const double _gapAboveControls = AppSpacing.xl;

  final PageController _controller = PageController();
  int _page = 0;

  bool get _isLastPage => _page == onboardingPages.length - 1;

  void _onPageChanged(int index) {
    setState(() => _page = index);
    if (_isLastPage) OnboardingFlag.markSeen();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return CupertinoPageScaffold(
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: onboardingPages.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (_, index) => OnboardingPage(
              data: onboardingPages[index],
              bottomSpace:
                  bottomInset +
                  _bottomMargin +
                  _controlsHeight +
                  _gapAboveControls,
            ),
          ),
          Positioned(
            left: AppSpacing.xl,
            right: AppSpacing.xl,
            bottom: bottomInset + _bottomMargin,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: _controls(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _controls() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_isLastPage)
          AppButton(
            label: 'Enter invite code',
            onPressed: () => context.push(AppRoutes.invite),
          )
        else
          AppButton(
            label: 'Next',
            icon: CupertinoIcons.arrow_right,
            onPressed: _next,
          ),
        // The link slot is always reserved so the button and the progress
        // bar stay in the same place on every page.
        Visibility(
          visible: _isLastPage,
          maintainSize: true,
          maintainState: true,
          maintainAnimation: true,
          child: TextLink(
            prefix: 'Already have an account?',
            label: 'Log in',
            color: AppColors.white,
            onPressed: () => context.push(AppRoutes.login),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Align(
          alignment: Alignment.centerLeft,
          child: OnboardingProgress(
            currentPage: _page,
            pageCount: onboardingPages.length,
          ),
        ),
      ],
    );
  }
}
