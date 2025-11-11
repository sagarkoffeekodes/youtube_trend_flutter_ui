import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final String region;
  final void Function(String) onRegionChange;
  final DateTime date;
  final void Function(DateTime) onDateChange;

  const SettingsPage({
    super.key,
    required this.region,
    required this.onRegionChange,
    required this.date,
    required this.onDateChange,
  });

  @override
  Widget build(BuildContext context) {
    final regions = const ['IN', 'US', 'GB', 'CA', 'AU'];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Settings', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('Region: '),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: region,
                items: regions.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                onChanged: (v) => v != null ? onRegionChange(v) : null,
              ),
              const SizedBox(width: 24),
              ElevatedButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: date,
                    firstDate: DateTime(2024, 1, 1),
                    lastDate: DateTime.now().add(const Duration(days: 7)),
                  );
                  if (picked != null) onDateChange(picked);
                },
                icon: const Icon(Icons.date_range),
                label: const Text('Select Date'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Note: The UI fetches markdown from your GitHub repo raw URLs.'),
        ],
      ),
    );
  }
}
