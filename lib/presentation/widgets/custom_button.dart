import 'package:flutter/material.dart';

/// A reusable custom button with configurable label, icon, loading state and styles.
/// Can be used throughout the app for consistent button UI.
class CustomButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isLoading;
  final VoidCallback? onPressed;
  final ButtonStyle? style;

  const CustomButton({
    super.key,
    required this.label,
    this.icon,
    this.isLoading = false,
    this.onPressed,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ElevatedButton.icon(
      icon: isLoading
          ? SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(
          color: theme.colorScheme.onPrimary,
          strokeWidth: 2,
        ),
      )
          : icon != null
          ? Icon(icon)
          : const SizedBox.shrink(),
      label: Padding(
        padding: icon != null
            ? const EdgeInsets.only(left: 8)
            : EdgeInsets.zero,
        child: Text(label),
      ),
      style: style ??
          ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
      onPressed: isLoading ? null : onPressed,
    );
  }
}
