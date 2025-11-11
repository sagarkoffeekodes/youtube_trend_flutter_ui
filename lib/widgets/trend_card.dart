import 'package:flutter/material.dart';

class TrendCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? trailing;

  const TrendCard({super.key, required this.title, required this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            if (trailing != null) ...[
              const SizedBox(height: 8),
              Text(trailing!, style: Theme.of(context).textTheme.labelMedium),
            ]
          ],
        ),
      ),
    );
  }
}
