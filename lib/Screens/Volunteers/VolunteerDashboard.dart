import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Authentication/Loginpage.dart';
import 'package:scrs/models/Cards.dart';
import 'package:scrs/models/Lists.dart';
import 'package:scrs/notificationScreen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Volunteerdashboard extends StatefulWidget {
  final String volunteerId;

  const Volunteerdashboard({super.key, required this.volunteerId});

  @override
  State<Volunteerdashboard> createState() => _VolunteerdashboardState();
}

class _VolunteerdashboardState extends State<Volunteerdashboard> {
  String? volunteerName;

  @override
  void initState() {
    super.initState();
    _fetchVolunteerName();
  }

  Future<void> _fetchVolunteerName() async {
    final supabase = Supabase.instance.client;

    final response =
        await supabase
            .from('Volunteers')
            .select('fullname')
            .eq('id', widget.volunteerId)
            .maybeSingle();

    setState(() {
      volunteerName = response?['fullname'] ?? "Volunteer";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset('Images/Logo.png', height: 50),
                    const SizedBox(width: 5),
                    Text(
                      'SRCS Volunteer',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      },
                      child: const Icon(Icons.notifications_outlined, size: 30),
                    ),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () async {
                        final supabase = Supabase.instance.client;

                        // 1. Sign out the user
                        await supabase.auth.signOut();

                        // 2. Navigate to LoginPage (replace stack so no blank screen)
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Loginpage(),
                          ),
                          (route) => false,
                        );
                      },
                      child: Text(
                        'Logout',
                        style: GoogleFonts.poppins(
                          fontSize: 19,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(thickness: 1),
                const SizedBox(height: 20),

                // 👇 Personalized welcome
                Text(
                  'Welcome, ${volunteerName ?? "..."}!',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                ),

                const SizedBox(height: 30),

                // Example stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StatCard(
                      title: 'Events Joined',
                      stat: '12',
                      icon: Icons.event_outlined,
                      iconcolor: Colors.red,
                      iconcontainercolor: const Color.fromARGB(
                        255,
                        255,
                        233,
                        233,
                      ),
                    ),
                    StatCard(
                      title: 'Total Hours',
                      stat: '156',
                      icon: Icons.access_time,
                      iconcolor: Colors.green,
                      iconcontainercolor: const Color.fromARGB(
                        255,
                        207,
                        238,
                        211,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Text(
                  'Upcoming Events',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 25),

                EventList(volunteerId: widget.volunteerId),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
