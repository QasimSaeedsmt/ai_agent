// lib/presentation/widgets/lead_list_item_widget.dart

import 'package:flutter/material.dart';

import '../../domain/entities/lead_entities.dart';


class LeadListItemWidget extends StatelessWidget {
  final LeadEntity lead;
  final VoidCallback onTap;

  const LeadListItemWidget({
    super.key,
    required this.lead,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
        child: Text(
          lead.name.isNotEmpty ? lead.name[0].toUpperCase() : '?',
          style: TextStyle(color: theme.colorScheme.primary),
        ),
      ),
      title: Text(lead.name, style: theme.textTheme.titleMedium),
      subtitle: Text(lead.email),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
