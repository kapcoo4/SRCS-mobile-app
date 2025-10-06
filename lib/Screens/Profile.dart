import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/Authentication/Editprofilepage.dart';
// import 'package:scrs/Screens/Admin/CreateTaskpage.dart';
// import 'package:scrs/models/Cards.dart';
import 'package:scrs/models/models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class VolunteerProfile extends StatefulWidget {
  final String volunteerId;

  const VolunteerProfile({super.key, required this.volunteerId});

  @override
  State<VolunteerProfile> createState() => _VolunteerProfileState();
}

class _VolunteerProfileState extends State<VolunteerProfile> {
  final supabase = Supabase.instance.client;

  Map<String, dynamic>? volunteerData;
  int totalEvents = 0;
  List<Map<String, dynamic>> joinedEvents = [];

  @override
  void initState() {
    super.initState();
    _fetchVolunteerData();
    _fetchJoinedEvents();
  }

  Future<void> _fetchVolunteerData() async {
    try {
      final response =
          await supabase
              .from('Volunteers')
              .select()
              .eq('id', widget.volunteerId)
              .maybeSingle();

      setState(() {
        volunteerData = response;
      });
    } catch (e) {
      debugPrint('Error fetching volunteer profile: $e');
    }
  }

  Future<void> _fetchJoinedEvents() async {
    try {
      final response = await supabase
          .from('JoinedEvents')
          .select('event_id')
          .eq('volunteer_id', widget.volunteerId);

      final eventIds = response.map((e) => e['event_id']).toList();

      if (eventIds.isNotEmpty) {
        final eventsResponse = await supabase
            .from('Events')
            .select('id, Title, Date, Location')
            .inFilter('id', eventIds);

        setState(() {
          totalEvents = eventsResponse.length;
          joinedEvents = List<Map<String, dynamic>>.from(eventsResponse);
        });
      }
    } catch (e) {
      debugPrint('Error fetching joined events: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (volunteerData == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final v = volunteerData!;

    return Material(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              // Profile card
              FullVolunteerCard(
                name: v['fullname'] ?? 'Unknown',
                email: v['email'] ?? 'No email',
                phone: v['phone_number'] ?? 'No phone',
                // location: '',
                profileimage: v['profile_image'] ?? '',
              ),

              const SizedBox(height: 20),

              // Skills
              Container(
                padding: const EdgeInsets.all(30),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Area Of Expertise',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    if (v['skills'] != null &&
                        v['skills'].toString().isNotEmpty &&
                        v['skills'] != "Other") ...[
                      Text(
                        v['skills'],
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                    ],
                    if (v['skills'] == "Other" &&
                        v['otherskill'] != null &&
                        v['otherskill'].toString().isNotEmpty) ...[
                      Text(
                        v['otherskill'],
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Stats row
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     StatCard(
              //       title: 'Volunteer Id',
              //       stat: v['id']?.toString() ?? 'N/A',
              //       icon: Icons.numbers_rounded,
              //       iconcolor: Colors.red,
              //       iconcontainercolor: const Color.fromARGB(255, 255, 233, 233),
              //     ),
              //     StatCard(
              //       title: 'Total Events',
              //       stat: totalEvents.toString(),
              //       icon: Icons.event_outlined,
              //       iconcolor: Colors.green,
              //       iconcontainercolor: const Color.fromARGB(255, 207, 238, 211),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 20),

              // Joined Events
              Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "My Joined Events",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (joinedEvents.isEmpty)
                      Text(
                        "You haven't joined any events yet.",
                        style: GoogleFonts.poppins(fontSize: 16),
                      )
                    else
                      Column(
                        children:
                            joinedEvents.map((event) {
                              return ListTile(
                                leading: const Icon(
                                  Icons.event_available,
                                  color: Colors.red,
                                ),
                                title: Text(
                                  event['Title'] ?? "Untitled Event",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                subtitle: Text(
                                  "${event['Date'] ?? 'No date'} • ${event['Location'] ?? 'No location'}",
                                  style: GoogleFonts.poppins(fontSize: 14),
                                ),
                              );
                            }).toList(),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
