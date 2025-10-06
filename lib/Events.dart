import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Screens/Volunteers/Eventdetailspage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EventList extends StatefulWidget {
  final String? volunteerId;
  final bool isAdmin;

  const EventList({super.key, this.volunteerId, this.isAdmin = false});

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
    try {
      final response = await _supabase.from('Events').select();
      setState(() {
        events = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching events: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (events.isEmpty) {
      return Center(
        child: Text(
          "No events available",
          style: GoogleFonts.poppins(fontSize: 18),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children:
            events.map((event) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: EventCard(
                  title: event['Title'] ?? '',
                  location: event['Location'] ?? '',
                  date: event['Date'] ?? '',
                  time: event['Time'] ?? '',
                  volunteercount:
                      (event['Volunteers_needed'] ?? '0').toString(),
                  imageUrl: event['Event_image'] ?? '',
                  event: event,
                  volunteerId: widget.volunteerId ?? '', // ✅ pass here
                  isAdmin: widget.isAdmin, // ✅ true for admi
                ),
              );
            }).toList(),
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final String title;
  final String location;
  final String date;
  final String time;
  final String volunteercount;
  final String? imageUrl;
  final Map<String, dynamic> event;
  final String volunteerId;
  final bool isAdmin;

  const EventCard({
    super.key,
    required this.title,
    required this.location,
    required this.date,
    required this.time,
    required this.volunteercount,
    required this.event,
    required this.volunteerId,
    this.imageUrl,
    this.isAdmin = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Image (optional)
          if (imageUrl != null && imageUrl!.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl!,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) => Container(
                      height: 120,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported),
                    ),
              ),
            ),

          const SizedBox(height: 10),

          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.access_time_outlined, color: Colors.grey),
              const SizedBox(width: 5),
              Text(date, style: GoogleFonts.poppins(fontSize: 15)),
              Text(' at $time', style: GoogleFonts.poppins(fontSize: 15)),
            ],
          ),
          const SizedBox(height: 6),

          Row(
            children: [
              const Icon(Icons.location_on_outlined, color: Colors.grey),
              const SizedBox(width: 5),
              Flexible(
                child: Text(location, style: GoogleFonts.poppins(fontSize: 15)),
              ),
            ],
          ),
          const SizedBox(height: 5),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Icon(Icons.people_outline_outlined, color: Colors.grey),
              const SizedBox(width: 5),
              Text(
                '$volunteercount Volunteers ',
                style: GoogleFonts.poppins(fontSize: 15),
              ),
              const Spacer(),

              // ✅ Button - always opens Eventdetails
              FilledButton(
                onPressed: () {
                  final supabase = Supabase.instance.client;
                  final user = supabase.auth.currentUser;

                  final bool userIsAdmin =
                      isAdmin || (user?.email == 'admin@gmail.com');

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => Eventdetails(
                            event: event,
                            volunteerId: volunteerId,
                            isAdmin: userIsAdmin,
                          ),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  backgroundColor: const Color.fromARGB(255, 219, 42, 42),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'View Details',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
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
