// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:scrs/models/models.dart';
// import 'package:scrs/models/Cards.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class VolunteerDetails extends StatefulWidget {
//   final Map<String, dynamic> volunteer;

//   const VolunteerDetails({super.key, required this.volunteer});

//   @override
//   State<VolunteerDetails> createState() => _VolunteerDetailsState();
// }

// class _VolunteerDetailsState extends State<VolunteerDetails> {
//   final supabase = Supabase.instance.client;

//   int totalEvents = 0;

//   @override
//   void initState() {
//     super.initState();
//     _fetchTotalEvents();
//   }

//   Future<void> _fetchTotalEvents() async {
//     try {
//       final response = await supabase
//           .from('JoinedEvents')
//           .select('event_id')
//           .eq('volunteer_id', widget.volunteer['id']);

//       setState(() {
//         totalEvents = response.length; // count of joined events
//       });
//     } catch (e) {
//       debugPrint('Error fetching total events: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final v = widget.volunteer;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Volunteer Details'),
//         backgroundColor: Colors.white,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               // Top volunteer info card
//               FullVolunteerCard(
//                 name: v['fullname'] ?? 'Unknown',
//                 email: v['email'] ?? 'No email',
//                 phone: v['phone_number'] ?? 'No phone',
//                 location: '', // not in schema
//                 profileimage: '',
//               ),

//               const SizedBox(height: 20),

//               // Skills card
//               Container(
//                 padding: const EdgeInsets.all(30),
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Area Of Experites',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 20,
//                       ),
//                     ),
//                     if (v['skills'] != null &&
//                         v['skills'].toString().isNotEmpty &&
//                         v['skills'] != "Other") ...[
//                       Text(
//                         v['skills'],
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ],
//                     if (v['skills'] == "Other" &&
//                         v['otherskill'] != null &&
//                         v['otherskill'].toString().isNotEmpty) ...[
//                       Text(
//                         v['otherskill'],
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ],
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // Stats row
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   StatCard(
//                     title: 'Volunteer Id',
//                     stat: v['id']?.toString() ?? 'N/A',
//                     icon: Icons.numbers_rounded,
//                     iconcolor: Colors.red,
//                     iconcontainercolor: const Color.fromARGB(
//                       255,
//                       255,
//                       233,
//                       233,
//                     ),
//                   ),
//                   StatCard(
//                     title: 'Total Events',
//                     stat: totalEvents.toString(),
//                     icon: Icons.event_outlined,
//                     iconcolor: Colors.green,
//                     iconcontainercolor: const Color.fromARGB(
//                       255,
//                       207,
//                       238,
//                       211,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/models/models.dart';
import 'package:scrs/models/Cards.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class VolunteerDetails extends StatefulWidget {
  final Map<String, dynamic> volunteer;

  const VolunteerDetails({super.key, required this.volunteer});

  @override
  State<VolunteerDetails> createState() => _VolunteerDetailsState();
}

class _VolunteerDetailsState extends State<VolunteerDetails> {
  final supabase = Supabase.instance.client;

  int totalEvents = 0;

  @override
  void initState() {
    super.initState();
    _fetchTotalEvents();
  }

  Future<void> _fetchTotalEvents() async {
    try {
      final response = await supabase
          .from('JoinedEvents')
          .select('event_id')
          .eq('volunteer_id', widget.volunteer['id']);

      setState(() {
        totalEvents = response.length; // count of joined events
      });
    } catch (e) {
      debugPrint('Error fetching total events: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.volunteer;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Volunteer Details'),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Top volunteer info card
                FullVolunteerCard(
                  name: v['fullname'] ?? 'Unknown',
                  email: v['email'] ?? 'No email',
                  phone: v['phone_number'] ?? 'No phone',
                  location: '', // not in schema
                  profileimage:
                      v['profile_image'] ?? '', // <-- Supabase file path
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StatCard(
                      title: 'Volunteer Id',
                      stat: v['id']?.toString() ?? 'N/A',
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
                      stat: totalEvents.toString(),
                      icon: Icons.event_outlined,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
