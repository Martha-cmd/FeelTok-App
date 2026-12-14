import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/outlined_card.dart';

/// A small outlined card with an icon, a big value and a label, used for the
/// summary figures at the top of the admin screens.
class AdminStatCard extends StatelessWidget {
  const AdminStatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.accent = AppColors.green,
  });

  final IconData icon;
  final String value;
  final String label;

  /// Background of the icon circle. Brand colours are light, so the icon
  /// stays black.
  final Color accent;

  /// Width that fits two cards side by side on a phone and five on a laptop.
  static const double width = 168;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: OutlinedCard(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
              child: Icon(icon, size: 18, color: AppColors.onAccent),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Scales long values such as dates down instead of cutting
                  // them off.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      value,
                      style: AppTextStyles.title.copyWith(fontSize: 20),
                      maxLines: 1,
                    ),
                  ),
                  Text(
                    label,
                    style: AppTextStyles.caption.secondary(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
