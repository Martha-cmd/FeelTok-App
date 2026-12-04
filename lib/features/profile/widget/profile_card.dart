import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_avatar.dart';

/// The person's name and email at the top of Settings. Tapping it opens Edit
/// profile.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.email,
    required this.onTap,
  });

  final String name;
  final String email;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Edit profile for $name',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: context.palette.surface,
            borderRadius: BorderRadius.circular(AppRadii.card),
          ),
          child: Row(
            children: [
              AppAvatar(name: name, size: 48),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.headline),
                    Text(
                      email,
                      style: AppTextStyles.caption.secondary(context),
                    ),
                  ],
                ),
              ),
              const CupertinoListTileChevron(),
            ],
          ),
        ),
      ),
    );
  }
}
