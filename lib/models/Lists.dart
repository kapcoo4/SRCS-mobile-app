import 'package:flutter/material.dart';
import 'package:scrs/Screens/Admin/VolunteerDetailspage.dart';
import 'package:scrs/Screens/Volunteers/Eventdetailspage.dart';
import 'package:scrs/Screens/Admin/ViewEventDetails.dart';
import 'package:scrs/models/models.dart';
import 'package:scrs/models/Cards.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EventList extends StatefulWidget {
  final String volunteerId;
  const EventList({super.key, required this.volunteerId});

  @override
  State<EventList> createState() => _EventListState();
}

class _EventListState extends State<EventList> {
  final SupabaseClient _supabase = Supabase.instance.client;
  List<Map<String, dynamic>> events = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    final response = await _supabase.from('Events').select();
    setState(() {
      events = List<Map<String, dynamic>>.from(response);
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children:
          events.map((event) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: EventCard(
                title: event['Title'] ?? '',
                location: event['Location'] ?? '',
                date: event['Date'] ?? '',
                time: event['Time'] ?? '',
                volunteercount: (event['Volunteers_needed'] ?? '0').toString(),
                buttontext: "Join Events",
                route: Eventdetails(
                  event: event,
                  volunteerId: widget.volunteerId,
                ),
              ),
            );
          }).toList(),
    );
  }
}

class AdminEventList extends StatefulWidget {
  const AdminEventList({super.key});

  @override
  _AdminEventListState createState() => _AdminEventListState();
}

class _AdminEventListState extends State<AdminEventList> {
  final SupabaseClient _supabase = Supabase.instance.client;
  List<Map<String, dynamic>> events = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    final response = await _supabase.from('Events').select();
    setState(() {
      events = List<Map<String, dynamic>>.from(response);
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children:
          events.map((event) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: EventCard(
                title: event['Title'] ?? '',
                location: event['Location'] ?? '',
                date: event['Date'] ?? '',
                time: event['Time'] ?? '',
                volunteercount: (event['Volunteers_needed'] ?? '0').toString(),
                buttontext: "View Details",
                route: ViewEventDetails(event: event), // ✅ pass event here
              ),
            );
          }).toList(),
    );
  }
}

// class VolunteerList extends StatefulWidget {
//   const VolunteerList({super.key});
//   @override
//   State<VolunteerList> createState() => _VolunteerListState();
// }

// class _VolunteerListState extends State<VolunteerList> {
//   final SupabaseClient _supabase = Supabase.instance.client;
//   Future<List<Map<String, dynamic>>> fetchVolunteers() async {
//     final response = await _supabase.from('Volunteers').select();
//     return List<Map<String, dynamic>>.from(response);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<Map<String, dynamic>>>(
//       future: fetchVolunteers(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (snapshot.hasError) {
//           return Center(child: Text("Error: ${snapshot.error}"));
//         }
//         if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return const Center(child: Text("No volunteers found"));
//         }
//         final volunteers = snapshot.data!;
//         return Column(
//           children:
//               volunteers.map((v) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 12),
//                   child: VolunteerCard(volunteer: v),
//                 );
//               }).toList(),
//         );
//       },
//     );
//   }
// }

class VolunteerList extends StatefulWidget {
  const VolunteerList({super.key});
  @override
  State<VolunteerList> createState() => _VolunteerListState();
}

class _VolunteerListState extends State<VolunteerList> {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchVolunteers() async {
    final response = await _supabase.from('Volunteers').select();
    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: fetchVolunteers(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No volunteers found"));
        }
        final volunteers = snapshot.data!;
        return Column(
          children:
              volunteers.map((v) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: VolunteerCard(volunteer: v),
                );
              }).toList(),
        );
      },
    );
  }
}
