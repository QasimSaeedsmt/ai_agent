import 'package:flutter/material.dart';

class ClientHomeScreen extends StatelessWidget {
  final String email;
  const ClientHomeScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    // Mock assigned services for demo
    final assignedServices = ['AI Assistant', 'Analytics Report'];

    return Scaffold(
      appBar: AppBar(title: Text("Welcome $email")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: assignedServices.length,
        itemBuilder: (context, i) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: Text(assignedServices[i]),
            ),
          );
        },
      ),
    );
  }
}
