import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardStats extends StatefulWidget {
  const DashboardStats({super.key});

  @override
  State<DashboardStats> createState() => _DashboardStatsState();
}

class _DashboardStatsState extends State<DashboardStats> {
  final supabase = Supabase.instance.client;

  int volunteers = 0;
  int events = 0;
  int joined = 0;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final v = await supabase.from('Volunteers').select();
    final e = await supabase.from('Events').select();
    final j = await supabase.from('JoinedEvents').select();

    setState(() {
      volunteers = v.length;
      events = e.length;
      joined = j.length;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Container(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Status',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20),
          _stat('Active Volunteers', volunteers, "volunteers"),
          _stat('Total Events', events, "events"),
          _stat('Volunteers Joined', joined, "volunteers"),
        ],
      ),
    );
  }

  Widget _stat(String title, int value, String subject) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16)),
          Spacer(),
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          SizedBox(width: 5),
          Text(subject, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
