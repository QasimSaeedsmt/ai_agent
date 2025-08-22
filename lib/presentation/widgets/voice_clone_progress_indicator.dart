import 'package:flutter/material.dart';

class VoiceCloneProgressIndicator extends StatelessWidget {
  final double progress; // value from 0.0 to 1.0
  final String label;
  final bool isComplete;
  final bool isError;

  const VoiceCloneProgressIndicator({
    super.key,
    required this.progress,
    required this.label,
    this.isComplete = false,
    this.isError = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final color = isError
        ? Colors.redAccent
        : isComplete
        ? Colors.green
        : theme.colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: isComplete || isError ? null : progress,
            backgroundColor: Colors.grey[300],
            color: color,
            minHeight: 12,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isError
                  ? 'Error occurred'
                  : isComplete
                  ? 'Completed'
                  : '${(progress * 100).toStringAsFixed(0)}%',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (!isError && !isComplete)
              const Icon(Icons.hourglass_bottom, size: 16, color: Colors.grey),
          ],
        ),
      ],
    );
  }
}
