import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/app_navigation_bar.dart';
import '../../../widgets/load_gate.dart';
import '../../../widgets/run_with_alert.dart';
import '../data/group_store.dart';
import '../widget/chat_input_bar.dart';
import '../widget/message_bubble.dart';

/// Messages in one group. Only members can open it.
class GroupChatScreen extends StatefulWidget {
  const GroupChatScreen({super.key, required this.groupId});

  final String groupId;

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  final GroupStore _store = GroupStore.instance;

  StreamSubscription<void>? _messages;
  bool _isReady = false;
  bool _isOffline = false;

  @override
  void dispose() {
    _messages?.cancel();
    super.dispose();
  }

  /// Fetches the latest members, then listens for messages.
  Future<void> _open() async {
    await _store.load();
    if (!mounted) return;
    setState(() => _isReady = true);
    _store.markRead(widget.groupId);
    _messages = _store.watch(
      widget.groupId,
      onError: (_) {
        if (mounted) setState(() => _isOffline = true);
      },
    );
  }

  Future<bool> _send(String text) {
    return runWithAlert(context, () => _store.send(widget.groupId, text));
  }

  @override
  Widget build(BuildContext context) {
    if (_isReady) return _chat();

    // Loading and error states keep the back button.
    return CupertinoPageScaffold(
      backgroundColor: context.palette.background,
      navigationBar: buildAppNavigationBar(context),
      child: LoadGate(
        load: _open,
        hasData: () => _isReady,
        errorTitle: 'Could not open this chat',
        builder: (_) => const SizedBox.shrink(),
      ),
    );
  }

  Widget _chat() {
    return ListenableBuilder(
      listenable: _store,
      builder: (context, _) {
        final group = _store.groupById(widget.groupId);
        if (group == null) return const _MissingGroup();

        final messages = _store.messagesFor(group.id).reversed.toList();

        return CupertinoPageScaffold(
          backgroundColor: context.palette.background,
          navigationBar: buildAppNavigationBar(
            context,
            title: group.name,
            trailing: AppIconButton(
              icon: CupertinoIcons.info,
              semanticLabel: 'Group info',
              onPressed: () => context.push(AppRoutes.groupInfoPath(group.id)),
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: messages.isEmpty
                      ? Center(
                          child: Text(
                            'No messages yet. Say hello.',
                            style: AppTextStyles.subhead.secondary(context),
                          ),
                        )
                      : ListView.separated(
                          reverse: true,
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          itemCount: messages.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.sm),
                          itemBuilder: (_, index) =>
                              MessageBubble(message: messages[index]),
                        ),
                ),
                if (_isOffline)
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Text(
                      'Live updates stopped. Reopen the chat to reconnect.',
                      style: AppTextStyles.error,
                    ),
                  ),
                ChatInputBar(onSend: _send),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Shown if the group was deleted while its chat was open.
class _MissingGroup extends StatelessWidget {
  const _MissingGroup();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: buildAppNavigationBar(context),
      child: const Center(child: Text('This group no longer exists.')),
    );
  }
}
