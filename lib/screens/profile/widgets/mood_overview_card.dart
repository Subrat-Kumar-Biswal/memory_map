import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

/// Mood overview card with graph for the profile screen
class MoodOverviewCard extends StatelessWidget {
  final Map<String, int> moodDistribution;
  final String period;

  const MoodOverviewCard({
    super.key,
    required this.moodDistribution,
    this.period = 'This Month',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mood Overview',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                period,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          /// Mood graph
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.chipPurpleBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: CustomPaint(
              painter: _MoodGraphPainter(),
            ),
          ),

          const SizedBox(height: 16),

          /// Mood emoji row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _moodItem('😊', moodDistribution['Happy'] ?? 0),
              _moodItem('😢', moodDistribution['Sad'] ?? 0),
              _moodItem('😡', moodDistribution['Angry'] ?? 0),
              _moodItem('😍', moodDistribution['Love'] ?? 0),
              _moodItem('😐', moodDistribution['Neutral'] ?? 0),
            ],
          ),
        ],
      ),
    );
  }

  Widget _moodItem(String emoji, int count) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 4),
        Text(
          '$count',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MoodGraphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.secondaryDark
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    final w = size.width;
    final h = size.height;

    path.moveTo(0, h * 0.6);
    path.cubicTo(w * 0.15, h * 0.3, w * 0.25, h * 0.8, w * 0.35, h * 0.5);
    path.cubicTo(w * 0.45, h * 0.2, w * 0.55, h * 0.7, w * 0.65, h * 0.4);
    path.cubicTo(w * 0.75, h * 0.6, w * 0.85, h * 0.3, w, h * 0.5);

    canvas.drawPath(path, paint);

    // Draw gradient fill
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.secondaryDark.withOpacity(0.15),
          AppColors.secondaryDark.withOpacity(0.02),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    final fillPath = Path.from(path);
    fillPath.lineTo(w, h);
    fillPath.lineTo(0, h);
    fillPath.close();
    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
