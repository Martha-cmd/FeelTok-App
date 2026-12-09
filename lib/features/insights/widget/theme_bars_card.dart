import 'package:flutter/cupertino.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/styles/theme_colors.dart';
import '../../../widgets/outlined_card.dart';

/// One bar per Hi Six theme, longest first.
class ThemeBarsCard extends StatelessWidget {
  const ThemeBarsCard({super.key, required this.title, required this.counts});

  final String title;
  final Map<HiSixTheme, int> counts;

  static const double _labelWidth = 104;
  static const double _countWidth = 28;
  static const double _barHeight = 8;

  @override
  Widget build(BuildContext context) {
    final entries = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final maxCount = entries.fold<int>(
      0,
      (max, e) => e.value > max ? e.value : max,
    );

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.label),
          const SizedBox(height: AppSpacing.md),
          for (final entry in entries)
            _row(context, entry.key, entry.value, maxCount),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, HiSixTheme theme, int count, int maxCount) {
    final label = theme.label;
    final fraction = maxCount == 0 ? 0.0 : count / maxCount;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Semantics(
        label: '$label, $count',
        child: ExcludeSemantics(
          child: Row(
            children: [
              SizedBox(
                width: _labelWidth,
                child: Text(label, style: AppTextStyles.subhead),
              ),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(_barHeight),
                  child: Container(
                    height: _barHeight,
                    color: context.palette.surface,
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: fraction,
                      child: Container(color: theme.color),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: _countWidth,
                child: Text(
                  '$count',
                  textAlign: TextAlign.end,
                  style: AppTextStyles.subhead,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
