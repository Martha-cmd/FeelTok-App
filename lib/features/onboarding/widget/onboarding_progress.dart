import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';

/// A small pill that fills with green as the person moves through the pages.
class OnboardingProgress extends StatelessWidget {
  const OnboardingProgress({
    super.key,
    required this.currentPage,
    required this.pageCount,
  });

  final int currentPage;
  final int pageCount;

  static const double _width = 44;
  static const double _height = 8;

  @override
  Widget build(BuildContext context) {
    final filled = _width * (currentPage + 1) / pageCount;

    return Semantics(
      label: 'Page ${currentPage + 1} of $pageCount',
      child: Container(
        width: _width,
        height: _height,
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(_height),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: filled,
            height: _height,
            decoration: BoxDecoration(
              color: AppColors.green,
              borderRadius: BorderRadius.circular(_height),
            ),
          ),
        ),
      ),
    );
  }
}
