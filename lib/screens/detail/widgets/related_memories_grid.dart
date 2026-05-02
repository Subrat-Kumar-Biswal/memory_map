import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

/// Related memories grid shown at the bottom of the memory detail screen
class RelatedMemoriesGrid extends StatelessWidget {
  final List<String> images;
  final VoidCallback? onSeeAll;
  final Function(int index)? onImageTap;
  final bool isNetworkImages;

  const RelatedMemoriesGrid({
    super.key,
    required this.images,
    this.onSeeAll,
    this.onImageTap,
    this.isNetworkImages = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Related Memories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            GestureDetector(
              onTap: onSeeAll,
              child: const Text(
                'See All',
                style: TextStyle(
                  color: AppColors.chipPurpleText,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => onImageTap?.call(index),
                child: Container(
                  width: 120,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: isNetworkImages
                        ? Image.network(images[index], fit: BoxFit.cover)
                        : Image.asset(
                            images[index],
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: AppColors.chipPurpleBg,
                              child: const Icon(
                                Icons.image,
                                color: AppColors.chipPurpleText,
                              ),
                            ),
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
