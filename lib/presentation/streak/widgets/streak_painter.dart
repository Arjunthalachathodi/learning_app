import 'dart:ui';
import 'package:flutter/material.dart';

class StreakPathPainter extends CustomPainter {
  final int totalDays;
  final double spacing;
  final double bottomPadding;

  StreakPathPainter({
    this.totalDays = 8,
    this.spacing = 100.0,
    this.bottomPadding = 80.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Shadow paint for depth
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.1)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    // Main white paint
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    
    final List<double> xOffsets = [160, 260, 100, 100, 230, 100, 60, 180];

    final double totalHeight = (totalDays * spacing) + bottomPadding + 100;
    
    Offset getPoint(int day) {
      final double y = totalHeight - (day * spacing) - bottomPadding + 40; 
      double x = xOffsets[(day - 1) % 8] + 40; 
      return Offset(x, y);
    }

    path.moveTo(getPoint(1).dx, getPoint(1).dy);

    for (int i = 1; i < totalDays; i++) {
        final p1 = getPoint(i);
        final p2 = getPoint(i + 1);
        
        double controlX = (p1.dx + p2.dx) / 2;
        if ((p1.dx - p2.dx).abs() < 50) {
           controlX += 50 * (i % 2 == 0 ? 1 : -1);
        }
        
        path.quadraticBezierTo(controlX, (p1.dy + p2.dy) / 2, p2.dx, p2.dy);
    }

    // Draw shadow first (slightly offset)
    final shadowPath = Path();
    shadowPath.addPath(path, const Offset(0, 1));
    _drawDashedPath(canvas, shadowPath, shadowPaint);
    
    // Draw main path
    _drawDashedPath(canvas, path, paint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    PathMetrics pathMetrics = path.computeMetrics();
    for (PathMetric pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        canvas.drawPath(
          pathMetric.extractPath(distance, distance + 6), // Dash length
          paint,
        );
        distance += 12; // Gap length (6 dash + 6 gap)
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
