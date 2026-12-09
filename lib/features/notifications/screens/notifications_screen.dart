import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/state_message.dart';
import '../data/notification_item.dart';
import '../data/notification_store.dart';
import '../widget/notification_tile.dart';

/// The notifications list: for now, three fixed tips from FeelTok.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificationStore _store = NotificationStore.instance;

  // Items keep their unread dots for this visit; the store marks them read
  // once the first frame is drawn, which clears the bell badge on the feed.
  late final List<NotificationItem> _items = _store.items;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _store.markAllRead());
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Notifications',
      topPadding: AppSpacing.md,
      children: [
        if (_items.isEmpty)
          const SizedBox(
            height: 400,
            child: StateMessage(
              icon: CupertinoIcons.bell,
              title: 'No notifications yet',
              message: 'When something happens, you will see it here.',
            ),
          ),
        for (final item in _items) NotificationTile(item: item),
      ],
    );
  }
}
