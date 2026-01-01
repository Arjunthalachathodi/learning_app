import 'package:flutter/material.dart';

class WavePatternPainter extends CustomPainter {
  final Color color;

  WavePatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 25.0
      ..strokeCap = StrokeCap.round;

    const double waveHeight = 15.0;
    const double waveLength = 100.0;
    const double spacing = 45.0;

    for (double y = -waveHeight; y < size.height + spacing; y += spacing) {
      final path = Path();
      path.moveTo(0, y);

      for (double x = 0; x < size.width + waveLength; x += waveLength) {
        path.quadraticBezierTo(
          x + waveLength / 4,
          y + waveHeight,
          x + waveLength / 2,
          y,
        );
        path.quadraticBezierTo(
          x + 3 * waveLength / 4,
          y - waveHeight,
          x + waveLength,
          y,
        );
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
