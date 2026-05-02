import 'package:flutter/material.dart';
import 'package:memory_map/constants/app_colors.dart';

/// Greeting header widget for the home screen
class GreetingHeader extends StatelessWidget {
  final String userName;
  final String greeting;
  final String emoji;
  final String? avatarPath;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onAvatarTap;

  const GreetingHeader({
    super.key,
    required this.userName,
    required this.greeting,
    this.emoji = '☀️',
    this.avatarPath,
    this.onNotificationTap,
    this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$greeting,\n$userName! $emoji',
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'What memory will you\ncreate today?',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black54,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: onNotificationTap,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: const Icon(
                    Icons.notifications_none,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onAvatarTap,
                child: CircleAvatar(
                  radius: 24,
                  backgroundImage: avatarPath != null
                      ? AssetImage(avatarPath!)
                      : const AssetImage('lib/assets/images/img.png'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
