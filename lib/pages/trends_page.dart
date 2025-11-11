import 'package:flutter/material.dart';
import '../models/trend_report.dart';

class TrendsPage extends StatelessWidget {
  final TrendReport report;
  const TrendsPage({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Trends list will appear here if included in markdown. (Extend model to parse videos.)'),
      ),
    );
  }
}
