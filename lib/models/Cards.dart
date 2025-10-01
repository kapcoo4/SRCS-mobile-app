import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Screens/Admin/VolunteerDetailspage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EventCard extends StatelessWidget {
  final String title;
  final String location;
  final String date;
  final String time;
  final String volunteercount;
  final String buttontext;
  final Widget route;

  const EventCard({
    super.key,
    required this.title,
    required this.location,
    required this.date,
    required this.time,
    required this.volunteercount,
    required this.buttontext,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.access_time_outlined, color: Colors.grey),
              SizedBox(width: 5),
              Text(
                date,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: 16,
                ),
              ),
              Text(
                ' at $time',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          Row(
            children: [
              Icon(Icons.location_on_outlined, color: Colors.grey),
              SizedBox(width: 5),
              Text(
                location,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$volunteercount Volunteers Needed',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: 16,
                ),
              ),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => route),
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
                  buttontext,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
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
      width: 190,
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

// class VolunteerCard extends StatelessWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerCard({super.key, required this.volunteer});

//   @override
//   Widget build(BuildContext context) {
//     final name = volunteer['fullname'] ?? 'Unknown';
//     final email = volunteer['email'] ?? 'No email';
//     final skills = volunteer['skills'] ?? 'No skills';
//     // final eventscontributed =
//     //     volunteer['events_contributed']?.toString() ?? '0';

//     final joinedEvents = (volunteer['JoinedEvents'] as List?) ?? [];
//     final eventscontributed =
//         joinedEvents.isNotEmpty
//             ? (joinedEvents.first['count']?.toString() ?? '0')
//             : '0';

//     final hourscontributed = volunteer['hours_contributed']?.toString() ?? '0';

//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 name,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 18,
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: Colors.green,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Text(
//                   'active',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 5),
//           Text(email),
//           const SizedBox(height: 5),
//           Text(skills),
//           const SizedBox(height: 5),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('$eventscontributed events'),
//               Text('$hourscontributed h contributed'),
//             ],
//           ),
//           const SizedBox(height: 10),

//           // Buttons row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               OutlinedButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder:
//                           (context) => VolunteerDetails(volunteer: volunteer),
//                     ),
//                   );
//                 },
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: Colors.black,

//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   minimumSize: Size(290, 40),
//                 ),

//                 child: Text('View Details'),
//               ),
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadiusGeometry.circular(8),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: const Icon(Icons.more_vert_outlined),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
class VolunteerCard extends StatelessWidget {
  final Map<String, dynamic> volunteer;

  const VolunteerCard({super.key, required this.volunteer});

  @override
  Widget build(BuildContext context) {
    final name = volunteer['fullname'] ?? 'Unknown';
    final email = volunteer['email'] ?? 'No email';
    final skills = volunteer['skills'] ?? 'No skills';
    final phone = volunteer['phone_number'] ?? 'No phone number';
    final otherskill = volunteer['otherskill'];

    final profilePath = volunteer['profile_image'];
    final profileUrl = volunteer['profile_image'];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage:
                profileUrl != null ? NetworkImage(profileUrl) : null,
            child:
                profileUrl == null ? const Icon(Icons.person, size: 30) : null,
          ),
          SizedBox(width: 40),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'active',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(email),
                const SizedBox(height: 5),
                Text(phone),
                const SizedBox(height: 5),
                // Buttons row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                    VolunteerDetails(volunteer: volunteer),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minimumSize: const Size(290, 40),
                      ),
                      child: const Text('View Details'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      child: const Icon(Icons.more_vert_outlined),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
