import 'package:flutter/material.dart';

/// A widget that displays an animated waveform visualization.
/// Currently uses mock waveform data for demo purposes.
///
/// In production, integrate with an audio capture/stream service
/// that provides real-time waveform/amplitude data.
class VoiceWaveformWidget extends StatefulWidget {
  const VoiceWaveformWidget({super.key});

  @override
  State<VoiceWaveformWidget> createState() => _VoiceWaveformWidgetState();
}

class _VoiceWaveformWidgetState extends State<VoiceWaveformWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<double> _waveformHeights;

  @override
  void initState() {
    super.initState();

    // Mock waveform data - heights between 5 and 30 pixels
    _waveformHeights = List.generate(20, (index) => (5 + (index % 10) * 2).toDouble());

    // Animation controller for smooth waveform changes
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..addListener(() {
      // Update mock waveform to simulate animation
      setState(() {
        _waveformHeights.insert(0, _waveformHeights.removeLast());
      });
    });

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 60,
      child: CustomPaint(
        painter: _WaveformPainter(
          waveHeights: _waveformHeights,
          color: theme.colorScheme.primary,
        ),
        child: Container(),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final List<double> waveHeights;
  final Color color;

  _WaveformPainter({
    required this.waveHeights,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.8)
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    final barWidth = size.width / waveHeights.length;
    final centerY = size.height / 2;

    for (int i = 0; i < waveHeights.length; i++) {
      final x = i * barWidth + barWidth / 2;
      final barHeight = waveHeights[i];
      canvas.drawLine(
        Offset(x, centerY - barHeight / 2),
        Offset(x, centerY + barHeight / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) =>
      oldDelegate.waveHeights != waveHeights;
}
