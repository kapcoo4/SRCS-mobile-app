import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Charts/Eventslinearprogress.dart';
import 'package:scrs/Screens/Admin/CreateTaskpage.dart';
import 'package:scrs/Charts/SkillsDistributionChart.dart';
import 'package:scrs/Charts/VolunteerLineChart.dart';
import 'package:scrs/models/Cards.dart';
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
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                    SizedBox(width: 20),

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
              ),
              Divider(thickness: 1),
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
      ),
    );
  }

  Widget _buildSection() {
    switch (activeSection) {
      case 'events':
        return Eventprogress();

      case 'volunteers':
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        color: Colors.red,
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
