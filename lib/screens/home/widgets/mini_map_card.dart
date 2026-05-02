import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

/// Mini map card shown on the home dashboard
class MiniMapCard extends StatelessWidget {
  final int memoryCount;
  final VoidCallback? onTap;
  final String mapImage;

  const MiniMapCard({
    super.key,
    this.memoryCount = 0,
    this.onTap,
    this.mapImage = 'lib/assets/images/map.png',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Memory Map',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$memoryCount Memories',
                      style: const TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.chipPurpleBg,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'View Map',
                        style: TextStyle(
                          color: AppColors.chipPurpleText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(
                  mapImage,
                  width: 120,
                  height: 95,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 120,
                    height: 95,
                    decoration: BoxDecoration(
                      color: AppColors.chipPurpleBg,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Icon(
                      Icons.map_outlined,
                      color: AppColors.chipPurpleText,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
