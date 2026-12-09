import 'package:flutter/widgets.dart';

import '../core/config/dev_flags.dart';

/// Marks the corner of every screen while the app runs on made-up data, so
/// nobody mistakes it for the real backend.
class DemoDataBanner extends StatelessWidget {
  const DemoDataBanner({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!DevFlags.mockBackend) return child;

    return Banner(
      message: 'DEMO DATA',
      location: BannerLocation.topStart,
      color: const Color(0xFFB3261E),
      child: child,
    );
  }
}
