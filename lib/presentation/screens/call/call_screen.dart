import 'package:flutter/material.dart';

import '../../widgets/call_dialpad_widget.dart';



class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  String _dialedNumber = '';
  bool _isCalling = false;
  String? _callStatus;

  Future<void> _initiateCall() async {
    if (_dialedNumber.isEmpty) return;

    setState(() {
      _isCalling = true;
      _callStatus = 'Dialing $_dialedNumber...';
    });

    try {
      await Future.delayed(const Duration(seconds: 2)); // Mock delay

      // Real call logic example:
      /*
      await CallService.startCall(
        number: _dialedNumber,
        useVoiceCloning: true,
      );
      */

      setState(() {
        _callStatus = 'Call connected to $_dialedNumber';
      });
    } catch (e) {
      setState(() {
        _callStatus = 'Failed to connect call: ${e.toString()}';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isCalling = false;
        });
      }
    }
  }

  void _onDialInput(String value) {
    setState(() {
      _dialedNumber = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Make a Call'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Number',
                border: const OutlineInputBorder(),
                suffixIcon: _dialedNumber.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _onDialInput(''),
                )
                    : null,
              ),
              controller: TextEditingController(text: _dialedNumber),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: CallDialPadWidget(
                onInput: _onDialInput,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                icon: _isCalling
                    ? const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                )
                    : const Icon(Icons.call),
                label: Text(_isCalling ? 'Calling...' : 'Call'),
                onPressed: _isCalling ? null : _initiateCall,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_callStatus != null)
              Text(
                _callStatus!,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
