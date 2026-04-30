import 'dart:math';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color: AppColors.scaffoldBg,
          ),
        ),
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _BackgroundPainter(_controller.value),
              );
            },
          ),
        ),
        // Add a blur filter over the shapes
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.scaffoldBg.withOpacity(0.8),
                  AppColors.scaffoldBg.withOpacity(0.3),
                  AppColors.scaffoldBg.withOpacity(0.8),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        Positioned.fill(child: widget.child),
      ],
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  final double animationValue;

  _BackgroundPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = AppColors.primary.withOpacity(0.15)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    final paint2 = Paint()
      ..color = AppColors.accent.withOpacity(0.15)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    final paint3 = Paint()
      ..color = AppColors.accentRed.withOpacity(0.1)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    // Use math.sin and math.cos to create smooth circular/elliptical motion
    final cx1 = size.width * 0.2 + size.width * 0.3 * sin(animationValue * 2 * pi);
    final cy1 = size.height * 0.3 + size.height * 0.2 * cos(animationValue * 2 * pi);

    final cx2 = size.width * 0.8 + size.width * 0.2 * cos(animationValue * 2 * pi);
    final cy2 = size.height * 0.7 + size.height * 0.3 * sin(animationValue * 2 * pi);

    final cx3 = size.width * 0.5 + size.width * 0.4 * sin(animationValue * pi);
    final cy3 = size.height * 0.5 + size.height * 0.4 * cos(animationValue * 2 * pi);

    canvas.drawCircle(Offset(cx1, cy1), size.width * 0.4, paint1);
    canvas.drawCircle(Offset(cx2, cy2), size.width * 0.35, paint2);
    canvas.drawCircle(Offset(cx3, cy3), size.width * 0.45, paint3);
  }

  @override
  bool shouldRepaint(covariant _BackgroundPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
