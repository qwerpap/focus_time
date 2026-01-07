import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';

class WeeklyActivityBar extends StatelessWidget {
  final String day;
  final int minutes;
  final double height;
  final bool hasActivity;

  const WeeklyActivityBar({
    super.key,
    required this.day,
    required this.minutes,
    required this.height,
    required this.hasActivity,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: height),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              builder: (context, animatedHeight, child) {
                return Container(
                  width: double.infinity,
                  height: animatedHeight,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    gradient: hasActivity
                        ? const LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              AppColors.accentPrimary,
                              AppColors.accentSecondary,
                            ],
                          )
                        : null,
                    color: hasActivity ? null : AppColors.cardBgLight,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: hasActivity
                        ? [
                            BoxShadow(
                              color: AppColors.accentPrimary.withOpacity(0.4),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                );
              },
            ),
            Text(
              day,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              minutes > 0 ? '$minutes' : '0',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: hasActivity
                    ? AppColors.accentSecondary
                    : AppColors.textTertiary,
                fontSize: 10,
                fontWeight: hasActivity ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
