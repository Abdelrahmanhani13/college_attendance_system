import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Ultra-high performance animated background with a sophisticated "Nebula" effect.
/// Uses a optimized CustomPainter and subtle layering for a premium feel.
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
      duration: const Duration(seconds: 25), // Slower, more subtle motion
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
        // ── Deep Base Layer ──
        Positioned.fill(
          child: Container(color: AppColors.scaffoldBg),
        ),

        // ── Animated Nebula Layer ──
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _NebulaPainter(_controller.value),
              );
            },
          ),
        ),

        // ── Soft Glass Overlay ──
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.scaffoldBg.withValues(alpha: 0.4),
                  Colors.transparent,
                  AppColors.scaffoldBg.withValues(alpha: 0.4),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),

        // ── Content Layer ──
        Positioned.fill(child: widget.child),
      ],
    );
  }
}

class _NebulaPainter extends CustomPainter {
  final double progress;

  _NebulaPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80); // Softer blur

    // Blob 1: Indigo
    _drawBlob(
      canvas,
      size,
      paint..color = AppColors.primary.withValues(alpha: 0.12),
      Offset(
        size.width * (0.2 + 0.1 * sin(progress * 2 * pi)),
        size.height * (0.3 + 0.1 * cos(progress * 2 * pi)),
      ),
      size.width * 0.6,
    );

    // Blob 2: Violet/Purple
    _drawBlob(
      canvas,
      size,
      paint..color = const Color(0xFF8B5CF6).withValues(alpha: 0.08),
      Offset(
        size.width * (0.8 + 0.15 * cos(progress * 2 * pi)),
        size.height * (0.7 + 0.1 * sin(progress * 2 * pi)),
      ),
      size.width * 0.7,
    );

    // Blob 3: Accent/Emerald
    _drawBlob(
      canvas,
      size,
      paint..color = AppColors.accent.withValues(alpha: 0.05),
      Offset(
        size.width * (0.5 + 0.2 * sin(progress * pi)),
        size.height * (0.5 + 0.2 * cos(progress * pi)),
      ),
      size.width * 0.5,
    );
  }

  void _drawBlob(Canvas canvas, Size size, Paint paint, Offset center, double radius) {
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _NebulaPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
