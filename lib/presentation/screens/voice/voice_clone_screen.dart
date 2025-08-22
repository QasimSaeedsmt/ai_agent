// lib/presentation/screens/voice/voice_clone_screen.dart

import 'package:flutter/material.dart';
import '../../widgets/voice_clone_progress_indicator.dart';

class VoiceCloneScreen extends StatefulWidget {
  const VoiceCloneScreen({super.key});

  @override
  State<VoiceCloneScreen> createState() => _VoiceCloneScreenState();
}

class _VoiceCloneScreenState extends State<VoiceCloneScreen> {
  bool _isRecording = false;
  bool _isCloning = false;
  double _cloneProgress = 0.0; // 0.0 to 1.0
  String? _cloneStatus;
  String? _audioPreviewUrl;

  Future<void> _recordSample() async {
    setState(() {
      _isRecording = true;
      _cloneStatus = null;
      _audioPreviewUrl = null;
      _cloneProgress = 0.0;
    });

    await Future.delayed(const Duration(seconds: 5));

    setState(() {
      _isRecording = false;
      _cloneStatus = 'Voice sample recorded. Ready to clone.';
    });
  }

  Future<void> _performVoiceClone() async {
    setState(() {
      _isCloning = true;
      _cloneStatus = 'Cloning voice...';
      _cloneProgress = 0.0;
    });

    const totalSteps = 5;
    for (var step = 1; step <= totalSteps; step++) {
      await Future.delayed(const Duration(seconds: 1));
      setState(() {
        _cloneProgress = step / totalSteps;
      });
    }

    setState(() {
      _audioPreviewUrl = 'https://example.com/cloned_voice.mp3';
      _cloneStatus = 'Voice clone created successfully.';
      _isCloning = false;
    });

    // Real-world logic example (commented out):
    /*
    final response = await VoiceService.cloneVoice(sampleFile);
    _audioPreviewUrl = response.audioUrl;
    _cloneProgress = response.progress;
    _cloneStatus = response.statusMessage;
    */
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Voice Cloning')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _isRecording ? null : _recordSample,
              icon: _isRecording
                  ? const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Colors.white))
                  : const Icon(Icons.mic),
              label: Text(_isRecording ? 'Recording...' : 'Record Your Voice Sample'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 48)),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: ((_cloneStatus?.contains('Ready') ?? false) == false || _isCloning)
                  ? null
                  : _performVoiceClone,
              icon: _isCloning
                  ? const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Colors.white))
                  : const Icon(Icons.auto_fix_high),
              label: Text(_isCloning ? 'Cloning...' : 'Start Voice Cloning'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 48)),
            ),
            const SizedBox(height: 24),
            if (_cloneStatus != null) ...[
              Text(
                _cloneStatus!,
                style: TextStyle(
                  fontSize: 16,
                  color: _cloneStatus!.startsWith('Voice clone') ? Colors.green : Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
            ],
            if (_isCloning)
              VoiceCloneProgressIndicator(
                progress: _cloneProgress,
                label: 'Generating Voice Clone',
              ),
            if (_audioPreviewUrl != null) ...[
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text('Play Cloned Audio'),
                onPressed: () {
                  // Real playback logic (commented):
                  /*
                  AudioPlayer().play(_audioPreviewUrl!);
                  */
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
