import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:flutter/material.dart';
import 'package:scrs/models/models.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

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
                                color: Appcolors().deepred,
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

class SkillsDistribution extends StatelessWidget {
  const SkillsDistribution({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: supabase.from('Volunteers').select('skills'),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        // count skills
        final counts = <String, int>{};
        for (var row in snapshot.data!) {
          final skill = row['skills'] ?? 'Other';
          counts[skill] = (counts[skill] ?? 0) + 1;
        }

        final colors = {
          'Medical': Colors.red,
          'Emergency Response': Colors.green,
          'Translation': Colors.orange,
          'IT support': Colors.indigo,
          'Other': Colors.purple,
        };

        return Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Skills Distribution',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 30),

              // Pie chart
              Center(
                child: SizedBox(
                  height: 300,
                  width: 300,
                  child: PieChart(
                    PieChartData(
                      sections:
                          counts.entries.map((e) {
                            return PieChartSectionData(
                              value: e.value.toDouble(),
                              color: colors[e.key] ?? Colors.grey,
                              radius: 70,
                            );
                          }).toList(),
                      centerSpaceRadius: 50,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Legend
              Column(
                children:
                    counts.entries.map((e) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: PieChartKey(
                          skill: e.key,
                          numberofvolunteers: e.value.toString(),
                          color: colors[e.key] ?? Colors.grey,
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class VolunteerGrowthChart extends StatefulWidget {
  const VolunteerGrowthChart({super.key});

  @override
  State<VolunteerGrowthChart> createState() => _VolunteerGrowthChartState();
}

class _VolunteerGrowthChartState extends State<VolunteerGrowthChart> {
  final supabase = Supabase.instance.client;

  // Chart data
  List<FlSpot> spots = [];

  // Month labels
  final List<String> months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];

  @override
  void initState() {
    super.initState();
    _loadVolunteerData();
  }

  Future<void> _loadVolunteerData() async {
    final response = await supabase.from('Volunteers').select('created_at');

    // Count volunteers by month
    final Map<int, int> monthlyCounts = {};
    for (var volunteer in response) {
      if (volunteer['created_at'] == null) continue;
      final date = DateTime.parse(volunteer['created_at']);
      monthlyCounts[date.month] = (monthlyCounts[date.month] ?? 0) + 1;
    }

    // Convert counts to FlSpot
    final data = List.generate(
      12,
      (i) => FlSpot(
        i.toDouble(), // x = 0 → Jan
        (monthlyCounts[i + 1] ?? 0).toDouble(), // y = count
      ),
    );

    setState(() {
      spots = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (spots.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(child: Text("No volunteer data")),
      );
    }

    return SizedBox(
      height: 300,
      child: LineChart(
        LineChartData(
          minY: 0,
          gridData: FlGridData(show: true),
          borderData: FlBorderData(show: true),
          titlesData: FlTitlesData(
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 40),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final i = value.toInt();
                  if (i < 0 || i > 11) return const SizedBox.shrink();
                  return Text(months[i]);
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 4,
              color: Appcolors().deepred,
              dotData: FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }
}
