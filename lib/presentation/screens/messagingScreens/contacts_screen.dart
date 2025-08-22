import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/contact_list_item_widget.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  // Mock contacts list for UI demonstration
  final List<Map<String, String?>> _mockContacts = const [
    {
      'name': 'Alice Johnson',
      'email': 'alice.johnson@example.com',
      'phone': '+1234567890',
    },
    {
      'name': 'Bob Smith',
      'email': 'bob.smith@example.com',
      'phone': '+1987654321',
    },
    {
      'name': 'Charlie Davis',
      'email': 'charlie.davis@example.com',
      'phone': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: _mockContacts.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final contact = _mockContacts[index];
          return ContactsListItemWidget(
            name: contact['name'] ?? '',
            email: contact['email'] ?? '',
            phone: contact['phone'],
            onTap: () {
              // Real data integration example (commented):
              //
              // final Contact contactObj = contacts[index];
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (_) => MessageDetailScreen(contact: contactObj),
              //   ),
              // );
              //
              // or using GoRouter with extra data:
              // context.go('/messages/detail', extra: contactObj);
            },
          );
        },
      ),
    );
  }
}
