import 'package:feeltok/core/styles/app_theme.dart';
import 'package:feeltok/features/calendar/screens/calendar_screen.dart';
import 'package:feeltok/features/calendar/screens/day_entries_screen.dart';
import 'package:feeltok/features/calendar/screens/log_emotion_screen.dart';
import 'package:feeltok/features/feed/screens/feed_screen.dart';
import 'package:feeltok/features/groups/screens/group_chat_screen.dart';
import 'package:feeltok/features/groups/screens/group_editor_screen.dart';
import 'package:feeltok/features/groups/screens/group_info_screen.dart';
import 'package:feeltok/features/groups/screens/groups_screen.dart';
import 'package:feeltok/features/insights/screens/emotions_index_screen.dart';
import 'package:feeltok/features/notifications/screens/notifications_screen.dart';
import 'package:feeltok/features/posts/screens/create_post_screen.dart';
import 'package:feeltok/features/profile/screens/invite_friends_screen.dart';
import 'package:feeltok/features/profile/screens/my_posts_screen.dart';
import 'package:feeltok/features/profile/screens/notification_settings_screen.dart';
import 'package:feeltok/features/profile/screens/settings_screen.dart';
import 'package:feeltok/features/profile/screens/themes_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Builds each screen in light and dark to catch crashes and layout errors.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Use the real font, because the default test font is much wider.
  setUpAll(() async {
    final geist = FontLoader('Geist')
      ..addFont(rootBundle.load('assets/fonts/Geist.ttf'));
    await geist.load();
  });

  final screens = <String, Widget Function()>{
    'feed': () => const FeedScreen(),
    'calendar': () => const CalendarScreen(),
    'day entries': () => DayEntriesScreen(day: DateTime.now()),
    'log emotion': () => const LogEmotionScreen(),
    'emotions index': () => const EmotionsIndexScreen(),
    'notifications': () => const NotificationsScreen(),
    'create post': () => const CreatePostScreen(),
    'groups': () => const GroupsScreen(),
    'group chat': () => const GroupChatScreen(groupId: 'g1'),
    'group info': () => const GroupInfoScreen(groupId: 'g1'),
    'new group': () => const GroupEditorScreen(),
    'settings': () => const SettingsScreen(),
    'themes': () => const ThemesScreen(),
    'notification settings': () => const NotificationSettingsScreen(),
    'invite friends': () => const InviteFriendsScreen(),
    'my posts': () => const MyPostsScreen(),
  };

  // 390 is a current iPhone; 320 is the narrowest supported phone.
  for (final width in [390.0, 320.0]) {
    for (final brightness in Brightness.values) {
      for (final entry in screens.entries) {
        testWidgets(
          '${entry.key} builds at ${width.toInt()} wide in ${brightness.name} mode',
          (tester) async {
            tester.view.physicalSize = Size(width * 3, 2532);
            tester.view.devicePixelRatio = 3;
            addTearDown(tester.view.reset);

            await tester.pumpWidget(
              CupertinoApp(theme: AppTheme.of(brightness), home: entry.value()),
            );
            await tester.pump(const Duration(seconds: 1));
            await tester.pump();

            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}
