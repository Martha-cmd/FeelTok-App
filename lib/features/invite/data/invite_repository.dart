import '../../../core/config/dev_flags.dart';
import '../../../core/error/app_exception.dart';
import '../../../core/network/supabase_service.dart';
import '../domain/invite_code.dart';

/// Checks invite codes on the server.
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
}
