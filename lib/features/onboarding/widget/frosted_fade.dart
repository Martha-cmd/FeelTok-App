import 'dart:ui';

import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';

/// Covers the lower part of [image] with a frosted-glass layer that fades in
/// smoothly from the clear photo, so there is no visible edge. It spans the
/// full width and runs to the bottom of the screen.
///
/// It blurs a second copy of the photo and fades that copy in with a gradient
/// mask, which keeps the blur perfectly aligned with the sharp photo beneath.
class FrostedFade extends StatelessWidget {
  const FrostedFade({super.key, required this.image});

  final Widget image;

  static const double _blur = 28;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0x00000000),
          Color(0x00000000),
          Color(0x40000000),
          Color(0xB3000000),
          Color(0xFF000000),
        ],
        stops: [0, 0.42, 0.58, 0.72, 0.88],
      ).createShader(bounds),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ImageFiltered(
            imageFilter: ImageFilter.blur(
              sigmaX: _blur,
              sigmaY: _blur,
              tileMode: TileMode.clamp,
            ),
            child: image,
          ),
          ColoredBox(color: AppColors.white.withValues(alpha: 0.12)),
        ],
      ),
    );
  }
}
