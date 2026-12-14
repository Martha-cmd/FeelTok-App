import 'package:flutter/cupertino.dart';

import '../../../widgets/loading_view.dart';
import '../../../widgets/page_scaffold.dart';
import '../../../widgets/state_message.dart';
import '../widget/admin_layout.dart';

/// Shown while the signed-in account's role is being checked.
class AccessCheckScreen extends StatelessWidget {
  const AccessCheckScreen({
    super.key,
    required this.hasFailed,
    required this.onRetry,
  });

  final bool hasFailed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => PageScaffold(
    title: AdminLayout.title,
    children: [
      if (hasFailed)
        StateMessage(
          icon: CupertinoIcons.wifi_exclamationmark,
          title: 'We could not verify your access.',
          message: 'Check your connection and try again.',
          actionLabel: 'Try again',
          onAction: onRetry,
        )
      else
        const LoadingView(),
    ],
  );
}
