import '../../../core/error/guard.dart';
import '../../../core/network/supabase_service.dart';

/// Reads and updates the signed-in person's `profiles` row.
class ProfileRepository {
  Future<({String name, String story})> mine() {
    return guard(() async {
      final row = await SupabaseService.client
          .from('profiles')
          .select('display_name, story')
          .eq('id', SupabaseService.userId)
          .single();
      return (
        name: row['display_name'] as String,
        story: row['story'] as String,
      );
    });
  }

  Future<void> update({required String name, required String story}) {
    return guard(
      () => SupabaseService.client
          .from('profiles')
          .update({'display_name': name, 'story': story})
          .eq('id', SupabaseService.userId),
    );
  }
}
