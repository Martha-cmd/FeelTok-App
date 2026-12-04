import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/theme_controller.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/settings_section.dart';

/// Choose System, Light or Dark.
class ThemesScreen extends StatelessWidget {
  const ThemesScreen({super.key});

  static const Map<AppThemeMode, String> _labels = {
    AppThemeMode.system: 'System',
    AppThemeMode.light: 'Light',
    AppThemeMode.dark: 'Dark',
  };

  @override
  Widget build(BuildContext context) {
    final controller = ThemeController.instance;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => PageScaffold(
        title: 'Themes',
        topPadding: AppSpacing.xl,
        children: [
          SettingsSection(
            footer: 'System follows your phone\'s appearance setting.',
            children: [
              for (final mode in AppThemeMode.values)
                SettingsTile(
                  title: _labels[mode]!,
                  showChevron: false,
                  onTap: () => controller.setMode(mode),
                  trailing: mode == controller.mode
                      ? Icon(
                          CupertinoIcons.checkmark,
                          size: 20,
                          color: context.palette.label,
                        )
                      : null,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
