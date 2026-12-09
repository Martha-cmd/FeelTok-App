import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/loading_view.dart';
import '../../../widgets/screen_header.dart';
import '../../../widgets/state_message.dart';
import '../data/group_store.dart';
import '../widget/group_tile.dart';

/// The Groups tab: the person's chat groups, newest activity first.
class GroupsScreen extends StatefulWidget {
  const GroupsScreen({super.key});

  @override
  State<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends State<GroupsScreen> {
  final GroupStore _store = GroupStore.instance;

  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      await _store.load();
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Pull to refresh keeps the list on screen while it reloads.
  Future<void> _refresh() async {
    try {
      await _store.load();
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: context.palette.background,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ScreenHeader(
              title: 'Groups',
              trailing: [
                AppIconButton(
                  icon: CupertinoIcons.add,
                  semanticLabel: 'New group',
                  filled: true,
                  onPressed: () => context.push(AppRoutes.newGroup),
                ),
              ],
            ),
            Expanded(child: _body()),
          ],
        ),
      ),
    );
  }

  Widget _body() {
    if (_isLoading) return const LoadingView();
    if (_hasError) {
      return StateMessage(
        icon: CupertinoIcons.wifi_exclamationmark,
        title: 'Could not load your groups',
        message: 'Check your connection and try again.',
        actionLabel: 'Try again',
        onAction: _load,
      );
    }

    return ListenableBuilder(
      listenable: _store,
      builder: (context, _) {
        final groups = _store.groups;
        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            CupertinoSliverRefreshControl(onRefresh: _refresh),
            if (groups.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: StateMessage(
                  icon: CupertinoIcons.person_2,
                  title: 'No groups yet',
                  message:
                      'Create a group to chat with the people you care about.',
                  actionLabel: 'Create a group',
                  onAction: () => context.push(AppRoutes.newGroup),
                ),
              ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSizes.tabBarClearance + AppSpacing.xl,
              ),
              sliver: SliverList.builder(
                itemCount: groups.length,
                itemBuilder: (_, index) {
                  final group = groups[index];
                  return GroupTile(
                    group: group,
                    lastMessage: _store.lastMessage(group.id),
                    onTap: () =>
                        context.push(AppRoutes.groupChatPath(group.id)),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
