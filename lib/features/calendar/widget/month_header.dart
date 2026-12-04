import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/app_icon_button.dart';

/// "December 2026" with previous and next month buttons.
class MonthHeader extends StatelessWidget {
  const MonthHeader({
    super.key,
    required this.month,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppIconButton(
          icon: CupertinoIcons.chevron_left,
          semanticLabel: 'Previous month',
          onPressed: onPrevious,
        ),
        Expanded(
          child: Text(
            DateLabels.monthYear(month),
            textAlign: TextAlign.center,
            style: AppTextStyles.headline,
          ),
        ),
        AppIconButton(
          icon: CupertinoIcons.chevron_right,
          semanticLabel: 'Next month',
          onPressed: onNext,
        ),
      ],
    );
  }
}
