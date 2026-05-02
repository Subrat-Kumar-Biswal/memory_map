import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

/// Voice note recorder widget for the add memory screen
class VoiceRecorderWidget extends StatelessWidget {
  final bool isRecording;
  final String? audioPath;
  final VoidCallback onToggleRecording;
  final VoidCallback? onDeleteRecording;

  const VoiceRecorderWidget({
    super.key,
    required this.isRecording,
    this.audioPath,
    required this.onToggleRecording,
    this.onDeleteRecording,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          'Voice Note',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),

        /// Delete button (if recorded)
        if (audioPath != null && !isRecording)
          GestureDetector(
            onTap: onDeleteRecording,
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.delete_outline,
                color: Colors.red.shade400,
                size: 18,
              ),
            ),
          ),

        /// Record / Stop button
        GestureDetector(
          onTap: onToggleRecording,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isRecording ? Colors.red.shade50 : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isRecording ? Colors.red.shade200 : Colors.grey.shade200,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isRecording ? Icons.stop_circle : Icons.mic,
                  color: isRecording ? Colors.red : AppColors.chipPurpleText,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  isRecording
                      ? 'Recording...'
                      : audioPath != null
                          ? 'Voice Saved ✓'
                          : 'Record Voice',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isRecording ? Colors.red : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
