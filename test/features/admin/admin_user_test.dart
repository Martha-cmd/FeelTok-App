import 'package:feeltok/features/admin/data/admin_activity.dart';
import 'package:feeltok/features/admin/data/admin_user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const date = '2026-12-08T09:30:00Z';
  final row = {
    'id': '1',
    'display_name': 'Demo Member',
    'role': 'user',
    'status': 'suspended',
    'created_at': date,
    'post_count': 2,
    'log_count': 3,
    'last_active': null,
  };
  test('maps the user and allows missing activity', () {
    final user = AdminUser.fromRow(row);
    expect(user.id, '1');
    expect(user.displayName, 'Demo Member');
    expect(user.status, 'suspended');
    expect(user.createdAt.toUtc(), DateTime.parse(date));
    expect(user.postCount, 2);
    expect(user.logCount, 3);
    expect(user.lastActive, isNull);
    expect(
      AdminUser.fromRow({...row, 'last_active': date}).lastActive?.toUtc(),
      DateTime.parse(date),
    );
  });
  test('maps an emotion activity without a note', () {
    final activity = AdminActivity.fromRow({
      'kind': 'emotion',
      'theme': 'love',
      'body': null,
      'created_at': date,
    });
    expect(activity.kind, 'emotion');
    expect(activity.body, isNull);
    expect(activity.createdAt.toUtc(), DateTime.parse(date));
  });
}
