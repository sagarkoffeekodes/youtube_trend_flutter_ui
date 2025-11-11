import 'package:flutter/material.dart';
import '../models/trend_report.dart';
import '../widgets/idea_card.dart';

class IdeasPage extends StatelessWidget {
  final TrendReport report;
  const IdeasPage({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: report.ideas.length,
      itemBuilder: (context, i) => IdeaCard(idea: report.ideas[i]),
    );
  }
}
