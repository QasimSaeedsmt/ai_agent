import 'package:flutter/material.dart';

import '../../widgets/call_record_item_widget.dart';

class CallHistoryScreen extends StatelessWidget {
  const CallHistoryScreen({super.key});

  // Mock call data for now
  List<Map<String, dynamic>> get _mockCallRecords => [
    {
      'name': 'Alice Smith',
      'time': DateTime.now().subtract(const Duration(minutes: 15)),
      'duration': '02:15',
    },
    {
      'name': 'Bob Johnson',
      'time': DateTime.now().subtract(const Duration(hours: 2)),
      'duration': '05:32',
    },
    {
      'name': 'Support',
      'time': DateTime.now().subtract(const Duration(days: 1)),
      'duration': '00:48',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Call History')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _mockCallRecords.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final record = _mockCallRecords[index];
          return CallRecordItemWidget(
            contactName: record['name'],
            callTime: record['time'],
            duration: record['duration'],
            onTap: () {
              // Mock tap action
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped on ${record['name']}')),
              );

              // Real-world example:
              /*
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CallDetailScreen(callId: record['id']),
                ),
              );
              */
            },
          );
        },
      ),
    );
  }
}
