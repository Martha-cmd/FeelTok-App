import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';
import 'admin_activity.dart';
import 'admin_user.dart';

class AdminAccessDenied implements Exception {
  const AdminAccessDenied();
}

class AdminRepository {
  Future<bool> isSuperAdmin(String userId) => guard(() async {
    final profile = await SupabaseService.client
        .from('profiles')
        .select('role')
        .eq('id', userId)
        .maybeSingle();
    return profile?['role'] == 'super_admin';
  });

  Future<List<AdminUser>> users() async {
    final rows = await _read(() => SupabaseService.client.rpc('admin_users'));
    return rows.map(AdminUser.fromRow).toList();
  }

  Future<List<AdminActivity>> activity(String userId) async {
    final rows = await _read(
      () => SupabaseService.client.rpc(
        'admin_user_activity',
        params: {'uid': userId},
      ),
    );
    return rows.map(AdminActivity.fromRow).toList();
  }

  Future<List<Map<String, dynamic>>> _read(
    Future<dynamic> Function() call,
  ) async {
    var denied = false;
    final rows = await guard(() async {
      try {
        return (await call() as List).cast<Map<String, dynamic>>();
      } on PostgrestException catch (error) {
        if (error.message != 'not_admin' && error.code != '42501') rethrow;
        denied = true;
        return <Map<String, dynamic>>[];
      }
    });
    if (denied) throw const AdminAccessDenied();
    return rows;
  }
}
