import 'package:flutter/cupertino.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      'active' => ('Active', CupertinoColors.systemGreen),
      'suspended' => ('Suspended', CupertinoColors.systemOrange),
      _ => ('Unknown', CupertinoColors.systemGrey),
    };
    final tint = CupertinoDynamicColor.resolve(color, context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        child: Text(label, style: const TextStyle(fontSize: 13)),
      ),
    );
  }
}
