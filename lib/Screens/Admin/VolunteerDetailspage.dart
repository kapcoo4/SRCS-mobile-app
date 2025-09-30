import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/models/models.dart';
import 'package:scrs/models/Cards.dart';

class VolunteerDetails extends StatelessWidget {
  final Map<String, dynamic> volunteer;

  const VolunteerDetails({super.key, required this.volunteer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Volunteer Details'),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Top volunteer info card (profile later)
              FullVolunteerCard(
                name: volunteer['fullname'] ?? 'Unknown',
                email: volunteer['email'] ?? 'No email',
                phone: volunteer['phone'] ?? 'No phone',
                location: volunteer['location'] ?? 'No location',
                profileimage: '',
                // profileimage: volunteer['profileimage'] ?? 'images/Logo.png', // add later
              ),

              const SizedBox(height: 20),

              // Skills card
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
                      'Skills',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      volunteer['skills'] ?? 'No skills listed',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Stats row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatCard(
                    title: 'Volunteer Id',
                    stat: volunteer['id']?.toString() ?? 'N/A',
                    icon: Icons.numbers_rounded,
                    iconcolor: Colors.red,
                    iconcontainercolor: const Color.fromARGB(
                      255,
                      255,
                      233,
                      233,
                    ),
                  ),
                  StatCard(
                    title: 'Total Events',
                    stat: volunteer['events_contributed']?.toString() ?? '0',
                    icon: Icons.event_outlined,
                    iconcolor: Colors.green,
                    iconcontainercolor: const Color.fromARGB(
                      255,
                      207,
                      238,
                      211,
                    ),
                  ),
                  StatCard(
                    title: 'Hours Contributed',
                    stat: volunteer['hours_contributed']?.toString() ?? '0',
                    icon: Icons.access_time,
                    iconcolor: Colors.blue,
                    iconcontainercolor: const Color.fromARGB(
                      255,
                      227,
                      238,
                      255,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
