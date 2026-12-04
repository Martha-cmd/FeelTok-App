/// A chat group. [memberNames] does not include the signed-in person.
class Group {
  const Group({
    required this.id,
    required this.name,
    required this.memberNames,
    this.createdByMe = false,
    this.unreadCount = 0,
  });

  final String id;
  final String name;
  final List<String> memberNames;
  final bool createdByMe;
  final int unreadCount;

  /// Includes the signed-in person.
  int get memberCount => memberNames.length + 1;

  Group copyWith({String? name, List<String>? memberNames, int? unreadCount}) {
    return Group(
      id: id,
      name: name ?? this.name,
      memberNames: memberNames ?? this.memberNames,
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

  final String id;
  final String senderName;
  final String body;
  final DateTime sentAt;
  final bool isMine;
}
