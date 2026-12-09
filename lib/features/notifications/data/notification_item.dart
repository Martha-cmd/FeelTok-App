import 'package:flutter/painting.dart';

/// One entry in the notifications list: a short tip from FeelTok.
class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.text,
    required this.color,
    this.isUnread = true,
  });

  final String id;
  final String title;
  final String text;
  final Color color;
  final bool isUnread;

  NotificationItem markRead() => NotificationItem(
    id: id,
    title: title,
    text: text,
    color: color,
    isUnread: false,
  );
}
