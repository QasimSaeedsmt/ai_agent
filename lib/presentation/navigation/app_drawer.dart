import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Mock services (for now)
// import 'package:your_app/services/aws_service.dart';
// import 'package:your_app/services/notification_service.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _navigate(BuildContext context, String route) {
    Navigator.of(context).pop(); // Close drawer
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const _DrawerHeader(),
            const Divider(),
            _DrawerTile(
              icon: Icons.home_outlined,
              label: 'Home',
              onTap: () => _navigate(context, '/home'),
            ),
            _DrawerTile(
              icon: Icons.dashboard_outlined,
              label: 'Dashboard',
              onTap: () => _navigate(context, '/dashboard'),
            ),
            _DrawerTile(
              icon: Icons.leaderboard_outlined,
              label: 'Leads',
              onTap: () => _navigate(context, '/lead_list'),
            ),
            _DrawerTile(
              icon: Icons.message_outlined,
              label: 'Messages',
              onTap: () => _navigate(context, '/messaging'),
            ),
            _DrawerTile(
              icon: Icons.call_outlined,
              label: 'Calls',
              onTap: () => _navigate(context, '/call_history'),
            ),
            _DrawerTile(
              icon: Icons.mic_none,
              label: 'Voice Command',
              onTap: () => _navigate(context, '/voice_command'),
            ),
            _DrawerTile(
              icon: Icons.copy_all_outlined,
              label: 'Voice Clone',
              onTap: () => _navigate(context, '/voice_clone'),
            ),
            _DrawerTile(
              icon: Icons.account_circle_outlined,
              label: 'Profile',
              onTap: () => _navigate(context, '/profile'),
            ),
            const Spacer(),
            const Divider(),
            _DrawerTile(
              icon: Icons.logout,
              label: 'Logout',
              onTap: () async {
                // 🔁 MOCK LOGIC
                context.go('/login');

                // ✅ REAL LOGIC (Uncomment when ready)
                // try {
                //   await AWSService.signOut();              // AWS Cognito logout
                //   await SessionService.clear();            // Clear session data
                //   await NotificationService.clearToken();  // Remove push token
                //   context.go('/login');
                // } catch (e) {
                //   debugPrint("Logout error: $e");
                // }
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(label, style: theme.textTheme.bodyLarge),
      onTap: onTap,
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  const _DrawerHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // 🔁 MOCK USER
    final userName = 'John Doe';
    final userEmail = 'user@example.com';

    // ✅ REAL DATA (Uncomment when SessionService is connected)
    // final user = SessionService.currentUser;
    // final userName = user.fullName;
    // final userEmail = user.email;

    return UserAccountsDrawerHeader(
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
      ),
      currentAccountPicture: const CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.person, size: 36, color: Colors.black87),
      ),
      accountName: Text(userName),
      accountEmail: Text(userEmail),
    );
  }
}
