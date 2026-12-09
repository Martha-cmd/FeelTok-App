import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../../../core/styles/app_colors.dart';
import 'notification_item.dart';

/// The notifications list. Push notifications (FA-12) are a later release, so
/// for now it holds three fixed tips from FeelTok and nothing else.
class NotificationStore extends ChangeNotifier {
  NotificationStore._();

  static final NotificationStore instance = NotificationStore._();

  List<NotificationItem> _items = const [
    NotificationItem(
      id: 'tip-breaths',
      title: 'Three slow breaths',
      text:
          'Before you reply to a hard message, breathe in for four counts and '
          'out for six. Do it three times. The reply you write after will be '
          'kinder.',
      color: AppColors.green,
    ),
    NotificationItem(
      id: 'tip-name',
      title: 'Say the name',
      text:
          'A thank you lands better when you say who it is for and what they '
          'did. Try it once today.',
      color: AppColors.avatarPink,
    ),
    NotificationItem(
      id: 'tip-apology',
      title: 'An apology without a but',
      text:
          'Say what happened and how you will do better. Leave out the '
          'explanation until they ask for it.',
      color: Color(0xFFA8DDF7),
    ),
  ];

  List<NotificationItem> get items => List.unmodifiable(_items);

  bool get hasUnread => _items.any((item) => item.isUnread);

  void markAllRead() {
    if (!hasUnread) return;
    _items = _items.map((item) => item.markRead()).toList();
    notifyListeners();
  }
}
