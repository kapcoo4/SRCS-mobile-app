import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/SendAnnouncment.dart';
import 'package:scrs/Screens/Profile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class VolunteerList extends StatefulWidget {
  const VolunteerList({super.key});
  @override
  State<VolunteerList> createState() => _VolunteerListState();
}

class _VolunteerListState extends State<VolunteerList> {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchVolunteers() async {
    final response = await _supabase.from('Volunteers').select();
    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: fetchVolunteers(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No volunteers found"));
        }
        final volunteers = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manage Volunteers',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 25),
            Column(
              children:
                  volunteers.map((v) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: VolunteerCard(volunteer: v),
                    );
                  }).toList(),
            ),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdminPage()),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 207, 33, 20),
                padding: EdgeInsets.all(10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.description_outlined, size: 25),
                  SizedBox(width: 10),
                  Text(
                    'Send Announcements',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class VolunteerCard extends StatelessWidget {
  final Map<String, dynamic> volunteer;

  const VolunteerCard({super.key, required this.volunteer});

  @override
  Widget build(BuildContext context) {
    final name = volunteer['fullname'] ?? 'Unknown';
    final email = volunteer['email'] ?? 'No email';
    final skills = volunteer['skills'] ?? 'No skills';
    final phone = volunteer['phone_number'] ?? 'No phone number';
    // final otherskill = volunteer['otherskill'];

    // final profilePath = volunteer['profile_image'];
    final profileUrl = volunteer['profile_image'];

    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.94,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.person_outline_outlined, size: 20),
                          SizedBox(width: 5),
                          Text(
                            name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.workspaces_outline, size: 20),
                      SizedBox(width: 5),
                      Text(skills),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.email_outlined, size: 20),
                      SizedBox(width: 5),
                      Text(email),
                    ],
                  ),
                  SizedBox(height: 10),

                  Row(
                    children: [
                      Icon(Icons.phone, size: 20),
                      SizedBox(width: 5),
                      Text(phone),
                      Spacer(),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage:
                      profileUrl != null ? NetworkImage(profileUrl) : null,
                  child:
                      profileUrl == null
                          ? const Icon(Icons.person, size: 30)
                          : null,
                ),
                SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => VolunteerProfile(
                              volunteerId: volunteer['id'].toString(),
                            ),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.all(8),
                    backgroundColor: Color.fromARGB(255, 219, 42, 42),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'View details',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
