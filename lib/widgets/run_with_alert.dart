import 'package:flutter/cupertino.dart';

import '../core/error/app_exception.dart';
import 'app_alert.dart';

/// Runs a save or delete and explains a failure in an alert. Returns true when
/// it worked.
Future<bool> runWithAlert(
  BuildContext context,
  Future<void> Function() action,
) async {
  try {
    await action();
    return true;
  } on AppException catch (error) {
    if (context.mounted) {
      await showAppAlert(
        context,
        title: 'Something went wrong',
        message: error.message,
      );
    }
    return false;
  }
}
