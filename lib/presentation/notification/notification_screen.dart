import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Mock notification data
  final List<_NotificationItem> mockNotifications = const [
    _NotificationItem(
      title: 'New Lead Assigned',
      body: 'You have a new lead from John Doe.',
      timestamp: '2h ago',
    ),
    _NotificationItem(
      title: 'Call Reminder',
      body: 'Scheduled call with client at 3:00 PM.',
      timestamp: '5h ago',
    ),
    _NotificationItem(
      title: 'Message Received',
      body: 'You have a new message from Alice.',
      timestamp: '1d ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: mockNotifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final notification = mockNotifications[index];
          return ListTile(
            leading: const Icon(Icons.notifications_active_outlined),
            title: Text(notification.title),
            subtitle: Text(notification.body),
            trailing: Text(
              notification.timestamp,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            onTap: () {
              // You can handle tap event here e.g. navigate to detail screen
            },
          );
        },
      ),
    );
  }
}

class _NotificationItem {
  final String title;
  final String body;
  final String timestamp;

  const _NotificationItem({
    required this.title,
    required this.body,
    required this.timestamp,
  });
}

/*
Real-world integration example (commented):

import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List<NotificationItem>> fetchNotifications() async {
  final response = await http.get(Uri.parse('https://api.example.com/notifications'));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body) as List;
    return data.map((json) => NotificationItem.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load notifications');
  }
}
*/
