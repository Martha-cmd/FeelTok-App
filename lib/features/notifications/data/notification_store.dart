import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../../../core/styles/app_colors.dart';
import 'notification_item.dart';

/// Sample notifications. Push notifications (FA-12) are a later release, so
/// this list only holds made-up data.
class NotificationStore extends ChangeNotifier {
  NotificationStore._() {
    final now = DateTime.now();
    _items = [
      NotificationItem(
        id: 'n1',
        text: 'Dio sent you love on your post',
        createdAt: now.subtract(const Duration(hours: 2)),
        color: AppColors.avatarPink,
      ),
      NotificationItem(
        id: 'n2',
        text: 'Ken invited you to a therapy group',
        createdAt: now.subtract(const Duration(hours: 2, minutes: 10)),
        color: const Color(0xFFA8DDF7),
      ),
      NotificationItem(
        id: 'n3',
        text: 'How are you feeling today? Log a happy emotion',
        createdAt: DateTime(now.year, now.month, now.day, 8),
        color: AppColors.green,
      ),
      NotificationItem(
        id: 'n4',
        text: 'How are you feeling today? Log a happy emotion',
        createdAt: now.subtract(const Duration(days: 1)),
        color: AppColors.green,
      ),
    ];
  }

  static final NotificationStore instance = NotificationStore._();

  late List<NotificationItem> _items;

  List<NotificationItem> get items => List.unmodifiable(_items);

  bool get hasUnread => _items.any((item) => item.isUnread);

  void markAllRead() {
    if (!hasUnread) return;
    _items = _items.map((item) => item.markRead()).toList();
    notifyListeners();
  }
}
