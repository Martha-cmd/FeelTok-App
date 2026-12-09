import 'package:flutter/cupertino.dart';

import '../core/constants/hi_six_theme.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';
import '../core/styles/theme_colors.dart';
import 'app_button.dart';

/// Opens a sheet that explains the six emotions and the colour of each, as used
/// on the calendar and in the Emotions Index.
Future<void> showEmotionColorsSheet(BuildContext context) {
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (_) => const _EmotionColorsSheet(),
  );
}

class _EmotionColorsSheet extends StatelessWidget {
  const _EmotionColorsSheet();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final media = MediaQuery.of(context);

    return Container(
      constraints: BoxConstraints(maxHeight: media.size.height * 0.85),
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
        media.padding.bottom + AppSpacing.lg,
      ),
      child: DefaultTextStyle(
        style: AppTextStyles.body.copyWith(color: palette.label),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Emotion colours', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Each emotion has its own colour on your calendar and in your '
              'Emotions Index.',
              style: AppTextStyles.subhead.secondary(context),
            ),
            const SizedBox(height: AppSpacing.lg),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    for (final theme in HiSixTheme.values) _row(context, theme),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(label: 'Done', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, HiSixTheme theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: theme.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(theme.label, style: AppTextStyles.label),
                const SizedBox(height: 2),
                Text(
                  theme.meaning,
                  style: AppTextStyles.subhead.secondary(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
