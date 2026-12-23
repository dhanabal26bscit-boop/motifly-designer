import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/studio_models.dart';

/// Renders the interactive Motif Design Studio canvas with templates, radial &
/// mirror symmetry, freehand strokes, lines, circles, and combinable cultural stamps.
class StudioCanvasPainter extends CustomPainter {
  final List<StudioElement> elements;
  final StudioElement? activeElement;
  final String? selectedElementId;
  final Color backgroundColor;
  final StudioTemplateType template;
  final bool showGuides;
  final double patternScale;
  final double globalRotationDeg;

  const StudioCanvasPainter({
    required this.elements,
    this.activeElement,
    this.selectedElementId,
    required this.backgroundColor,
    required this.template,
    required this.showGuides,
    this.patternScale = 1.0,
    this.globalRotationDeg = 0.0,
  });

  bool get _isDarkBg => backgroundColor.computeLuminance() < 0.35;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.save();
    canvas.clipRect(rect);

    // 1. Background fill
    canvas.drawRect(rect, Paint()..color = backgroundColor);

    // 2. Template guides (hidden on clean preview & export)
    if (showGuides) {
      _paintTemplateGuides(canvas, size);
    }

    // 3. Global pattern scale + rotation transform around center
    final center = Offset(size.width / 2, size.height / 2);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(globalRotationDeg * math.pi / 180.0);
    canvas.scale(patternScale);
    canvas.translate(-center.dx, -center.dy);

    for (final el in elements) {
      _paintElementWithSymmetry(
        canvas,
        size,
        el,
        isSelected: showGuides && el.id == selectedElementId,
      );
    }
    if (activeElement != null) {
      _paintElementWithSymmetry(canvas, size, activeElement!, isSelected: false);
    }

