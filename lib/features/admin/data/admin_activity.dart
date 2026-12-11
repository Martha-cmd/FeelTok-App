class AdminActivity {
  const AdminActivity({
    required this.kind,
    required this.theme,
    required this.body,
    required this.createdAt,
  });

  factory AdminActivity.fromRow(Map<String, dynamic> row) => AdminActivity(
    kind: row['kind'] as String,
    theme: row['theme'] as String,
    body: row['body'] as String?,
    createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
  );

  final String kind;
  final String theme;
  final String? body;
  final DateTime createdAt;
}
