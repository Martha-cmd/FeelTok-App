import 'package:flutter/cupertino.dart';

import '../../../core/utils/date_labels.dart';
import '../data/admin_activity.dart';

class ActivityTile extends StatelessWidget {
  const ActivityTile({super.key, required this.activity});
  final AdminActivity activity;

  @override
  Widget build(BuildContext context) {
    final kind = activity.kind == 'post' ? 'Post' : 'Emotion log';
    final body = activity.body;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$kind · ${activity.theme}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Text(DateLabels.isoDate(activity.createdAt)),
          if (body != null && body.trim().isNotEmpty) Text(body),
        ],
      ),
    );
  }
}
