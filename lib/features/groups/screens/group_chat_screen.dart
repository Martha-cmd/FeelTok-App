import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/app_navigation_bar.dart';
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

  @override
  void initState() {
    super.initState();
    _store.markRead(widget.groupId);
  }

  @override
  Widget build(BuildContext context) {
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
                ChatInputBar(onSend: (text) => _store.send(group.id, text)),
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
