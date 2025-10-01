// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class Eventprogress extends StatelessWidget {
//   Eventprogress({super.key});

//   // Example events data
//   final List<Map<String, dynamic>> events = [
//     {"title": "Emergency Training", "done": 20, "total": 20},
//     {"title": "Blood Donation", "done": 15, "total": 20},
//     {"title": "Health Workshop", "done": 12, "total": 15},
//     {"title": "Disaster Relief", "done": 25, "total": 30},
//     {"title": "Community Outreach", "done": 18, "total": 25},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Event Participation",
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 18,
//               ),
//             ),
//             const SizedBox(height: 16),

//             // Loop through events
//             Column(
//               children:
//                   events.map((event) {
//                     final int done = event["done"] as int;
//                     final int total = event["total"] as int;
//                     final double progress = done / total;

//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Title and numbers
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 event["title"].toString(),
//                                 style: GoogleFonts.poppins(fontSize: 14),
//                               ),
//                               Text(
//                                 "$done/$total",
//                                 style: GoogleFonts.poppins(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 6),
//                           // Progress bar
//                           LinearProgressIndicator(
//                             value: progress,
//                             color: Colors.red,
//                             backgroundColor: Colors.grey.shade300,
//                             minHeight: 8,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                         ],
//                       ),
//                     );
//                   }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EventProgress extends StatefulWidget {
  const EventProgress({super.key});

  @override
  State<EventProgress> createState() => _EventProgressState();
}

class _EventProgressState extends State<EventProgress> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> events = [];

  @override
  void initState() {
    super.initState();
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    try {
      // 1. Get all events
      final response = await supabase.from('Events').select();

      // 2. For each event, count how many joined from JoinedEvents
      List<Map<String, dynamic>> eventList = [];

      for (var event in response) {
        final eventId = event['id'];
        final totalNeeded =
            int.tryParse(event['Volunteers_needed'].toString()) ?? 0;

        // count joined volunteers
        final joinedResponse = await supabase
            .from('JoinedEvents')
            .select('id')
            .eq('event_id', eventId);

        final joinedCount = joinedResponse.length;

        eventList.add({
          "title": event['Title'],
          "done": joinedCount,
          "total": totalNeeded,
        });
      }

      setState(() {
        events = eventList;
      });
    } catch (e) {
      print("Error fetching events: $e");
    }
  }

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

            events.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  children:
                      events.map((event) {
                        final int done = event["done"];
                        final int total = event["total"];
                        final double progress = total > 0 ? done / total : 0.0;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title and numbers
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
