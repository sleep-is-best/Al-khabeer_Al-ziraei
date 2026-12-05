import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// A premium multi-layered background with botanical motifs and gradients.
class BotanicalBackground extends StatelessWidget {
  final Widget child;
  final bool showFlowers;
  final List<Color>? gradientColors;

  const BotanicalBackground({
    super.key,
    required this.child,
    this.showFlowers = true,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Stack(
      children: [
        // Layer 1: Base Gradient
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors ??
                  (isDark
                      ? [AppColors.darkBackground, AppColors.darkSurface]
                      : [AppColors.cream, AppColors.warmWhite]),
            ),
          ),
        ),

        // Layer 2: Organic Shapes (Static)
        Positioned(
          top: -100,
          right: -50,
          child: _OrganicBlob(
            color: AppColors.botanicalGreen.withValues(alpha: isDark ? 0.05 : 0.03),
            size: 400,
          ),
        ),
        Positioned(
          bottom: -150,
          left: -100,
          child: _OrganicBlob(
            color: AppColors.earthGold.withValues(alpha: isDark ? 0.03 : 0.02),
            size: 500,
          ),
        ),

        // Layer 3: Moving Botanical Patterns
        const Positioned.fill(child: _AnimatedBotanicalPattern()),

        // Layer 4: Content
        child,
      ],
    );
  }
}

class _OrganicBlob extends StatelessWidget {
  final Color color;
  final double size;

  const _OrganicBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _AnimatedBotanicalPattern extends StatefulWidget {
  const _AnimatedBotanicalPattern();

  @override
  State<_AnimatedBotanicalPattern> createState() => _AnimatedBotanicalPatternState();
}

class _AnimatedBotanicalPatternState extends State<_AnimatedBotanicalPattern>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = AppColors.botanicalGreen.withValues(alpha: isDark ? 0.04 : 0.06);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _BotanicalPainter(
            animationValue: _controller.value,
            color: color,
          ),
        );
      },
    );
  }
}

class _BotanicalPainter extends CustomPainter {
  final double animationValue;
  final Color color;

  _BotanicalPainter({required this.animationValue, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Draw multiple layers of floating leaves for depth
    for (int i = 0; i < 6; i++) {
      final double seed = i * 1.5;
      final double x = (size.width * (0.15 + (i * 0.17) % 0.7)) + (math.sin(animationValue * 2 * math.pi + seed) * 20);
      final double y = (size.height * (0.1 + (i * 0.23) % 0.8)) + (math.cos(animationValue * 2 * math.pi + seed) * 30);
      final double leafSize = 30 + (i * 10) % 40;
      final double rotation = animationValue + seed;
      
      final opacity = 0.3 + (math.sin(animationValue * 2 * math.pi + seed) * 0.2);
      paint.color = color.withValues(alpha: color.a * opacity);
      
      _drawLeaf(canvas, Offset(x, y), leafSize, rotation, paint);
    }
  }

  void _drawLeaf(Canvas canvas, Offset center, double size, double rotation, Paint paint) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation * 2 * math.pi);
    
    final path = Path();
    path.moveTo(0, -size);
    path.quadraticBezierTo(size, 0, 0, size);
    path.quadraticBezierTo(-size, 0, 0, -size);
    
    // Midrib
    path.moveTo(0, -size);
    path.lineTo(0, size);
    
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BotanicalPainter oldDelegate) =>
      oldDelegate.animationValue != animationValue || oldDelegate.color != color;
}
