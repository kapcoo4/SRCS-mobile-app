import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:scrs/Screens/Admin/AdminDashboard.dart';
import 'package:scrs/Authentication/Loginpage.dart';
import 'package:scrs/Screens/Volunteers/VolunteerDashboard.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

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

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final supabase = Supabase.instance.client;
  String? volunteerId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _initAuth();
  }

  Future<void> _initAuth() async {
    final session = supabase.auth.currentSession;
    if (session != null) {
      final email = session.user.email;

      if (email == "admin@gmail.com") {
        setState(() {
          isLoading = false;
        });
        return;
      }

      // fetch volunteerId only once
      final response =
          await supabase
              .from('Volunteers')
              .select('id')
              .eq('email', email!)
              .maybeSingle();

      setState(() {
        volunteerId = response?['id']?.toString();
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final session = supabase.auth.currentSession;

    if (session != null) {
      final email = session.user.email;

      if (email == "admin@gmail.com") {
        return const AdminDashboard();
      }

      // ✅ No more FutureBuilder → no infinite loop
      return Volunteerdashboard(volunteerId: volunteerId ?? "unknown");
    } else {
      return const Loginpage();
    }
  }
}
