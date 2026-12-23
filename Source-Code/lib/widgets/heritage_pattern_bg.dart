import 'package:flutter/material.dart';

/// Subtle traditional border strip inspired by Warli & Kolam geometric rhythm.
class HeritageBorderStrip extends StatelessWidget {
  final Color color;
  final double height;

  const HeritageBorderStrip({
    super.key,
    required this.color,
    this.height = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _HeritageStripPainter(color: color)),
    );
  }
}

class _HeritageStripPainter extends CustomPainter {
  final Color color;

  const _HeritageStripPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;
    final step = size.height * 1.1;
    final count = (size.width / step).ceil();
    for (int i = 0; i < count; i++) {
      final x = i * step;
      final path = Path()
        ..moveTo(x, size.height)
        ..lineTo(x + step / 2, 2)
        ..lineTo(x + step, size.height)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HeritageStripPainter oldDelegate) =>
      oldDelegate.color != color;
}
