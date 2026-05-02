import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

class MoodModel {
  final String name;
  final String emoji;
  final Color color;
  final Color backgroundColor;

  const MoodModel({
    required this.name,
    required this.emoji,
    required this.color,
    required this.backgroundColor,
  });

  /// Pre‑defined mood list used across the app
  static const List<MoodModel> moods = [
    MoodModel(
      name: 'Happy',
      emoji: '😊',
      color: AppColors.moodHappy,
      backgroundColor: Color(0xFFFFF8E1),
    ),
    MoodModel(
      name: 'Sad',
      emoji: '😢',
      color: AppColors.moodSad,
      backgroundColor: Color(0xFFE3F2FD),
    ),
    MoodModel(
      name: 'Angry',
      emoji: '😡',
      color: AppColors.moodAngry,
      backgroundColor: Color(0xFFFFEBEE),
    ),
    MoodModel(
      name: 'Love',
      emoji: '😍',
      color: AppColors.moodLove,
      backgroundColor: Color(0xFFFCE4EC),
    ),
    MoodModel(
      name: 'Neutral',
      emoji: '😐',
      color: AppColors.moodNeutral,
      backgroundColor: Color(0xFFF5F5F5),
    ),
    MoodModel(
      name: 'Excited',
      emoji: '🤩',
      color: AppColors.moodExcited,
      backgroundColor: Color(0xFFFFF3E0),
    ),
    MoodModel(
      name: 'Calm',
      emoji: '😌',
      color: AppColors.moodCalm,
      backgroundColor: Color(0xFFE8F5E9),
    ),
    MoodModel(
      name: 'Proud',
      emoji: '🥳',
      color: AppColors.moodProud,
      backgroundColor: Color(0xFFF3E5F5),
    ),
  ];

  /// Find mood by name
  static MoodModel fromName(String name) {
    return moods.firstWhere(
      (m) => m.name.toLowerCase() == name.toLowerCase(),
      orElse: () => moods[4], // Neutral
    );
  }

  /// Find mood by emoji
  static MoodModel fromEmoji(String emoji) {
    return moods.firstWhere(
      (m) => m.emoji == emoji,
      orElse: () => moods[4], // Neutral
    );
  }

  /// Map pin color based on mood
  Color get pinColor => color;

  @override
  String toString() => 'MoodModel(name: $name, emoji: $emoji)';
}
