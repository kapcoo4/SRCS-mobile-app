import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb, Uint8List;
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Supabaseservice {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> insertEvent(
    String title,
    String description,
    // String type,
    String date,
    String time,
    String location,
    String numberofvolunteers,
    // String skills,
    // String contactPerson,
    // String contactPhone,
    String? eventImageUrl, // NEW
  ) async {
    try {
      final response = await _supabase.from('Events').insert({
        'Title': title,
        'Description': description,
        // 'Type': type,
        'Date': date,
        'Time': time,
        'Location': location,
        'Volunteers_needed': numberofvolunteers,
        // 'Skills_required': skills,
        // 'contact_person': contactPerson,
        // 'Contact_number': contactPhone,
        'Event_image': eventImageUrl, // save image url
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
    String? profileImageUrl,
  ) async {
    try {
      final response = await _supabase.from('Volunteers').insert({
        'fullname': fullname,
        'email': email,
        'password': password,
        'phone_number': phoneNumber,
        'skills': skills,
        'otherskill': otherskill,
        'profile_image': profileImageUrl,
      });

      print("✅ Inserted successfully: $response");
    } catch (e) {
      print("❌ Error inserting event: $e");
    }
  }

  Future<String?> uploadProfileImage(File file, String email) async {
    try {
      final fileExt = file.path.split('.').last;
      final fileName = "${DateTime.now().millisecondsSinceEpoch}.$fileExt";

      final filePath = "profile_images/$fileName";

      await _supabase.storage
          .from('volunteer_profiles')
          .upload(
            filePath,
            file,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      final imageUrl = _supabase.storage
          .from('volunteer_profiles')
          .getPublicUrl(filePath);

      return imageUrl;
    } catch (e, stacktrace) {
      print("Upload Error: $e");
      print(stacktrace);
      return null;
    }
  }

  Future<String?> uploadEventImage(dynamic file) async {
    try {
      final fileName = DateTime.now().millisecondsSinceEpoch.toString();

      if (kIsWeb && file is Uint8List) {
        await _supabase.storage
            .from('event_images')
            .uploadBinary(fileName, file);
      } else if (file is File) {
        await _supabase.storage.from('event_images').upload(fileName, file);
      } else {
        throw Exception("Invalid file type");
      }

      return _supabase.storage.from('event_images').getPublicUrl(fileName);
    } catch (e) {
      print("❌ Upload error: $e");
      return null;
    }
  }

  // 🔥 Update Volunteer
  Future<void> updateVolunteer(
    String id,
    String fullname,
    String email,
    String phoneNumber,
    String skill,
    String otherSkill,
    String? profileImage,
  ) async {
    try {
      await _supabase
          .from('volunteers')
          .update({
            'fullname': fullname,
            'email': email,
            'phonenumber': phoneNumber,
            'skills': skill,
            'otherskill': skill == "Other" ? otherSkill : null,
            'profile_image': profileImage,
            'updated_at': DateTime.now().toIso8601String(), // optional
          })
          .eq('id', id);
    } catch (e) {
      throw Exception("Error updating volunteer: $e");
    }
  }
}
