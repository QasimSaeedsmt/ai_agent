import 'package:flutter/material.dart';

class ContactsListItemWidget extends StatelessWidget {
  final String name;
  final String email;
  final String? phone;
  final VoidCallback onTap;

  const ContactsListItemWidget({
    super.key,
    required this.name,
    required this.email,
    this.phone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primary,
        child: Text(
          name.isNotEmpty ? name[0].toUpperCase() : '',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      title: Text(name, style: theme.textTheme.titleMedium),
      subtitle: Text(email),
      trailing: phone != null ? Text(phone!) : null,
      onTap: onTap,
    );
  }
}