    canvas.restore();
    canvas.restore();
  }

  void _paintTemplateGuides(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = math.min(size.width, size.height) * 0.44;
    final guideColor = (_isDarkBg ? Colors.white : Colors.brown.shade800)
        .withValues(alpha: 0.22);
    final guidePaint = Paint()
      ..color = guideColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawLine(
      Offset(center.dx, size.height * 0.06),
      Offset(center.dx, size.height * 0.94),
      guidePaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.06, center.dy),
      Offset(size.width * 0.94, center.dy),
      guidePaint,
    );

    switch (template) {
      case StudioTemplateType.blank:
        canvas.drawCircle(center, 4, Paint()..color = guideColor);
        break;
      case StudioTemplateType.kolamGrid:
        final dotPaint = Paint()
          ..color = (_isDarkBg ? Colors.amber.shade200 : Colors.brown.shade700)
              .withValues(alpha: 0.42);
        final step = r * 0.36;
        for (int gx = -2; gx <= 2; gx++) {
          for (int gy = -2; gy <= 2; gy++) {
            canvas.drawCircle(
              Offset(center.dx + gx * step, center.dy + gy * step),
              3.5,
              dotPaint,
            );
          }
        }
        break;
      case StudioTemplateType.rangoliLotus:
        for (final mult in [0.28, 0.56, 0.85, 1.0]) {
          canvas.drawCircle(center, r * mult, guidePaint);
        }
        for (int i = 0; i < 8; i++) {
          final a = i * math.pi / 4;
          canvas.drawLine(
            center,
            Offset(center.dx + math.cos(a) * r, center.dy + math.sin(a) * r),
            guidePaint,
          );
        }
        break;
      case StudioTemplateType.paisleyBoteh:
        final boteh = Path()
          ..moveTo(center.dx, center.dy - r * 0.85)
          ..cubicTo(
              center.dx + r * 0.42,
              center.dy - r * 0.9,
              center.dx + r * 0.72,
              center.dy - r * 0.28,
              center.dx + r * 0.42,
              center.dy + r * 0.4)
          ..cubicTo(
              center.dx + r * 0.18,
              center.dy + r * 0.88,
              center.dx - r * 0.62,
              center.dy + r * 0.78,
              center.dx - r * 0.44,
              center.dy + r * 0.1)
          ..cubicTo(
              center.dx - r * 0.3,
              center.dy - r * 0.42,
              center.dx - r * 0.18,
              center.dy - r * 0.65,
              center.dx,
              center.dy - r * 0.85)
          ..close();
        canvas.drawPath(boteh, guidePaint..strokeWidth = 1.6);
        break;
      case StudioTemplateType.mandalaSacred:
        for (final mult in [0.22, 0.45, 0.68, 0.92]) {
          canvas.drawCircle(center, r * mult, guidePaint);
        }
        for (int i = 0; i < 12; i++) {
          final a = i * math.pi / 6;
          canvas.drawLine(
            center,
            Offset(center.dx + math.cos(a) * r * 0.95,
                center.dy + math.sin(a) * r * 0.95),
            guidePaint,
          );
        }
        break;
      case StudioTemplateType.warliFrame:
        canvas.drawRect(
          Rect.fromCenter(center: center, width: r * 1.85, height: r * 1.85),
          guidePaint,
        );
        canvas.drawRect(
          Rect.fromCenter(center: center, width: r * 1.62, height: r * 1.62),
          guidePaint,
        );
        break;
      case StudioTemplateType.madhubaniBorder:
        canvas.drawRect(
          Rect.fromCenter(center: center, width: r * 1.86, height: r * 1.86),
          guidePaint,
        );
        canvas.drawCircle(center, r * 0.55, guidePaint);
        break;
    }
  }

  void _paintElementWithSymmetry(
    Canvas canvas,
    Size size,
    StudioElement el, {
    required bool isSelected,
  }) {
    if (el.points.isEmpty) return;
    final center = Offset(size.width / 2, size.height / 2);
    final sym = math.max(1, el.symmetryCount);
    final scaleFactor = size.width / 400.0;

    final paintColor = el.tool == StudioToolType.eraser
        ? backgroundColor
        : Color(el.colorValue);

    final strokePaint = Paint()
      ..color = paintColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = el.strokeWidth * scaleFactor
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = paintColor
      ..style = PaintingStyle.fill;

    for (int i = 0; i < sym; i++) {
      final angle = (2 * math.pi * i) / sym;
      _drawSingleTransform(
        canvas,
        size,
        center,
        angle,
        false,
        el,
        strokePaint,
        fillPaint,
        scaleFactor,
      );
      if (el.mirrorSymmetry) {
        _drawSingleTransform(
          canvas,
          size,
          center,
          angle,
          true,
          el,
          strokePaint,
          fillPaint,
          scaleFactor,
        );
      }
    }

    if (isSelected && el.tool == StudioToolType.stamp) {
      final pos = Offset(
        el.points.last.x * size.width,
        el.points.last.y * size.height,
      );
      final ring = 28.0 * el.stampScale * scaleFactor;
      canvas.drawCircle(
        pos,
        ring,
        Paint()
          ..color = const Color(0xFFD4A017)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0,
      );
    }
  }

  void _drawSingleTransform(
    Canvas canvas,
    Size size,
    Offset center,
    double angle,
    bool mirror,
    StudioElement el,
    Paint strokePaint,
    Paint fillPaint,
    double scaleFactor,
  ) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    if (mirror) {
      canvas.scale(-1.0, 1.0);
    }
    canvas.translate(-center.dx, -center.dy);

    Offset toPx(NormalizedPoint p) =>
        Offset(p.x * size.width, p.y * size.height);

    switch (el.tool) {
      case StudioToolType.brush:
      case StudioToolType.eraser:
        if (el.points.length == 1) {
          canvas.drawCircle(
            toPx(el.points.first),
            (strokePaint.strokeWidth / 2),
            fillPaint,
          );
        } else {
          final path = Path();
          final first = toPx(el.points.first);
          path.moveTo(first.dx, first.dy);
          for (int j = 1; j < el.points.length; j++) {
            final prev = toPx(el.points[j - 1]);
            final curr = toPx(el.points[j]);
            final mid = Offset((prev.dx + curr.dx) / 2, (prev.dy + curr.dy) / 2);
            path.quadraticBezierTo(prev.dx, prev.dy, mid.dx, mid.dy);
          }
          final last = toPx(el.points.last);
          path.lineTo(last.dx, last.dy);
          canvas.drawPath(path, strokePaint);
        }
        break;
      case StudioToolType.line:
        final p1 = toPx(el.points.first);
        final p2 = toPx(el.points.last);
        canvas.drawLine(p1, p2, strokePaint);
        break;
      case StudioToolType.circle:
        final p1 = toPx(el.points.first);
        final p2 = toPx(el.points.last);
        final radius = (p2 - p1).distance;
        canvas.drawCircle(p1, radius, strokePaint);
        break;
      case StudioToolType.stamp:
        final pos = toPx(el.points.last);
        final shape = el.stampShape ?? StampShape.petal;
        _paintStamp(
          canvas,
          pos,
          shape,
          24.0 * el.stampScale * scaleFactor,
          el.rotationDeg,
          strokePaint,
          fillPaint,
        );
        break;
    }

    canvas.restore();
  }

  void _paintStamp(
    Canvas canvas,
    Offset pos,
    StampShape shape,
    double radius,
    double rotDeg,
    Paint strokePaint,
    Paint fillPaint,
  ) {
    canvas.save();
    canvas.translate(pos.dx, pos.dy);
    canvas.rotate(rotDeg * math.pi / 180.0);

    switch (shape) {
      case StampShape.petal:
        final path = Path()
          ..moveTo(0, radius)
          ..quadraticBezierTo(radius * 0.72, 0, 0, -radius)
          ..quadraticBezierTo(-radius * 0.72, 0, 0, radius)
          ..close();
        canvas.drawPath(path, fillPaint);
        break;
      case StampShape.paisley:
        final path = Path()
          ..moveTo(0, -radius)
          ..cubicTo(radius * 0.55, -radius * 0.9, radius * 0.8, 0,
              radius * 0.35, radius * 0.75)
          ..cubicTo(0, radius * 1.05, -radius * 0.75, radius * 0.7,
              -radius * 0.45, -radius * 0.1)
          ..cubicTo(-radius * 0.3, -radius * 0.55, -radius * 0.15,
              -radius * 0.8, 0, -radius)
          ..close();
        canvas.drawPath(path, strokePaint);
        canvas.drawCircle(Offset(0, radius * 0.25), radius * 0.18, fillPaint);
        break;
      case StampShape.diamond:
        final path = Path()
          ..moveTo(0, -radius)
          ..lineTo(radius * 0.72, 0)
          ..lineTo(0, radius)
          ..lineTo(-radius * 0.72, 0)
          ..close();
        canvas.drawPath(path, fillPaint);
        break;
      case StampShape.triangle:
        final path = Path()
          ..moveTo(0, -radius * 0.95)
          ..lineTo(radius * 0.82, radius * 0.72)
          ..lineTo(-radius * 0.82, radius * 0.72)
          ..close();
        canvas.drawPath(path, fillPaint);
        break;
      case StampShape.bindu:
        canvas.drawCircle(Offset.zero, radius * 0.42, fillPaint);
        canvas.drawCircle(Offset.zero, radius * 0.78, strokePaint);
        break;
      case StampShape.spiral:
        final path = Path();
        for (int t = 0; t <= 42; t++) {
          final theta = t * 0.28;
          final rr = (t / 42.0) * radius;
          final px = math.cos(theta) * rr;
          final py = math.sin(theta) * rr;
          if (t == 0) {
            path.moveTo(px, py);
          } else {
            path.lineTo(px, py);
          }
        }
        canvas.drawPath(path, strokePaint);
        break;
      case StampShape.diya:
        final bowl = Path()
          ..moveTo(-radius * 0.85, 0)
          ..quadraticBezierTo(0, radius * 0.95, radius * 0.85, 0)
          ..close();
        final flame = Path()
          ..moveTo(0, -radius * 0.1)
          ..quadraticBezierTo(radius * 0.34, -radius * 0.52, 0, -radius * 0.95)
          ..quadraticBezierTo(-radius * 0.34, -radius * 0.52, 0, -radius * 0.1)
          ..close();
        canvas.drawPath(bowl, fillPaint);
        canvas.drawPath(flame, strokePaint);
        break;
      case StampShape.star:
        final path = Path();
        for (int i = 0; i < 16; i++) {
          final rr = i.isEven ? radius : radius * 0.42;
          final a = (i * math.pi) / 8 - math.pi / 2;
          final pt = Offset(math.cos(a) * rr, math.sin(a) * rr);
          if (i == 0) {
            path.moveTo(pt.dx, pt.dy);
          } else {
            path.lineTo(pt.dx, pt.dy);
          }
        }
        path.close();
        canvas.drawPath(path, fillPaint);
        break;
      case StampShape.peacock:
        final body = Path()
          ..moveTo(0, radius * 0.8)
          ..quadraticBezierTo(radius * 0.8, 0, 0, -radius * 0.9)
          ..quadraticBezierTo(-radius * 0.8, 0, 0, radius * 0.8)
          ..close();
        canvas.drawPath(body, strokePaint);
        canvas.drawCircle(Offset(0, -radius * 0.2), radius * 0.24, fillPaint);
        break;
      case StampShape.kasuti:
        canvas.drawRect(
          Rect.fromCenter(
              center: Offset.zero, width: radius * 1.1, height: radius * 0.36),
          fillPaint,
        );
        canvas.drawRect(
          Rect.fromCenter(
              center: Offset.zero, width: radius * 0.36, height: radius * 1.1),
          fillPaint,
        );
        break;
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant StudioCanvasPainter oldDelegate) =>
      oldDelegate.elements != elements ||
      oldDelegate.activeElement != activeElement ||
      oldDelegate.selectedElementId != selectedElementId ||
      oldDelegate.backgroundColor != backgroundColor ||
      oldDelegate.template != template ||
      oldDelegate.showGuides != showGuides ||
      oldDelegate.patternScale != patternScale ||
      oldDelegate.globalRotationDeg != globalRotationDeg;
}
