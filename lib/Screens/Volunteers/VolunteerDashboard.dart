import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Authentication/Editprofilepage.dart';
import 'package:scrs/Authentication/Loginpage.dart';
import 'package:scrs/Events.dart';
import 'package:scrs/Screens/Profile.dart';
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
  final supabase = Supabase.instance.client;
  Map<String, dynamic>? volunteerData;

  int _selectedindex = 0;

  void _changepage(index) {
    setState(() {
      _selectedindex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchVolunteerName();
    _fetchVolunteerData();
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

  @override
  Widget build(BuildContext context) {
    if (volunteerData == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final v = volunteerData!;

    final List<Widget> _pages = [
      EventList(volunteerId: widget.volunteerId),
      VolunteerProfile(volunteerId: widget.volunteerId),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Row(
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
                  MaterialPageRoute(builder: (context) => NotificationScreen()),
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
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_selectedindex == 0)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30),
                      Text(
                        'Welcome, ${volunteerName ?? "..."}!',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 25,
                        ),
                      ),
                      SizedBox(height: 30),
                      Text(
                        'Explre Upcoming Events',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 22,
                        ),
                      ),
                      SizedBox(height: 25),
                    ],
                  ),
                if (_selectedindex == 1)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Profile',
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
                              builder:
                                  (context) => EditProfilePage(
                                    volunteer: v,
                                    volunteerId: widget.volunteerId,
                                  ),
                            ),
                          ).then(
                            (_) => _fetchVolunteerData(),
                          ); // refresh after edit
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
                            Icon(Icons.edit, size: 25),
                            SizedBox(width: 10),
                            Text(
                              'Edit',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: 10),
                _pages[_selectedindex],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
