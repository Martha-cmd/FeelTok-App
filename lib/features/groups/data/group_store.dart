import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../profile/data/profile_store.dart';
import 'group.dart';

/// People who can be added to a group. Made-up names.
const List<String> sampleContacts = [
  'Dio',
  'Ken',
  'Ada',
  'Bayo',
  'Chioma',
  'Mrs Okafor',
  'Tunde',
];

/// Holds groups and messages in memory while the backend is mocked. Real-time
/// chat (FA-10) replaces this with Supabase Realtime.
class GroupStore extends ChangeNotifier {
  GroupStore._() {
    final now = DateTime.now();
    _groups = [
      const Group(
        id: 'g1',
        name: 'My Best Friends (MBFs)',
        memberNames: ['Dio', 'Ken', 'Ada'],
        createdByMe: true,
        unreadCount: 3,
      ),
      const Group(
        id: 'g2',
        name: 'Therapy Group',
        memberNames: ['Ken', 'Chioma', 'Bayo'],
      ),
    ];
    _messages['g1'] = [
      GroupMessage(
        id: 'm1',
        senderName: 'Ada',
        body: 'Who is bringing snacks?',
        sentAt: now.subtract(const Duration(hours: 3)),
      ),
      GroupMessage(
        id: 'm2',
        senderName: 'Dio',
        body: 'What time are we meeting today?',
        sentAt: now.subtract(const Duration(minutes: 20)),
      ),
    ];
    _messages['g2'] = [
      GroupMessage(
        id: 'm3',
        senderName: 'Ken',
        body: "Dr Bernett said he's not coming in today",
        sentAt: now.subtract(const Duration(hours: 9)),
      ),
    ];
  }

  static final GroupStore instance = GroupStore._();

  late List<Group> _groups;
  final Map<String, List<GroupMessage>> _messages = {};

  List<Group> get groups => List.unmodifiable(_groups);

  Group? groupById(String id) {
    for (final group in _groups) {
      if (group.id == id) return group;
    }
    return null;
  }

  List<GroupMessage> messagesFor(String groupId) =>
      List.unmodifiable(_messages[groupId] ?? const []);

  GroupMessage? lastMessage(String groupId) {
    final messages = _messages[groupId];
    return (messages == null || messages.isEmpty) ? null : messages.last;
  }

  /// Simulates fetching the group list.
  Future<void> load() => DevFlags.simulateNetwork();

  String create({required String name, required List<String> members}) {
    final id = 'g${DateTime.now().microsecondsSinceEpoch}';
    _groups.insert(
      0,
      Group(id: id, name: name.trim(), memberNames: members, createdByMe: true),
    );
    notifyListeners();
    return id;
  }

  void update(
    String id, {
    required String name,
    required List<String> members,
  }) {
    final index = _groups.indexWhere((group) => group.id == id);
    if (index == -1) return;
    _groups[index] = _groups[index].copyWith(
      name: name.trim(),
      memberNames: members,
    );
    notifyListeners();
  }

  void delete(String id) {
    _groups.removeWhere((group) => group.id == id);
    _messages.remove(id);
    notifyListeners();
  }

  void markRead(String id) {
    final index = _groups.indexWhere((group) => group.id == id);
    if (index == -1 || _groups[index].unreadCount == 0) return;
    _groups[index] = _groups[index].copyWith(unreadCount: 0);
    notifyListeners();
  }

  void send(String groupId, String body) {
    final text = body.trim();
    if (text.isEmpty) return;
    _messages
        .putIfAbsent(groupId, () => [])
        .add(
          GroupMessage(
            id: 'm${DateTime.now().microsecondsSinceEpoch}',
            senderName: ProfileStore.instance.displayName,
            body: text,
            sentAt: DateTime.now(),
            isMine: true,
          ),
        );
    notifyListeners();
  }
}
