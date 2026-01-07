import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';

class AnimatedTimer extends StatefulWidget {
  final String formattedTime;
  final double progress;
  final bool isRunning;
  final String modeLabel;

  const AnimatedTimer({
    super.key,
    required this.formattedTime,
    required this.progress,
    required this.isRunning,
    required this.modeLabel,
  });

  @override
  State<AnimatedTimer> createState() => _AnimatedTimerState();
}

class _AnimatedTimerState extends State<AnimatedTimer>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void didUpdateWidget(AnimatedTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRunning && !oldWidget.isRunning) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isRunning && oldWidget.isRunning) {
      _pulseController.stop();
      _pulseController.reset();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Transform.scale(
          scale: _calculateScale(),
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: widget.isRunning
                  ? [
                      BoxShadow(
                        color: AppColors.accentPrimary.withOpacity(
                          _calculateOpacity(),
                        ),
                        blurRadius: 50,
                        spreadRadius: 20,
                      ),
                    ]
                  : null,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 280,
                  height: 280,
                  child: CustomPaint(
                    painter: _TimerProgressPainter(
                      progress: widget.progress,
                      isRunning: widget.isRunning,
                    ),
                  ),
                ),
                Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.cardBg,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.formattedTime,
                          style: Theme.of(context).textTheme.displayLarge
                              ?.copyWith(
                                fontSize: 56,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                                letterSpacing: 2,
                                height: 1.2,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.modeLabel,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppColors.accentSecondary,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  double _calculateScale() {
    return widget.isRunning ? 1.0 + (_pulseController.value * 0.03) : 1.0;
  }

  double _calculateOpacity() {
    return widget.isRunning ? 0.2 + (_pulseController.value * 0.3) : 0.1;
  }
}

class _TimerProgressPainter extends CustomPainter {
  final double progress;
  final bool isRunning;

  _TimerProgressPainter({required this.progress, required this.isRunning});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 20;
    const strokeWidth = 12.0;

    // Background circle
    final backgroundPaint = Paint()
      ..color = AppColors.cardBgLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    if (progress > 0) {
      final progressPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      if (isRunning) {
        // Create gradient for progress
        final rect = Rect.fromCircle(center: center, radius: radius);
        final gradient = SweepGradient(
          startAngle: -math.pi / 2,
          endAngle: -math.pi / 2 + (2 * math.pi * progress),
          colors: [
            AppColors.accentPrimary,
            AppColors.accentSecondary,
            AppColors.accentPrimary,
          ],
          stops: const [0.0, 0.5, 1.0],
          transform: GradientRotation(-math.pi / 2),
        );
        progressPaint.shader = gradient.createShader(rect);
      } else {
        progressPaint.color = AppColors.textTertiary;
      }

      final sweepAngle = 2 * math.pi * progress;
      final rect = Rect.fromCircle(center: center, radius: radius);

      canvas.drawArc(rect, -math.pi / 2, sweepAngle, false, progressPaint);
    }
  }

  @override
  bool shouldRepaint(_TimerProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isRunning != isRunning;
  }
}
