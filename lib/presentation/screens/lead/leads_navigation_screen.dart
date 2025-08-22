import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LeadsMenuScreen extends StatelessWidget {
  const LeadsMenuScreen({super.key});

  void _navigate(BuildContext context, String route) {
    context.push(route); // Use push to allow back navigation
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Management'),
        leading: BackButton(
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          _MenuItem(
            icon: Icons.add_circle_outline,
            label: 'Capture Lead',
            onTap: () => _navigate(context, '/lead_capture'),
          ),
          _MenuItem(
            icon: Icons.list_alt,
            label: 'Lead List',
            onTap: () => _navigate(context, '/lead_list'),
          ),
          _MenuItem(
            icon: Icons.info_outline,
            label: 'Lead Details (example)',
            onTap: () => _navigate(context, '/lead_detail'),
          ),
          _MenuItem(
            icon: Icons.edit_outlined,
            label: 'Edit Lead (example)',
            onTap: () => _navigate(context, '/lead_edit'),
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
