import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';
import 'group.dart';
import 'person.dart';

/// A group with the newest message to preview in the list.
typedef GroupSummary = ({Group group, GroupMessage? lastMessage});

/// Groups, members and messages in Supabase. Row Level Security only returns
/// what belongs to the signed-in person's groups.
class GroupRepository {
  static const int _history = 100;

  Future<List<GroupSummary>> myGroups() {
    return guard(() async {
      final rows = await SupabaseService.client
          .from('groups')
          .select(
            'id, name, created_by, created_at, '
            'group_members(user_id, profiles(display_name)), '
            'messages(id, sender_id, body, created_at)',
          )
          .order('created_at', ascending: false, referencedTable: 'messages')
          .limit(1, referencedTable: 'messages');

      // Newest activity first.
      String activity(Map<String, dynamic> row) {
        final messages = row['messages'] as List;
        final latest = messages.isEmpty ? row : messages.first as Map;
        return latest['created_at'] as String;
      }

      rows.sort((a, b) => activity(b).compareTo(activity(a)));
      return [for (final row in rows) _summary(row)];
    });
  }

  /// Everyone who can be added to a group.
  Future<List<Person>> people() {
    return guard(() async {
      final rows = await SupabaseService.client
          .from('profiles')
          .select('id, display_name')
          .neq('id', SupabaseService.userId)
          .order('display_name', ascending: true);
      return [
        for (final row in rows)
          Person(id: row['id'] as String, name: row['display_name'] as String),
      ];
    });
  }

  Future<String> create(String name, List<String> memberIds) {
    return guard(() async {
      final id = await SupabaseService.client.rpc(
        'create_group',
        params: {'group_name': name, 'member_ids': memberIds},
      );
      return id as String;
    });
  }

  Future<void> update(String id, String name, List<String> memberIds) {
    return guard(
      () => SupabaseService.client.rpc(
        'update_group',
        params: {'gid': id, 'group_name': name, 'member_ids': memberIds},
      ),
    );
  }

  Future<void> delete(String id) {
    return guard(
      () => SupabaseService.client.from('groups').delete().eq('id', id),
    );
  }

  /// The latest messages of a group, sent again whenever one arrives.
  Stream<List<Map<String, dynamic>>> watchMessages(String groupId) {
    return SupabaseService.client
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('group_id', groupId)
        .order('created_at', ascending: false)
        .limit(_history);
  }

  Future<Map<String, dynamic>> send(String groupId, String body) {
    return guard(
      () => SupabaseService.client
          .from('messages')
          .insert({'group_id': groupId, 'body': body})
          .select()
          .single(),
    );
  }

  GroupSummary _summary(Map<String, dynamic> row) {
    final myId = SupabaseService.userId;
    final members = [
      for (final member in row['group_members'] as List)
        if (member['user_id'] != myId)
          Person(
            id: member['user_id'] as String,
            name: member['profiles']['display_name'] as String,
          ),
    ];
    final group = Group(
      id: row['id'] as String,
      name: row['name'] as String,
      members: members,
      createdByMe: row['created_by'] == myId,
    );
    final messages = row['messages'] as List;

    return (
      group: group,
      lastMessage: messages.isEmpty
          ? null
          : GroupMessage.fromRow(
              messages.first as Map<String, dynamic>,
              group: group,
              myId: myId,
            ),
    );
  }
}
