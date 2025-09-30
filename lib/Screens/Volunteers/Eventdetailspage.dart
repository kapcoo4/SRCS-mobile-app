import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Eventdetails extends StatelessWidget {
  final Map<String, dynamic> event;
  final String volunteerId;

  const Eventdetails({
    super.key,
    required this.event,
    required this.volunteerId,
  });

  Future<void> joinEvent(BuildContext context) async {
    final supabase = Supabase.instance.client;

    try {
      await supabase.from('JoinedEvents').insert({
        'event_id': event['id'],
        'volunteer_id': volunteerId,
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("You joined this event!")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Event Details',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        backgroundColor: Colors.white,
        shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              height: 330,
              width: 380,
              padding: const EdgeInsets.symmetric(horizontal: 25),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 25),
                  Text(
                    event['Title'] ?? 'No Title',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Row(
                    children: [
                      const Icon(
                        Icons.date_range_outlined,
                        color: Colors.black54,
                        size: 25,
                      ),
                      const SizedBox(width: 15),
                      Text(
                        event['Date'] ?? '',
                        style: GoogleFonts.poppins(fontSize: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time_rounded,
                        color: Colors.black54,
                        size: 25,
                      ),
                      const SizedBox(width: 15),
                      Text(
                        event['Time'] ?? '',
                        style: GoogleFonts.poppins(fontSize: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Colors.black54,
                        size: 25,
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          event['Location'] ?? '',
                          style: GoogleFonts.poppins(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  FilledButton(
                    onPressed: () => joinEvent(context),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.all(10),
                      backgroundColor: const Color.fromARGB(255, 219, 42, 42),
                      minimumSize: const Size(350, 40),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Join Event',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              height: 330,
              width: 380,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    event['Description'] ?? 'No description available.',
                    style: GoogleFonts.poppins(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
