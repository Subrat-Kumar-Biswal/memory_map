import 'dart:math';
import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

/// Voice playback widget with waveform visualization for the memory detail screen
class VoicePlayerWidget extends StatefulWidget {
  final String? audioUrl;
  final String? localPath;
  final String duration;

  const VoicePlayerWidget({
    super.key,
    this.audioUrl,
    this.localPath,
    this.duration = '00:45',
  });

  @override
  State<VoicePlayerWidget> createState() => _VoicePlayerWidgetState();
}

class _VoicePlayerWidgetState extends State<VoicePlayerWidget>
    with SingleTickerProviderStateMixin {
  bool _isPlaying = false;
  final double _progress = 0.0;
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _waveController.repeat();
      } else {
        _waveController.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          /// Play / Pause button
          GestureDetector(
            onTap: _togglePlay,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.chipPurpleBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                color: AppColors.chipPurpleText,
                size: 28,
              ),
            ),
          ),
          const SizedBox(width: 12),

          /// Waveform + duration
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Voice Note',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: AnimatedBuilder(
                        animation: _waveController,
                        builder: (context, child) {
                          return CustomPaint(
                            size: const Size(double.infinity, 24),
                            painter: WaveformPainter(
                              progress: _progress,
                              isPlaying: _isPlaying,
                              animValue: _waveController.value,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.duration,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Waveform painter for voice note visualization
class WaveformPainter extends CustomPainter {
  final double progress;
  final bool isPlaying;
  final double animValue;

  WaveformPainter({
    required this.progress,
    required this.isPlaying,
    required this.animValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const barWidth = 3.0;
    const gap = 3.0;
    final barCount = (size.width / (barWidth + gap)).floor();

    final heights = List.generate(barCount, (i) {
      final base = 0.3 + 0.7 * (0.5 + 0.5 * sin(i / barCount * pi * 2));
      if (isPlaying) {
        return base * (0.6 + 0.4 * sin(animValue * pi * 2 + i * 0.5));
      }
      return base * 0.6;
    });

    for (int i = 0; i < barCount; i++) {
      final x = i * (barWidth + gap);
      final h = heights[i] * size.height;
      final y = (size.height - h) / 2;

      final paint = Paint()
        ..color = i / barCount <= progress
            ? AppColors.secondaryDark
            : AppColors.secondaryDark.withValues(alpha: 0.2)
        ..strokeCap = StrokeCap.round;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, barWidth, h),
          const Radius.circular(2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) {
    return oldDelegate.animValue != animValue ||
        oldDelegate.progress != progress ||
        oldDelegate.isPlaying != isPlaying;
  }
}
