import 'package:flutter/material.dart';
import 'package:scrs/models/models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';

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
          'IT support': Colors.blue,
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
