import 'person.dart';

/// A chat group. [members] does not include the signed-in person.
class Group {
  const Group({
    required this.id,
    required this.name,
    required this.members,
    this.createdByMe = false,
    this.unreadCount = 0,
  });

  final String id;
  final String name;
  final List<Person> members;
  final bool createdByMe;
  final int unreadCount;

  List<String> get memberNames => [for (final person in members) person.name];

  /// Includes the signed-in person.
  int get memberCount => members.length + 1;

  Group copyWith({String? name, List<Person>? members, int? unreadCount}) {
    return Group(
      id: id,
      name: name ?? this.name,
      members: members ?? this.members,
      createdByMe: createdByMe,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}

/// One message in a group chat.
class GroupMessage {
  const GroupMessage({
    required this.id,
    required this.senderName,
    required this.body,
    required this.sentAt,
    this.isMine = false,
  });

  /// A row of the `messages` table. The sender's name comes from [group].
  factory GroupMessage.fromRow(
    Map<String, dynamic> row, {
    required Group group,
    required String myId,
  }) {
    final senderId = row['sender_id'] as String;
    final sender = group.members.where((person) => person.id == senderId);

    return GroupMessage(
      id: row['id'] as String,
      senderName: sender.isEmpty ? 'Former member' : sender.first.name,
      body: row['body'] as String,
      sentAt: DateTime.parse(row['created_at'] as String).toLocal(),
      isMine: senderId == myId,
    );
  }

  final String id;
  final String senderName;
  final String body;
  final DateTime sentAt;
  final bool isMine;
}
