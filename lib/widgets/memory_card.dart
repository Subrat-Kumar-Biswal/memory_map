import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';
import 'package:memory_map/constants/app_spacing.dart';

class MemoryCard extends StatelessWidget {
  final String image;
  final String title;
  final String date;
  final String? mood;
  final String? moodEmoji;
  final String? location;
  final VoidCallback? onTap;
  final bool isNetworkImage;
  final double width;
  final double height;

  const MemoryCard({
    super.key,
    required this.image,
    required this.title,
    required this.date,
    this.mood,
    this.moodEmoji,
    this.location,
    this.onTap,
    this.isNetworkImage = false,
    this.width = 145,
    this.height = 145,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(right: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: AppSpacing.borderRadiusCard,
              child: isNetworkImage
                  ? Image.network(
                      image,
                      height: height,
                      width: width,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _placeholder(),
                    )
                  : Image.asset(
                      image,
                      height: height,
                      width: width,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _placeholder(),
                    ),
            ),
            const SizedBox(height: 12),
            // Title
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            // Date + mood
            Row(
              children: [
                Expanded(
                  child: Text(
                    date,
                    style: const TextStyle(color: Colors.black45, fontSize: 13),
                  ),
                ),
                if (moodEmoji != null) Text(moodEmoji!, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: AppColors.chipPurpleBg,
        borderRadius: AppSpacing.borderRadiusCard,
      ),
      child: const Icon(Icons.image_outlined, color: AppColors.secondaryDark, size: 32),
    );
  }
}

/// Horizontal memory card for bottom sheets and list views
class MemoryListCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool isNetworkImage;

  const MemoryListCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.isNetworkImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppSpacing.borderRadiusCard,
          boxShadow: [
            BoxShadow(color: AppColors.shadowLight, blurRadius: 10),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: isNetworkImage
                  ? Image.network(image, width: 65, height: 65, fit: BoxFit.cover)
                  : Image.asset(image, width: 65, height: 65, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: AppColors.chipPurpleBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.location_on, color: AppColors.chipPurpleText),
            ),
          ],
        ),
      ),
    );
  }
}
