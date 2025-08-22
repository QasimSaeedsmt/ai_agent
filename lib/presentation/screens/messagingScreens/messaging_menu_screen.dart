import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MessagingMenuScreen extends StatelessWidget {
  const MessagingMenuScreen({super.key});

  void _navigate(BuildContext context, String route, {Object? extra}) {
    context.push(route, extra: extra);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messaging Menu'),
        automaticallyImplyLeading: true, // ← ensures back button
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MenuTile(
            icon: Icons.chat_bubble_outline,
            title: 'Conversations',
            subtitle: 'View and manage conversations',
            color: Colors.blue,
            onTap: () => _navigate(context, '/messaging'),
          ),
          const SizedBox(height: 12),
          _MenuTile(
            icon: Icons.article_outlined,
            title: 'Message Templates',
            subtitle: 'Predefined messages to reuse',
            color: Colors.green,
            onTap: () => _navigate(context, '/message_templates'),
          ),
          const SizedBox(height: 12),
          _MenuTile(
            icon: Icons.contacts_outlined,
            title: 'Contacts',
            subtitle: 'Your contact list',
            color: Colors.deepPurple,
            onTap: () => _navigate(context, '/contacts'),
          ),
          const SizedBox(height: 12),
          _MenuTile(
            icon: Icons.message,
            title: 'Message Detail (Demo)',
            subtitle: 'Open a message thread (mock)',
            color: Colors.orange,
            onTap: () => _navigate(
              context,
              '/message_detail',
              extra: '1', // Passing contactId
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: color.withOpacity(0.08),
      borderRadius: BorderRadius.circular(12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        leading: Icon(icon, size: 30, color: color),
        title: Text(title, style: theme.textTheme.titleMedium?.copyWith(color: color)),
        subtitle: Text(subtitle),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
