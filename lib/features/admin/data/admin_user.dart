class AdminUser {
  const AdminUser({
    required this.id,
    required this.displayName,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.postCount,
    required this.logCount,
    this.lastActive,
  });

  factory AdminUser.fromRow(Map<String, dynamic> row) {
    final lastActive = row['last_active'] as String?;
    return AdminUser(
      id: row['id'] as String,
      displayName: row['display_name'] as String,
      role: row['role'] as String,
      status: row['status'] as String,
      createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
      postCount: (row['post_count'] as num).toInt(),
      logCount: (row['log_count'] as num).toInt(),
      lastActive: lastActive == null
          ? null
          : DateTime.parse(lastActive).toLocal(),
    );
  }

  final String id;
  final String displayName;
  final String role;
  final String status;
  final DateTime createdAt;
  final int postCount;
  final int logCount;
  final DateTime? lastActive;
}
