import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Authentication/Loginpage.dart';
import 'package:scrs/Screens/Admin/CreateTaskpage.dart';
import 'package:scrs/Screens/Admin/EditEventPage.dart';
import 'package:scrs/Screens/Admin/FullReportScreen.dart';
import 'package:scrs/Screens/Admin/ViewEventDetails.dart';
import 'package:scrs/SendAnnouncment.dart';
import 'package:scrs/models/example.dart';
import 'package:scrs/models/models.dart';
import 'package:scrs/models/Cards.dart';
import 'package:scrs/models/Lists.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  String activeSection = "events"; // 👈 default view
  final supabase = Supabase.instance.client;

  int totalVolunteers = 0;
  int totalEvents = 0;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final volunteers = await supabase.from("Volunteers").select();
    final events = await supabase.from("Events").select();

    setState(() {
      totalVolunteers = volunteers.length;
      totalEvents = events.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset('Images/Logo.png', height: 50),

                    SizedBox(width: 5),
                    Text(
                      'SRCS Admin',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EventList(volunteerId: ''),
                          ),
                        );
                      },
                      child: Icon(Icons.notifications_outlined, size: 30),
                    ),
                    SizedBox(width: 10),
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
                Divider(thickness: 1),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    StatCard(
                      title: 'Total Events',
                      stat: totalEvents.toString(),
                      icon: Icons.people_outline,
                      iconcolor: Colors.red,
                      iconcontainercolor: Color.fromARGB(255, 255, 233, 233),
                    ),

                    StatCard(
                      title: 'Total Volunteers',
                      stat: totalVolunteers.toString(),
                      icon: Icons.event_outlined,
                      iconcolor: Colors.green,
                      iconcontainercolor: Color.fromARGB(255, 207, 238, 211),
                    ),
                  ],
                ),

                SizedBox(height: 25),

                Container(
                  padding: EdgeInsets.all(8),
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade100,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      FilledButton(
                        onPressed: () {
                          setState(() {
                            activeSection = 'events';
                          });
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Events',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),

                      FilledButton(
                        onPressed: () {
                          setState(() {
                            activeSection = 'volunteers';
                          });
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Volunteers',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),

                      FilledButton(
                        onPressed: () {
                          setState(() {
                            activeSection = 'reports';
                          });
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Reports',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                _buildSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection() {
    switch (activeSection) {
      case 'events':
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Manage Events',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CreateTask()),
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
                      Icon(Icons.add, size: 25),
                      SizedBox(width: 10),
                      Text(
                        'Create',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            AdminEventList(),
          ],
        );

      case 'volunteers':
        return VolunteerList();

      case 'reports':
      default:
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Analytics',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FullReport()),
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
                        'Full Report',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            DashboardStats(),
            SizedBox(height: 10),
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
    }
  }
}
