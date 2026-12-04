import 'package:flutter/cupertino.dart';

import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';

/// A card with a thin outline, as used for the Emotions Block and the
/// Emotions Index panels.
class OutlinedCard extends StatelessWidget {
  const OutlinedCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadii.card),
          border: Border.all(color: context.palette.border, width: 0.5),
        ),
        child: child,
      ),
    );
  }
}
