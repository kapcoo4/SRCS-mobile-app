import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Screens/Admin/EditEventPage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ViewEventDetails extends StatefulWidget {
  final Map<String, dynamic> event;

  const ViewEventDetails({super.key, required this.event});

  @override
  State<ViewEventDetails> createState() => _ViewEventDetailsState();
}

class _ViewEventDetailsState extends State<ViewEventDetails> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> joinedVolunteers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchJoinedVolunteers();
  }

  Future<void> fetchJoinedVolunteers() async {
    try {
      // get joined volunteers for this event
      final response = await supabase
          .from('JoinedEvents')
          .select('volunteer_id, Volunteers(fullname, email)')
          .eq('event_id', widget.event['id']);

      setState(() {
        joinedVolunteers = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error fetching volunteers: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Event Details',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        backgroundColor: Colors.white,
        shape: Border(bottom: BorderSide(color: Colors.grey.shade400)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Event Info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    event['Title'] ?? 'No Title',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 20),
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
                        style: GoogleFonts.poppins(fontSize: 18),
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
                        style: GoogleFonts.poppins(fontSize: 18),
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
                      Text(
                        event['Location'] ?? '',
                        style: GoogleFonts.poppins(fontSize: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditEvent(event: event),
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 219, 42, 42),
                      minimumSize: const Size(double.infinity, 40),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("Edit Event"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Description
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Description",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    event['Description'] ?? 'No description available.',
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Volunteers Joined
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Volunteers Joined",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (joinedVolunteers.isEmpty)
                    Text(
                      "No volunteers have joined yet.",
                      style: GoogleFonts.poppins(fontSize: 16),
                    )
                  else
                    Column(
                      children:
                          joinedVolunteers.map((v) {
                            final volunteer = v['Volunteers'];
                            return ListTile(
                              leading: const Icon(
                                Icons.person,
                                color: Colors.red,
                              ),
                              title: Text(
                                volunteer?['fullname'] ?? "Unknown",
                                style: GoogleFonts.poppins(fontSize: 16),
                              ),
                              subtitle: Text(
                                volunteer?['email'] ?? "",
                                style: GoogleFonts.poppins(fontSize: 14),
                              ),
                            );
                          }).toList(),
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
