import 'package:flutter/material.dart';
import 'package:memory_map/models/mood_model.dart';

class MapPinWidget extends StatelessWidget {
  final String mood;
  final bool isSelected;
  final VoidCallback? onTap;
  final double size;

  const MapPinWidget({
    super.key,
    required this.mood,
    this.isSelected = false,
    this.onTap,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    final moodModel = MoodModel.fromName(mood);
    final pinSize = isSelected ? size * 1.3 : size;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: pinSize,
        height: pinSize,
        decoration: BoxDecoration(
          color: moodModel.color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: moodModel.color.withOpacity(0.4),
              blurRadius: isSelected ? 16 : 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: isSelected
              ? Border.all(color: Colors.white, width: 3)
              : null,
        ),
        child: Icon(
          Icons.location_on,
          color: Colors.white,
          size: pinSize * 0.55,
        ),
      ),
    );
  }
}

/// Simple positioned map pin (used in map overlays)
class PositionedMapPin extends StatelessWidget {
  final double top;
  final double left;
  final Color color;
  final VoidCallback? onTap;

  const PositionedMapPin({
    super.key,
    required this.top,
    required this.left,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 12,
              ),
            ],
          ),
          child: const Icon(
            Icons.location_on,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}
