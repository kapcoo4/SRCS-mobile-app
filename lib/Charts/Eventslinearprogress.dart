import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Eventprogress extends StatelessWidget {
  Eventprogress({super.key});

  // Example events data
  final List<Map<String, dynamic>> events = [
    {"title": "Emergency Training", "done": 20, "total": 20},
    {"title": "Blood Donation", "done": 15, "total": 20},
    {"title": "Health Workshop", "done": 12, "total": 15},
    {"title": "Disaster Relief", "done": 25, "total": 30},
    {"title": "Community Outreach", "done": 18, "total": 25},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Event Participation",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 16),

            // Loop through events
            Column(
              children:
                  events.map((event) {
                    final int done = event["done"] as int;
                    final int total = event["total"] as int;
                    final double progress = done / total;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title and numbers
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                event["title"].toString(),
                                style: GoogleFonts.poppins(fontSize: 14),
                              ),
                              Text(
                                "$done/$total",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          // Progress bar
                          LinearProgressIndicator(
                            value: progress,
                            color: Colors.red,
                            backgroundColor: Colors.grey.shade300,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class EventParticipationCard extends StatefulWidget {
//   const EventParticipationCard({super.key});

//   @override
//   State<EventParticipationCard> createState() => _EventParticipationCardState();
// }

// class _EventParticipationCardState extends State<EventParticipationCard> {
//   final supabase = Supabase.instance.client;
//   List<Map<String, dynamic>> events = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchEvents();
//   }

//   Future<void> fetchEvents() async {
//     try {
//       final response = await supabase
//           .from("Events")
//           .select("Title, Volunteers_joined, Volunteers_needed");

//       setState(() {
//         events = List<Map<String, dynamic>>.from(response);
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error fetching events: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child:
//             isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : events.isEmpty
//                 ? Text(
//                   "No events found",
//                   style: GoogleFonts.poppins(fontSize: 16),
//                 )
//                 : Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Event Participation",
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     // Build list of events with progress
//                     Column(
//                       children:
//                           events.map((event) {
//                             final String title =
//                                 event["Title"]?.toString() ?? "Unnamed Event";
//                             final int done =
//                                 int.tryParse(
//                                   event["Volunteers_joined"] ?? "0",
//                                 ) ??
//                                 0;
//                             final int total =
//                                 int.tryParse(
//                                   event["Volunteers_needed"] ?? "0",
//                                 ) ??
//                                 1; // avoid division by zero

//                             final double progress = done / total;

//                             return Padding(
//                               padding: const EdgeInsets.only(bottom: 16.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   // Title and numbers
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text(
//                                         title,
//                                         style: GoogleFonts.poppins(
//                                           fontSize: 14,
//                                         ),
//                                       ),
//                                       Text(
//                                         "$done/$total",
//                                         style: GoogleFonts.poppins(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 6),
//                                   // Progress bar
//                                   LinearProgressIndicator(
//                                     value: progress,
//                                     color: Colors.red,
//                                     backgroundColor: Colors.grey.shade300,
//                                     minHeight: 8,
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }).toList(),
//                     ),
//                   ],
//                 ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Eventprogress extends StatefulWidget {
//   const Eventprogress({super.key});

//   @override
//   State<Eventprogress> createState() => _EventprogressState();
// }

// class _EventprogressState extends State<Eventprogress> {
//   final supabase = Supabase.instance.client;

//   Future<List<Map<String, dynamic>>> getEvents() async {
//     final response = await supabase
//         .from("Events")
//         .select(
//           "id, Title, Description, Volunteers_needed, JoinedEvents (volunteer_id)",
//         );

//     return (response as List).map((event) {
//       final joinedCount = (event["JoinedEvents"] as List).length;
//       return {
//         "id": event["id"],
//         "title": event["Title"],
//         "description": event["Description"],
//         "needed": event["Volunteers_needed"],
//         "joined": joinedCount,
//       };
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<Map<String, dynamic>>>(
//       future: getEvents(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (snapshot.hasError) {
//           return Text("Error: ${snapshot.error}");
//         }
//         if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return const Text("No events available.");
//         }

//         final events = snapshot.data!;

//         return Column(
//           children:
//               events.map((event) {
//                 final progress =
//                     event["needed"] > 0
//                         ? event["joined"] / event["needed"]
//                         : 0.0;

//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 20),
//                   padding: const EdgeInsets.all(15),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade300),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         event["title"],
//                         style: GoogleFonts.poppins(
//                           fontSize: 20,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         event["description"] ?? "",
//                         style: GoogleFonts.poppins(fontSize: 16),
//                       ),
//                       const SizedBox(height: 12),

//                       // Progress bar
//                       LinearProgressIndicator(
//                         value: progress,
//                         backgroundColor: Colors.grey.shade300,
//                         color: Colors.red,
//                         minHeight: 10,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         "${event["joined"]} / ${event["needed"]} Volunteers",
//                         style: GoogleFonts.poppins(fontSize: 14),
//                       ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//         );
//       },
//     );
//   }
// }
