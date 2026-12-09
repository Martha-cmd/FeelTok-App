import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../widgets/feeltok_logo.dart';
import '../data/onboarding_pages.dart';

/// Shows the logo briefly, then opens the feed for a signed-in user, the
/// onboarding screens for a first-time visitor, or sign in for everyone else.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.isSignedIn});

  final bool Function() isSignedIn;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Duration _delay = Duration(milliseconds: 1800);

  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(_delay, _continue);
  }

  void _continue() {
    if (!mounted) return;
    context.go(widget.isSignedIn() ? AppRoutes.feed : AppRoutes.signedOutHome);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Decode the onboarding photos now, so they are ready when the next
    // screen appears instead of flashing blank.
    for (final page in onboardingPages) {
      precacheImage(page.image, context);
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.green, context.palette.tint],
            stops: const [0.3, 0.7],
          ),
        ),
        child: const Center(child: FeelTokLogo()),
      ),
    );
  }
}
