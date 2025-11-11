import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SimpleBarChart extends StatelessWidget {
  final List<BarChartGroupData> groups;
  const SimpleBarChart({super.key, required this.groups});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: BarChart(
        BarChartData(
          barGroups: groups,
          titlesData: FlTitlesData(show: true),
        ),
      ),
    );
  }
}
