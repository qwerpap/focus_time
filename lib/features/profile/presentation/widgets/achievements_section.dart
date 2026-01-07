import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';
import '../../domain/entities/statistics.dart';
import '../utils/achievements_helper.dart';
import 'achievement_badge.dart';

class AchievementsSection extends StatelessWidget {
  final Statistics statistics;

  const AchievementsSection({super.key, required this.statistics});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Achievements',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildAchievementsGrid(context),
      ],
    );
  }

  Widget _buildAchievementsGrid(BuildContext context) {
    final achievements = AchievementsHelper.getAchievements(statistics);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.5,
      ),
      itemCount: achievements.length,
      itemBuilder: (context, index) {
        return AchievementBadge(achievement: achievements[index]);
      },
    );
  }
}
