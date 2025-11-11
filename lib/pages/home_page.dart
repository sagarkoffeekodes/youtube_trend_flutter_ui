import 'package:flutter/material.dart';
import '../models/trend_report.dart';
import '../widgets/markdown_viewer.dart';
import '../widgets/idea_card.dart';

class HomePage extends StatelessWidget {
  final TrendReport report;
  const HomePage({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Dashboard', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _statCard(context, 'Date', report.date),
              _statCard(context, 'Region', report.region),
              _statCard(context, 'Videos Fetched', '${report.videoCount}'),
            ],
          ),
          const SizedBox(height: 24),
          Text("Today's Trend Summary", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          MarkdownBlock(text: report.summary),
          const SizedBox(height: 24),
          Text('Top Ideas', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Wrap(
            children: report.ideas.take(5).map((e) => SizedBox(width: 420, child: IdeaCard(idea: e))).toList(),
          )
        ],
      ),
    );
  }

  Widget _statCard(BuildContext context, String title, String value) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 260,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
