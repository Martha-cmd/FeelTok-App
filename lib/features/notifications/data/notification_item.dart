import 'package:flutter/painting.dart';

/// One line in the notifications list.
class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.color,
    this.isUnread = true,
  });

  final String id;
  final String text;
  final DateTime createdAt;
  final Color color;
  final bool isUnread;

  NotificationItem markRead() => NotificationItem(
    id: id,
    text: text,
    createdAt: createdAt,
    color: color,
    isUnread: false,
  );
}
