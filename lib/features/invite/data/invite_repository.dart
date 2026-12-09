import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../../core/error/app_exception.dart';
import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';
import '../domain/invite_code.dart';

/// Checks invite codes on the server, and gives members their own (FA-13).
class InviteRepository {
  /// Returns true only for an unused, unexpired code. The code is not marked
  /// used here; that happens when registration succeeds.
  Future<bool> verify(String code) async {
    if (DevFlags.mockBackend) {
      await DevFlags.simulateNetwork();
      return true;
    }

    try {
      final result = await SupabaseService.client.rpc(
        'verify_invite_code',
        params: {'code': InviteCode.clean(code)},
      );
      return result == true;
    } catch (error) {
      throw AppException.from(error);
    }
  }

  /// The signed-in person's unused code, created if they have none. The
  /// database makes the code, so the app never invents one.
  Future<String> myCode() {
    if (DevFlags.mockBackend) return SynchronousFuture('K7M2QX');

    return guard(() async {
      final code = await SupabaseService.client.rpc('my_invite_code');
      return code as String;
    });
  }
}
