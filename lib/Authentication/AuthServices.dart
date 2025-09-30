import 'package:supabase_flutter/supabase_flutter.dart';

class Authservice {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<AuthResponse> signinWithEmailPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<AuthResponse> signupWithEmailPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signUp(email: email, password: password);
  }

  Future<void> signout() async {
    await _supabase.auth.signOut();
  }

  String? getCurrentuserEmail() {
    final session = _supabase.auth.currentSession;
    final user = session?.user;
    return user?.email;
  }

  /// 🔹 Fetch volunteer_id from Volunteers table using email
  Future<String?> getVolunteerId() async {
    final email = getCurrentuserEmail();
    if (email == null) return null;

    final response =
        await _supabase
            .from('Volunteers')
            .select('id')
            .eq('email', email)
            .maybeSingle();

    return response?['id'] as String?;
  }
}
