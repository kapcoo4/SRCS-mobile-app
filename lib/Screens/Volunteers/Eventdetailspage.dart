import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scrs/Screens/Admin/EditEventPage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Eventdetails extends StatefulWidget {
  final Map<String, dynamic> event;
  final String volunteerId;
  final bool isAdmin; // ✅ new flag

  const Eventdetails({
    super.key,
    required this.event,
    required this.volunteerId,
    this.isAdmin = false, // default to volunteer
  });

  @override
  State<Eventdetails> createState() => _EventdetailsState();
}

class _EventdetailsState extends State<Eventdetails> {
  final supabase = Supabase.instance.client;
  bool isJoined = false;
  bool loading = true;
  List<Map<String, dynamic>> joinedVolunteers = [];

  @override
  void initState() {
    super.initState();
    if (widget.isAdmin) {
      fetchJoinedVolunteers();
    } else {
      checkIfJoined();
    }
  }

  Future<void> checkIfJoined() async {
    try {
      final response =
          await supabase
              .from('JoinedEvents')
              .select()
              .eq('event_id', widget.event['id'])
              .eq('volunteer_id', widget.volunteerId)
              .maybeSingle();

      setState(() {
        isJoined = response != null;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  Future<void> fetchJoinedVolunteers() async {
    try {
      final response = await supabase
          .from('JoinedEvents')
          .select('volunteer_id, Volunteers(fullname, email)')
          .eq('event_id', widget.event['id']);

      setState(() {
        joinedVolunteers = List<Map<String, dynamic>>.from(response);
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error fetching volunteers: $e")));
    }
  }

  Future<void> joinEvent(BuildContext context) async {
    try {
      await supabase.from('JoinedEvents').insert({
        'event_id': widget.event['id'],
        'volunteer_id': widget.volunteerId,
      });

      setState(() => isJoined = true);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("You joined this event!")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  Future<void> leaveEvent(BuildContext context) async {
    try {
      await supabase
          .from('JoinedEvents')
          .delete()
          .eq('event_id', widget.event['id'])
          .eq('volunteer_id', widget.volunteerId);

      setState(() => isJoined = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("You left this event.")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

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
        child: Padding(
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
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Text(
                            event['Location'] ?? '',
                            style: GoogleFonts.poppins(fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    // ✅ Conditional Button
                    FilledButton(
                      onPressed:
                          widget.isAdmin
                              ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => EditEvent(event: event),
                                  ),
                                );
                              }
                              : () =>
                                  isJoined
                                      ? leaveEvent(context)
                                      : joinEvent(context),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.all(10),
                        backgroundColor:
                            widget.isAdmin
                                ? const Color.fromARGB(255, 219, 42, 42)
                                : (isJoined
                                    ? Colors.grey
                                    : const Color.fromARGB(255, 219, 42, 42)),
                        minimumSize: const Size(350, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        widget.isAdmin
                            ? "Edit Event"
                            : isJoined
                            ? "Leave Event"
                            : "Join Event",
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
                    const SizedBox(height: 20),
                    Text(
                      event['Description'] ?? 'No description available.',
                      style: GoogleFonts.poppins(fontSize: 18),
                    ),
                  ],
                ),
              ),
              if (widget.isAdmin) ...[
                const SizedBox(height: 30),
                Container(
                  width: 380,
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
                      if (joinedVolunteers.isEmpty)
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
            ],
          ),
        ),
      ),
    );
  }
}
