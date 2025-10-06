import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Screens/Admin/CreateTaskpage.dart';

import 'package:scrs/models/charts.dart';
import 'package:scrs/models/models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FullReport extends StatefulWidget {
  const FullReport({super.key});

  @override
  State<FullReport> createState() => _FullReportState();
}

class _FullReportState extends State<FullReport> {
  String activeSection = "events";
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
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      'Reports & Analytics',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      'Performance Insights',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w300,
                        fontSize: 17,
                      ),
                    ),
                  ],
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
                      Icon(Icons.file_download_outlined, size: 25),
                      SizedBox(width: 10),
                      Text(
                        'Export',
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
            SizedBox(height: 10),

            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(8),
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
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
                        borderRadius: BorderRadius.circular(16),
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
                      fixedSize: Size(140, 40),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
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
                        activeSection = 'skills';
                      });
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Skills',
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
    );
  }

  Widget _buildSection() {
    switch (activeSection) {
      case 'events':
        return EventProgress();

      case 'volunteers':
        return Column(
          children: [
            SizedBox(height: 15),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12),
              ),

              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.analytics_outlined,
                        color: Appcolors().deepred,
                        size: 40,
                      ),
                      Text(
                        'Monthly Trends',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    height: 300,
                    width: 400,
                    child: VolunteerGrowthChart(),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
          ],
        );

      case 'skills':
      default:
        return SkillsDistribution();
    }
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String stat;
  final IconData icon;
  final Color iconcolor;
  final Color iconcontainercolor;

  const StatCard({
    super.key,
    required this.title,
    required this.stat,
    required this.icon,
    required this.iconcolor,
    required this.iconcontainercolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      width: 165,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: iconcontainercolor,
            ),
            child: Icon(icon, size: 30, color: iconcolor),
          ),
          SizedBox(width: 20),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.black87,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Text(
                  stat,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
