import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../../core/network/supabase_service.dart';
import '../../profile/data/profile_store.dart';
import 'group.dart';
import 'group_repository.dart';
import 'person.dart';

/// Made-up people for the mock backend.
const List<String> _sampleContacts = [
  'Dio',
  'Ken',
  'Ada',
  'Bayo',
  'Chioma',
  'Mrs Okafor',
  'Tunde',
];

/// The person's groups and messages. Made up with the mock backend; otherwise
/// from Supabase, with Realtime for new messages (FA-10).
class GroupStore extends ChangeNotifier {
  GroupStore._() {
    if (DevFlags.mockBackend) _addSamples();
  }

  static final GroupStore instance = GroupStore._();

  final GroupRepository _repository = GroupRepository();

  List<Group> _groups = [];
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

  Future<void> load() async {
    if (DevFlags.mockBackend) return DevFlags.simulateNetwork();

    final summaries = await _repository.myGroups();
    _groups = [for (final summary in summaries) summary.group];
    for (final (:group, :lastMessage) in summaries) {
      // Keep a fuller history if this chat has been opened already.
      final known = _messages[group.id];
      if (lastMessage != null && (known == null || known.length <= 1)) {
        _messages[group.id] = [lastMessage];
      }
    }
    notifyListeners();
  }

  Future<List<Person>> people() async {
    if (DevFlags.mockBackend) {
      return [for (final name in _sampleContacts) Person(id: name, name: name)];
    }
    return _repository.people();
  }

  /// Listens for messages while a chat is open. Cancel the result on leaving.
  StreamSubscription<void>? watch(
    String groupId, {
    required void Function(Object error) onError,
  }) {
    if (DevFlags.mockBackend) return null;

    return _repository.watchMessages(groupId).listen((rows) {
      final group = groupById(groupId);
      if (group == null) return;
      _messages[groupId] = [
        for (final row in rows)
          GroupMessage.fromRow(row, group: group, myId: SupabaseService.userId),
      ]..sort((a, b) => a.sentAt.compareTo(b.sentAt));
      notifyListeners();
    }, onError: onError);
  }

  Future<String> create({
    required String name,
    required List<Person> members,
  }) async {
    if (!DevFlags.mockBackend) {
      final id = await _repository.create(name.trim(), _ids(members));
      await load();
      return id;
    }

    final id = 'g${DateTime.now().microsecondsSinceEpoch}';
    _groups.insert(
      0,
      Group(id: id, name: name.trim(), members: members, createdByMe: true),
    );
    notifyListeners();
    return id;
  }

  Future<void> update(
    String id, {
    required String name,
    required List<Person> members,
  }) async {
    if (!DevFlags.mockBackend) {
      await _repository.update(id, name.trim(), _ids(members));
    }
    final index = _groups.indexWhere((group) => group.id == id);
    if (index == -1) return;
    _groups[index] = _groups[index].copyWith(
      name: name.trim(),
      members: members,
    );
    notifyListeners();
  }

  Future<void> delete(String id) async {
    if (!DevFlags.mockBackend) await _repository.delete(id);
    _groups.removeWhere((group) => group.id == id);
    _messages.remove(id);
    notifyListeners();
  }

  /// Unread counts exist in the sample data only; the database does not track
  /// what each person has read.
  void markRead(String id) {
    final index = _groups.indexWhere((group) => group.id == id);
    if (index == -1 || _groups[index].unreadCount == 0) return;
    _groups[index] = _groups[index].copyWith(unreadCount: 0);
    notifyListeners();
  }

  Future<void> send(String groupId, String body) async {
    final text = body.trim();
    if (text.isEmpty) return;

    final GroupMessage message;
    if (DevFlags.mockBackend) {
      message = GroupMessage(
        id: 'm${DateTime.now().microsecondsSinceEpoch}',
        senderName: ProfileStore.instance.displayName,
        body: text,
        sentAt: DateTime.now(),
        isMine: true,
      );
    } else {
      final row = await _repository.send(groupId, text);
      final group = groupById(groupId);
      if (group == null) return;
      message = GroupMessage.fromRow(
        row,
        group: group,
        myId: SupabaseService.userId,
      );
    }

    final messages = _messages.putIfAbsent(groupId, () => []);
    // Realtime may have delivered it first.
    if (messages.any((known) => known.id == message.id)) return;
    messages.add(message);
    notifyListeners();
  }

  void clear() {
    _groups = [];
    _messages.clear();
    if (DevFlags.mockBackend) _addSamples();
    notifyListeners();
  }

  static List<String> _ids(List<Person> people) => [
    for (final person in people) person.id,
  ];

  void _addSamples() {
    final now = DateTime.now();
    _groups = [
      const Group(
        id: 'g1',
        name: 'My Best Friends (MBFs)',
        members: [
          Person(id: 'Dio', name: 'Dio'),
          Person(id: 'Ken', name: 'Ken'),
          Person(id: 'Ada', name: 'Ada'),
        ],
        createdByMe: true,
        unreadCount: 3,
      ),
      const Group(
        id: 'g2',
        name: 'Therapy Group',
        members: [
          Person(id: 'Ken', name: 'Ken'),
          Person(id: 'Chioma', name: 'Chioma'),
          Person(id: 'Bayo', name: 'Bayo'),
        ],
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
}
