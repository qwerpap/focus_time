import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';

class TimerTabBar extends StatelessWidget {
  final TabController controller;

  const TimerTabBar({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: controller,
        labelColor: AppColors.accentPrimary,
        unselectedLabelColor: AppColors.textSecondary,
        indicator: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.accentPrimary.withOpacity(0.2),
              AppColors.accentSecondary.withOpacity(0.2),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentPrimary.withOpacity(0.3),
              blurRadius: 12,
              spreadRadius: 2,
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        tabs: const [
          Tab(text: 'Focus'),
          Tab(text: 'Short Break'),
          Tab(text: 'Long Break'),
        ],
      ),
    );
  }
}
