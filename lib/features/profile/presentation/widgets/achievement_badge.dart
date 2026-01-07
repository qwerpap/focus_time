import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';
import '../../domain/entities/achievement.dart';

class AchievementBadge extends StatelessWidget {
  final Achievement achievement;

  const AchievementBadge({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: achievement.isUnlocked
            ? AppColors.accentPrimary.withOpacity(0.1)
            : AppColors.cardBgLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: achievement.isUnlocked
              ? AppColors.accentPrimary
              : AppColors.glassBorder,
          width: achievement.isUnlocked ? 2 : 1,
        ),
        boxShadow: achievement.isUnlocked
            ? [
                BoxShadow(
                  color: AppColors.accentPrimary.withOpacity(0.3),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            achievement.isUnlocked ? Icons.emoji_events : Icons.lock_outline,
            color: achievement.isUnlocked
                ? AppColors.accentPrimary
                : AppColors.textTertiary,
            size: 32,
          ),
          const SizedBox(height: 8),
          Flexible(
            child: Text(
              achievement.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: achievement.isUnlocked
                    ? AppColors.textPrimary
                    : AppColors.textTertiary,
                fontWeight: achievement.isUnlocked
                    ? FontWeight.w600
                    : FontWeight.normal,
                fontSize: 12,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
