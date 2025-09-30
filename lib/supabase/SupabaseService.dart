import 'package:supabase_flutter/supabase_flutter.dart';

class Supabaseservice {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> insertEvent(
    String title,
    String description,
    String type,
    String date,
    String time,
    String location,
    String numberofvolunteers,
    String skills,
    String contactPerson,
    String contactPhone,
  ) async {
    try {
      final response = await _supabase.from('Events').insert({
        'Title': title,
        'Description': description,
        'Type': type,
        'Date': date,
        'Time': time,
        'Location': location,
        'Volunteers_needed': numberofvolunteers,
        'Skills_required': skills,
        'contact_person': contactPerson,
        'Contact_number': contactPhone,
      });

      print("✅ Inserted successfully: $response");
    } catch (e) {
      print("❌ Error inserting event: $e");
    }
  }

  Future<void> insertVolunteer(
    String fullname,
    String email,
    String password,
    String phoneNumber,
    String skills,
    String? otherskill,
  ) async {
    try {
      final response = await _supabase.from('Volunteers').insert({
        'fullname': fullname,
        'email': email,
        'password': password,
        'phone_number': phoneNumber,
        'skills': skills,
        'otherskill': otherskill,
      });

      print("✅ Inserted successfully: $response");
    } catch (e) {
      print("❌ Error inserting event: $e");
    }
  }
}
