import 'package:flutter/cupertino.dart';

import '../core/styles/app_text_styles.dart';

/// A tappable text link. With [prefix] it reads like "Already have an
/// account? Log in", where only the last part is the link.
class TextLink extends StatelessWidget {
  const TextLink({
    super.key,
    required this.label,
    required this.onPressed,
    this.prefix,
    this.alignment = Alignment.center,
    this.color,
  });

  final String label;
  final VoidCallback onPressed;
  final String? prefix;
  final Alignment alignment;

  /// Overrides the text colour, for links that sit on a photo.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(vertical: 12),
        minimumSize: const Size(44, 44),
        onPressed: onPressed,
        child: Text.rich(
          TextSpan(
            children: [
              if (prefix != null)
                TextSpan(
                  text: '$prefix ',
                  style: color == null
                      ? AppTextStyles.subhead.secondary(context)
                      : AppTextStyles.subhead.copyWith(
                          color: color!.withValues(alpha: 0.8),
                        ),
                ),
              TextSpan(
                text: label,
                style: AppTextStyles.label.copyWith(
                  color: color ?? CupertinoTheme.of(context).primaryColor,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
