import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';
import '../../domain/entities/statistics.dart';
import '../utils/statistics_extensions.dart';
import '../utils/statistics_formatters.dart';
import 'metric_item.dart';

class UserSummaryCard extends StatelessWidget {
  final Statistics statistics;

  const UserSummaryCard({super.key, required this.statistics});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentPrimary.withOpacity(0.1),
            AppColors.accentSecondary.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.accentPrimary.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.glowPrimary,
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppColors.accentPrimary, AppColors.accentSecondary],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentPrimary.withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.textPrimary,
              size: 40,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            StatisticsFormatters.getDailyStatus(statistics),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _buildMetricsRow(context),
        ],
      ),
    );
  }

  Widget _buildMetricsRow(BuildContext context) {
    final todayMinutes = statistics.getTodayMinutes();
    final todaySessions = statistics.getTodaySessions();
    final focusTime = StatisticsFormatters.formatFocusTime(todayMinutes);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        MetricItem(
          value: todaySessions.toString(),
          label: 'Today',
          icon: Icons.today,
        ),
        Container(width: 1, height: 40, color: AppColors.glassBorder),
        MetricItem(value: focusTime, label: 'Focus', icon: Icons.timer),
        Container(width: 1, height: 40, color: AppColors.glassBorder),
        MetricItem(
          value: '${statistics.currentStreak}',
          label: 'Streak',
          icon: Icons.local_fire_department,
        ),
      ],
    );
  }
}
