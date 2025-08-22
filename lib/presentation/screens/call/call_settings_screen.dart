import 'package:flutter/material.dart';

class CallSettingsScreen extends StatefulWidget {
  const CallSettingsScreen({super.key});

  @override
  State<CallSettingsScreen> createState() => _CallSettingsScreenState();
}

class _CallSettingsScreenState extends State<CallSettingsScreen> {
  bool _enableVoiceCloning = true;
  bool _recordCalls = false;
  bool _showCallerID = true;

  String? _statusMessage;

  Future<void> _saveSettings() async {
    setState(() {
      _statusMessage = null;
    });

    try {
      await Future.delayed(const Duration(seconds: 2)); // Simulated delay

      // Replace with actual saving logic:
      /*
      await CallSettingsService.save({
        'voiceCloning': _enableVoiceCloning,
        'recordCalls': _recordCalls,
        'showCallerID': _showCallerID,
      });
      */

      if (!mounted) return;
      setState(() {
        _statusMessage = 'Settings saved successfully!';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _statusMessage = 'Error saving settings: ${e.toString()}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Call Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Enable Voice Cloning'),
              value: _enableVoiceCloning,
              onChanged: (value) => setState(() {
                _enableVoiceCloning = value;
              }),
            ),
            SwitchListTile(
              title: const Text('Record All Calls'),
              value: _recordCalls,
              onChanged: (value) => setState(() {
                _recordCalls = value;
              }),
            ),
            SwitchListTile(
              title: const Text('Show Caller ID'),
              value: _showCallerID,
              onChanged: (value) => setState(() {
                _showCallerID = value;
              }),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _saveSettings,
                child: const Text('Save Settings'),
              ),
            ),
            if (_statusMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                _statusMessage!,
                style: TextStyle(
                  color: _statusMessage!.contains('Error') ? Colors.red : Colors.green,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
