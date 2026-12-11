import 'package:flutter/cupertino.dart';

import '../../../core/utils/date_labels.dart';
import '../data/admin_user.dart';
import 'status_badge.dart';

class AdminUserTile extends StatelessWidget {
  const AdminUserTile({super.key, required this.user, required this.onTap});
  final AdminUser user;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => CupertinoListTile(
    title: Text(user.displayName),
    subtitle: Text('Registered ${DateLabels.isoDate(user.createdAt)}'),
    additionalInfo: StatusBadge(status: user.status),
    trailing: const CupertinoListTileChevron(),
    onTap: onTap,
  );
}
