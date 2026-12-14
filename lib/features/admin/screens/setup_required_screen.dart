import 'package:flutter/cupertino.dart';

import '../../../widgets/page_scaffold.dart';
import '../../../widgets/state_message.dart';
import '../widget/admin_layout.dart';

/// Shown when the panel was started without the Supabase settings.
class SetupRequiredScreen extends StatelessWidget {
  const SetupRequiredScreen({super.key});

  @override
  Widget build(BuildContext context) => const PageScaffold(
    title: AdminLayout.title,
    children: [
      StateMessage(
        icon: CupertinoIcons.settings,
        title: 'Not set up yet',
        message: 'The admin panel requires a configured backend.',
      ),
    ],
  );
}
