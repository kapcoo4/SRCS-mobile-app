import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Authentication/Loginpage.dart';
import 'package:scrs/Events.dart';
import 'package:scrs/Screens/Admin/CreateTaskpage.dart';
import 'package:scrs/Screens/Admin/FullReportScreen.dart';
import 'package:scrs/Volunteers.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final supabase = Supabase.instance.client;

  int totalVolunteers = 0;
  int totalEvents = 0;
  int _selectedindex = 0;

  void _changepage(index) {
    setState(() {
      _selectedindex = index;
    });
  }

  final List<Widget> _pages = [
    EventList(isAdmin: true),
    VolunteerList(),
    FullReport(),
  ];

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
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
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
                  MaterialPageRoute(builder: (context) => const Loginpage()),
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
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.red,
        currentIndex: _selectedindex,
        onTap: _changepage,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Volunteers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Reports',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Divider(thickness: 1),
                SizedBox(height: 20),

                if (_selectedindex == 0)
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
                            MaterialPageRoute(
                              builder: (context) => CreateTask(),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            207,
                            33,
                            20,
                          ),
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

                _pages[_selectedindex],

                SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
