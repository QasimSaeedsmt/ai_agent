import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CallMenuScreen extends StatelessWidget {
  const CallMenuScreen({super.key});

  void _navigate(BuildContext context, String route) {
    context.push(route); // Allows going back
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Call Features'),
        leading: BackButton(
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          _MenuItem(
            icon: Icons.call,
            label: 'Make a Call',
            onTap: () => _navigate(context, '/call_screen'),
          ),
          _MenuItem(
            icon: Icons.history,
            label: 'Call History',
            onTap: () => _navigate(context, '/call_history'),
          ),
          _MenuItem(
            icon: Icons.settings,
            label: 'Call Settings',
            onTap: () => _navigate(context, '/call_settings'),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(label, style: theme.textTheme.titleMedium),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
