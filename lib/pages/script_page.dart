import 'package:flutter/material.dart';
import '../models/trend_report.dart';
import '../widgets/markdown_viewer.dart';

class ScriptPage extends StatelessWidget {
  final TrendReport report;
  const ScriptPage({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Best Idea: Script Outline', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          MarkdownBlock(text: report.scriptOutline),
        ],
      ),
    );
  }
}
