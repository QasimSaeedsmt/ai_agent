// home_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../services/user_permissions.dart';


class HomeScreen extends StatefulWidget {
  final String userEmail;
  const HomeScreen({super.key, required this.userEmail});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<UserPermissions> _permissionsFuture;

  @override
  void initState() {
    super.initState();
    _permissionsFuture = fetchUserPermissions(widget.userEmail);
  }

  void _navigate(String route) {
    context.push(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Client Dashboard')),
      body: FutureBuilder<UserPermissions>(
        future: _permissionsFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final allowed = snapshot.data!.allowedServices;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                if (allowed.contains('voice'))
                  _HomeTile(
                    icon: Icons.mic,
                    label: 'Voice',
                    color: Colors.indigo,
                    onTap: () => _navigate('/voice_menu'),
                  ),
                if (allowed.contains('leads'))
                  _HomeTile(
                    icon: Icons.person_add_alt,
                    label: 'Leads',
                    color: Colors.orange,
                    onTap: () => _navigate('/lead_menu'),
                  ),
                if (allowed.contains('calls'))
                  _HomeTile(
                    icon: Icons.call,
                    label: 'Calls',
                    color: Colors.green,
                    onTap: () => _navigate('/call'),
                  ),
                if (allowed.contains('messages'))
                  _HomeTile(
                    icon: Icons.message,
                    label: 'Messages',
                    color: Colors.blue,
                    onTap: () => _navigate('/messaging'),
                  ),
                if (allowed.isEmpty)
                  const Center(child: Text('No services assigned yet')),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HomeTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _HomeTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 12),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
