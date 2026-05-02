import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';
import 'package:memory_map/models/mood_model.dart';

class MoodChip extends StatelessWidget {
  final MoodModel mood;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool showLabel;
  final double size;

  const MoodChip({
    super.key,
    required this.mood,
    this.isSelected = false,
    this.onTap,
    this.showLabel = true,
    this.size = 50,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: isSelected ? mood.backgroundColor : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? mood.color : Colors.grey.shade300,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: mood.color.withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Center(
              child: Text(
                mood.emoji,
                style: TextStyle(fontSize: size * 0.48),
              ),
            ),
          ),
          if (showLabel) ...[
            const SizedBox(height: 6),
            Text(
              mood.name,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? AppColors.textPrimary : AppColors.textHint,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Inline mood badge (e.g. "😊 Happy")
class MoodBadge extends StatelessWidget {
  final String mood;
  final String emoji;
  final double fontSize;

  const MoodBadge({
    super.key,
    required this.mood,
    required this.emoji,
    this.fontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    final moodModel = MoodModel.fromName(mood);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: moodModel.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$emoji $mood',
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500),
      ),
    );
  }
}
