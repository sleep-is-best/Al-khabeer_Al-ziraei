import 'package:flutter/material.dart';

/// Paints a leaf midrib with lateral veins. Used once, as the motif on the
/// home hero, so the brand has one memorable graphic element.
class LeafVeinPainter extends CustomPainter {
  const LeafVeinPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    final base = Offset(size.width * 0.04, size.height * 0.96);
    final control = Offset(size.width * 0.46, size.height * 0.52);
    final tip = Offset(size.width * 0.96, size.height * 0.04);

    final midrib = Path()
      ..moveTo(base.dx, base.dy)
      ..quadraticBezierTo(control.dx, control.dy, tip.dx, tip.dy);
    canvas.drawPath(midrib, stroke);

    // Lateral veins leave the midrib at evenly spaced points and angle
    // outward toward the leaf edge.
    const steps = 5;
    for (var i = 1; i <= steps; i++) {
      final t = i / (steps + 1);
      final point = _quadraticPoint(base, control, tip, t);
      final upper = point + Offset(size.width * 0.14, -size.height * 0.16);
      final lower = point + Offset(size.width * 0.20, size.height * 0.02);
      canvas
        ..drawLine(point, upper, stroke)
        ..drawLine(point, lower, stroke);
    }
  }

  static Offset _quadraticPoint(Offset p0, Offset p1, Offset p2, double t) {
    final u = 1 - t;
    return Offset(
      u * u * p0.dx + 2 * u * t * p1.dx + t * t * p2.dx,
      u * u * p0.dy + 2 * u * t * p1.dy + t * t * p2.dy,
    );
  }

  @override
  bool shouldRepaint(covariant LeafVeinPainter oldDelegate) =>
      oldDelegate.color != color;
}
