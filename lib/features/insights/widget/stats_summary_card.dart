import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/outlined_card.dart';

/// The total logged and the current streak, side by side.
class StatsSummaryCard extends StatelessWidget {
  const StatsSummaryCard({
    super.key,
    required this.total,
    required this.streak,
  });

  final int total;
  final int streak;

  @override
  Widget build(BuildContext context) {
    return OutlinedCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _figure(
            context,
            '$total',
            'emotions logged',
            CrossAxisAlignment.start,
          ),
          _figure(
            context,
            streak == 1 ? '1 day' : '$streak days',
            'current streak',
            CrossAxisAlignment.end,
          ),
        ],
      ),
    );
  }

  Widget _figure(
    BuildContext context,
    String value,
    String caption,
    CrossAxisAlignment alignment,
  ) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(value, style: AppTextStyles.title.copyWith(fontSize: 32)),
        Text(caption, style: AppTextStyles.caption.secondary(context)),
      ],
    );
  }
}
