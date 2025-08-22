import 'package:flutter/material.dart';

class CallRecordItemWidget extends StatelessWidget {
  final String contactName;
  final DateTime callTime;
  final String duration;
  final VoidCallback onTap;

  const CallRecordItemWidget({
    super.key,
    required this.contactName,
    required this.callTime,
    required this.duration,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final formattedTime =
        '${callTime.hour.toString().padLeft(2, '0')}:${callTime.minute.toString().padLeft(2, '0')}';

    return ListTile(
      leading: const Icon(Icons.call),
      title: Text(contactName),
      subtitle: Text('At $formattedTime • Duration: $duration'),
      onTap: onTap,
    );
  }
}
