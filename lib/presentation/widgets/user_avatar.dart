import 'package:flutter/material.dart';

/// A reusable user avatar widget that displays a user's profile image or initials.
/// Falls back to a default icon if no image or name provided.
class UserAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? userName;
  final double radius;

  const UserAvatar({
    super.key,
    this.imageUrl,
    this.userName,
    this.radius = 24,
  });

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(imageUrl!),
        backgroundColor: Colors.grey.shade200,
      );
    } else if (userName != null && userName!.isNotEmpty) {
      final initials = _getInitials(userName!);
      return CircleAvatar(
        radius: radius,
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Text(
          initials,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
            fontSize: radius * 0.7,
          ),
        ),
      );
    } else {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey.shade300,
        child: Icon(
          Icons.person,
          size: radius,
          color: Colors.grey.shade600,
        ),
      );
    }
  }
}
