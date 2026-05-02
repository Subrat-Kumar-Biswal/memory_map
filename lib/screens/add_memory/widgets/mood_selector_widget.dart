import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';
import 'package:memory_map/models/mood_model.dart';

/// Mood selector row for the add memory screen
class MoodSelectorWidget extends StatelessWidget {
  final int? selectedIndex;
  final ValueChanged<int> onMoodSelected;

  const MoodSelectorWidget({
    super.key,
    this.selectedIndex,
    required this.onMoodSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Use first 5 moods for the selector
    final displayMoods = MoodModel.moods.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Mood',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 12),
            if (selectedIndex != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.chipPurpleBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  displayMoods[selectedIndex!].name,
                  style: const TextStyle(
                    color: AppColors.chipPurpleText,
                    fontSize: 13,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            displayMoods.length,
            (index) {
              final isSelected = selectedIndex == index;
              final mood = displayMoods[index];
              return GestureDetector(
                onTap: () => onMoodSelected(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isSelected ? mood.backgroundColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? mood.color : Colors.grey.shade300,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      mood.emoji,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
