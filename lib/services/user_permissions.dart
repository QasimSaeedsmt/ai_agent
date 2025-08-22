// services/user_permissions.dart

class UserPermissions {
  final List<String> allowedServices;

  UserPermissions({required this.allowedServices});
}

// Mocked based on email (replace with backend call later)
Future<UserPermissions> fetchUserPermissions(String email) async {
  await Future.delayed(const Duration(milliseconds: 500));

  // Mocked rules
  if (email == 'client1@example.com') {
    return UserPermissions(allowedServices: ['voice', 'leads']);
  } else if (email == 'client2@example.com') {
    return UserPermissions(allowedServices: ['calls', 'messages']);
  } else {
    return UserPermissions(allowedServices: []); // No access
  }
}
