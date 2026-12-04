import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/loading_view.dart';
import '../../../widgets/post_card.dart';
import '../../../widgets/state_message.dart';
import '../../notifications/data/notification_store.dart';
import '../../posts/data/post.dart';
import '../../posts/data/post_store.dart';
import '../widget/active_filter_bar.dart';
import '../widget/feed_header.dart';
import '../widget/theme_filter_sheet.dart';

/// The home tab: posts and curated stories, newest first, filterable by theme.
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final PostStore _posts = PostStore.instance;
  final NotificationStore _notifications = NotificationStore.instance;

  bool _isLoading = true;
  bool _hasError = false;
  HiSixTheme? _theme;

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
      await _posts.load();
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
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
            ListenableBuilder(
              listenable: _notifications,
              builder: (_, _) => FeedHeader(
                hasUnread: _notifications.hasUnread,
                isFiltered: _theme != null,
                onNotificationsPressed: () =>
                    context.push(AppRoutes.notifications),
                onFilterPressed: () => showThemeFilterSheet(
                  context,
                  selected: _theme,
                  onSelected: (theme) => setState(() => _theme = theme),
                ),
              ),
            ),
            if (_theme != null)
              ActiveFilterBar(
                theme: _theme!,
                onClear: () => setState(() => _theme = null),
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
        title: 'Could not load the feed',
        message: 'Check your connection and try again.',
        actionLabel: 'Try again',
        onAction: _load,
      );
    }

    return ListenableBuilder(
      listenable: _posts,
      builder: (_, _) {
        final items = _posts.filtered(_theme);
        if (items.isEmpty) return _emptyState();
        return _list(items);
      },
    );
  }

  Widget _emptyState() {
    final isFiltered = _theme != null;
    return StateMessage(
      icon: CupertinoIcons.heart,
      title: isFiltered ? 'Nothing here yet' : 'No posts yet',
      message: isFiltered
          ? 'No ${_theme!.label} posts match. Try another theme.'
          : 'Be the first to share how you feel. Tap + to post.',
      actionLabel: isFiltered ? 'Clear filter' : null,
      onAction: isFiltered ? () => setState(() => _theme = null) : null,
    );
  }

  Widget _list(List<Post> items) {
    return CustomScrollView(
      slivers: [
        CupertinoSliverRefreshControl(onRefresh: _load),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.sm,
            AppSpacing.xl,
            AppSizes.tabBarClearance + AppSpacing.xl,
          ),
          sliver: SliverList.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (_, index) => PostCard(
              post: items[index],
              onLike: () => _posts.toggleLike(items[index].id),
            ),
          ),
        ),
      ],
    );
  }
}
