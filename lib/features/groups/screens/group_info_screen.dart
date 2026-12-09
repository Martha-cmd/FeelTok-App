import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_avatar.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/run_with_alert.dart';
import '../../profile/data/profile_store.dart';
import '../data/group_store.dart';

/// Group name, members, and for the creator, Edit and Delete.
class GroupInfoScreen extends StatelessWidget {
  const GroupInfoScreen({super.key, required this.groupId});

  final String groupId;

  Future<void> _delete(BuildContext context, String name) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Delete "$name"?',
      message: 'The group and all its messages will be removed for everyone.',
      confirmLabel: 'Delete group',
    );
    if (!confirmed || !context.mounted) return;

    final deleted = await runWithAlert(
      context,
      () => GroupStore.instance.delete(groupId),
    );
    if (deleted && context.mounted) context.go(AppRoutes.groups);
  }

  @override
  Widget build(BuildContext context) {
    final store = GroupStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final group = store.groupById(groupId);
        if (group == null) return const PageScaffold(children: []);

        final members = [
          ProfileStore.instance.displayName,
          ...group.memberNames,
        ];

        return PageScaffold(
          title: 'Group info',
          topPadding: AppSpacing.xl,
          children: [
            Center(child: AppAvatar(name: group.name, size: 72)),
            const SizedBox(height: AppSpacing.md),
            Text(
              group.name,
              textAlign: TextAlign.center,
              style: AppTextStyles.title,
            ),
            Text(
              '${group.memberCount} members',
              textAlign: TextAlign.center,
              style: AppTextStyles.subhead.secondary(context),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text('Members', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.sm),
            for (var i = 0; i < members.length; i++)
              _memberRow(context, members[i], isYou: i == 0),
            if (group.createdByMe) ...[
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: 'Edit group',
                style: AppButtonStyle.outlined,
                onPressed: () =>
                    context.push(AppRoutes.editGroupPath(group.id)),
              ),
              const SizedBox(height: AppSpacing.sm),
              CupertinoButton(
                minimumSize: const Size.fromHeight(AppSizes.controlHeight),
                onPressed: () => _delete(context, group.name),
                child: Text(
                  'Delete group',
                  style: AppTextStyles.button.copyWith(color: AppColors.red),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _memberRow(BuildContext context, String name, {required bool isYou}) {
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.palette.separator, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          AppAvatar(name: name, size: 36),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              isYou ? '$name (You)' : name,
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }
}
