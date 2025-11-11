import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IdeaCard extends StatelessWidget {
  final String idea;
  const IdeaCard({super.key, required this.idea});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        title: Text(idea),
        trailing: IconButton(
          icon: const Icon(Icons.copy),
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: idea));
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied')));
            }
          },
        ),
      ),
    );
  }
}
