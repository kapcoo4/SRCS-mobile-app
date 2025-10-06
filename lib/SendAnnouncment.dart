import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart' as auth;
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  Future<void> sendNotification() async {
    try {
      // Load your service account credentials
      final accountCredentials = auth.ServiceAccountCredentials.fromJson(
        json.decode(
          await DefaultAssetBundle.of(
            context,
          ).loadString("assets/service-account.json"),
        ),
      );

      // Define the required scope
      const scopes = ['https://www.googleapis.com/auth/firebase.messaging'];

      // Get auth client
      final client = await auth.clientViaServiceAccount(
        accountCredentials,
        scopes,
      );

      // Replace with your Firebase Project ID
      const String projectId = "srcs-15987";

      final url = Uri.parse(
        "https://fcm.googleapis.com/v1/projects/$projectId/messages:send",
      );

      final response = await client.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "message": {
            "topic": "allUsers",
            "notification": {
              "title": _titleController.text,
              "body": _bodyController.text,
            },
          },
        }),
      );

      if (response.statusCode == 200) {
        // ✅ Save to Supabase
        final supabase = Supabase.instance.client;
        await supabase.from('notifications').insert({
          'title': _titleController.text,
          'message': _bodyController.text,
        });

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("✅ Notification sent!")));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("❌ Failed: ${response.body}")));
      }

      client.close();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("⚠️ Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Announcements")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: _bodyController,
              decoration: const InputDecoration(labelText: "Message"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: sendNotification,
              child: const Text("Send"),
            ),
          ],
        ),
      ),
    );
  }
}
