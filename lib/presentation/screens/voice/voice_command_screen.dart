import 'package:flutter/material.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import '../../widgets/voice_waveform_widget.dart';

class VoiceCommandScreen extends StatefulWidget {
  const VoiceCommandScreen({super.key});

  @override
  State<VoiceCommandScreen> createState() => _VoiceCommandScreenState();
}

class _VoiceCommandScreenState extends State<VoiceCommandScreen> {
  final recorderController = RecorderController();
  bool _isListening = false;
  String _transcribedText = '';
  String? _commandResult;

  Future<void> _toggleListening() async {
    if (_isListening) return;

    setState(() {
      _isListening = true;
      _commandResult = null;
      _transcribedText = '';
    });

    try {
      await recorderController.record();
      await Future.delayed(const Duration(seconds: 3)); // Mock speak

      await recorderController.stop();

      setState(() {
        _transcribedText = 'What\'s the weather tomorrow?';
      });

      await Future.delayed(const Duration(seconds: 1)); // Simulated processing

      setState(() {
        _commandResult = 'Here’s the forecast for tomorrow.';
      });

      // Real logic:
      /*
      final result = await VoiceCommandService.listenAndProcess(controller: recorderController);
      setState(() {
        _transcribedText = result.transcription;
        _commandResult = result.responseText;
      });
      */
    } catch (e) {
      setState(() {
        _commandResult = 'Failed to process command: ${e.toString()}';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isListening = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Voice Command')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            // VoiceWaveformWidget(recorderController: recorderController),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: _toggleListening,
              child: CircleAvatar(
                radius: 40,
                backgroundColor: theme.colorScheme.primary.withOpacity(0.3),
                child: _isListening
                    ? const CircularProgressIndicator()
                    : const Icon(Icons.mic, size: 40),
              ),
            ),
            const SizedBox(height: 24),
            if (_transcribedText.isNotEmpty) ...[
              Text('You said:', style: theme.textTheme.titleSmall),
              const SizedBox(height: 4),
              Text('\"$_transcribedText\"', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
            ],
            if (_commandResult != null)
              Text(
                _commandResult!,
                style: TextStyle(
                  color: _commandResult!.startsWith('Here')
                      ? Colors.green
                      : Colors.red,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
