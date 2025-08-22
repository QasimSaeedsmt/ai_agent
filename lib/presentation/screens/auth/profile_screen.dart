import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = false;
  String? _errorMessage;

  // Mock user data
  Map<String, dynamic> _user = {
    'name': 'Jane Doe',
    'email': 'jane.doe@example.com',
    'role': 'Premium Client',
    'avatarUrl': null,
  };

  /*
  // === Real AWS Cognito Get User Profile (Commented for implementation) ===
  Future<void> _loadUserData() async {
    final user = await cognitoUser.getUserAttributes();
    setState(() {
      _user = {
        'name': user['name'],
        'email': user['email'],
        'role': user['custom:role'],
        'avatarUrl': user['picture'],
      };
    });
  }
  */

  Future<void> _logout() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1)); // simulate logout

    /*
    // === Real AWS Cognito Sign Out (Commented) ===
    await cognitoUser.signOut();
    */

    if (mounted) {
      context.go('/login');
    }
  }

  Widget _buildUserInfo(String label, String value) {
    return ListTile(
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            onPressed: _isLoading ? null : _logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            if (_user['avatarUrl'] != null)
              CircleAvatar(
                radius: 48,
                backgroundImage: NetworkImage(_user['avatarUrl']),
              )
            else
              const CircleAvatar(
                radius: 48,
                child: Icon(Icons.person, size: 48),
              ),
            const SizedBox(height: 16),
            Text(
              _user['name'],
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              _user['role'],
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  _buildUserInfo('Name', _user['name']),
                  const Divider(height: 1),
                  _buildUserInfo('Email', _user['email']),
                  const Divider(height: 1),
                  _buildUserInfo('Role', _user['role']),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _logout,
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
