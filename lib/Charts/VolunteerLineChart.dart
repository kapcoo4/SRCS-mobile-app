import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
              color: Colors.red,
              dotData: FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }
}
