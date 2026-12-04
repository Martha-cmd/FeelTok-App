import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/settings_section.dart';
import '../data/notification_preferences.dart';

/// Switches for the notifications the person wants.
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = NotificationPreferences.instance;

    return ListenableBuilder(
      listenable: prefs,
      builder: (context, _) => PageScaffold(
        title: 'Notifications',
        topPadding: AppSpacing.xl,
        children: [
          SettingsSection(
            footer:
                'Push notifications arrive in a later release. '
                'Your choices are saved for then.',
            children: [
              _switchTile(
                'Likes on my posts',
                prefs.likes,
                (v) => prefs.likes = v,
              ),
              _switchTile(
                'Group messages',
                prefs.groupMessages,
                (v) => prefs.groupMessages = v,
              ),
              _switchTile(
                'Daily reminder to log an emotion',
                prefs.dailyReminder,
                (v) => prefs.dailyReminder = v,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _switchTile(String title, bool value, ValueChanged<bool> onChanged) {
    return SettingsTile(
      title: title,
      showChevron: false,
      trailing: CupertinoSwitch(
        value: value,
        activeTrackColor: AppColors.green,
        onChanged: onChanged,
      ),
    );
  }
}
