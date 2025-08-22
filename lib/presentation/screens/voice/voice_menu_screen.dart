import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class VoiceMenuScreen extends StatelessWidget {
  const VoiceMenuScreen({super.key});

  void _navigate(BuildContext context, String route) {
    context.push(route); // Allows going back to this screen
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Features'),
        leading: BackButton(
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          _MenuItem(
            icon: Icons.mic_none,
            label: 'Voice Command',
            onTap: () => _navigate(context, '/voice_command'),
          ),
          _MenuItem(
            icon: Icons.graphic_eq,
            label: 'Voice Clone',
            onTap: () => _navigate(context, '/voice_clone'),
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
