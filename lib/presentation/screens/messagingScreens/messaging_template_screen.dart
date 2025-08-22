import 'package:flutter/material.dart';

class MessageTemplatesScreen extends StatelessWidget {
  const MessageTemplatesScreen({super.key});

  // Mock templates for UI demo
  final List<Map<String, String>> _mockTemplates = const [
    {
      'title': 'Welcome Message',
      'content': 'Hello! Thank you for connecting with us.',
    },
    {
      'title': 'Follow-up',
      'content': 'Just checking in to see if you need any assistance.',
    },
    {
      'title': 'Thank You',
      'content': 'Thank you for your business! We appreciate you.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Message Templates')),
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: _mockTemplates.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final template = _mockTemplates[index];
          return ListTile(
            title: Text(
              template['title']!,
              style: theme.textTheme.titleMedium,
            ),
            subtitle: Text(template['content']!),
            onTap: () {
              // Real integration example (commented):
              //
              // final templateObj = templates[index];
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (_) => MessageComposeScreen(template: templateObj),
              //   ),
              // );
              //
              // Or using GoRouter:
              // context.go('/message/compose', extra: templateObj);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to template creation screen (if implemented)
          // context.go('/message/template_create');
        },
        child: const Icon(Icons.add),
        tooltip: 'Add New Template',
      ),
    );
  }
}
