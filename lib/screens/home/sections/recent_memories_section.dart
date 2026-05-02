import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

/// Section for displaying recent memories in a horizontal scroll
class RecentMemoriesSection extends StatelessWidget {
  final List<Map<String, String>> memories;
  final VoidCallback? onSeeAll;
  final Function(int index)? onMemoryTap;

  const RecentMemoriesSection({
    super.key,
    required this.memories,
    this.onSeeAll,
    this.onMemoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Memories',
                style: TextStyle(
                  fontSize: 26,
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
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        /// Horizontal list
        SizedBox(
          height: 220,
          child: memories.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        size: 48,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No memories yet.\nStart capturing!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: memories.length,
                  itemBuilder: (context, index) {
                    final mem = memories[index];
                    return _memoryCard(
                      image: mem['image'] ?? '',
                      title: mem['title'] ?? '',
                      date: mem['date'] ?? '',
                      onTap: () => onMemoryTap?.call(index),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _memoryCard({
    required String image,
    required String title,
    required String date,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 145,
        margin: const EdgeInsets.only(right: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                image,
                height: 145,
                width: 145,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 145,
                  width: 145,
                  decoration: BoxDecoration(
                    color: AppColors.chipPurpleBg,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.image,
                    color: AppColors.chipPurpleText,
                    size: 32,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              date,
              style: const TextStyle(color: Colors.black45, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
