import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/state_message.dart';
import '../data/notification_item.dart';
import '../data/notification_store.dart';
import '../widget/notification_tile.dart';

/// Lists notifications under "Today" and "Earlier". Sample data only.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificationStore _store = NotificationStore.instance;
  late final DateTime _now = DateTime.now();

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
    final today = _items
        .where((item) => DateLabels.sameDay(item.createdAt, _now))
        .toList();
    final earlier = _items.where((item) => !today.contains(item)).toList();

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
        if (today.isNotEmpty) ..._section(context, 'Today', today),
        if (earlier.isNotEmpty) ..._section(context, 'Earlier', earlier),
      ],
    );
  }

  List<Widget> _section(
    BuildContext context,
    String title,
    List<NotificationItem> items,
  ) {
    return [
      Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.lg,
          bottom: AppSpacing.xs,
        ),
        child: Text(title, style: AppTextStyles.caption.secondary(context)),
      ),
      for (final item in items) NotificationTile(item: item, now: _now),
    ];
  }
}
