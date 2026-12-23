import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/motif.dart';

/// Custom geometric lotus + kolam vector logo for Motifly Designer.
class MotiflyLogoPainter extends CustomPainter {
  final Color primaryColor;
  final Color goldColor;
  final Color accentColor;

  const MotiflyLogoPainter({
    this.primaryColor = AppColors.terracotta,
    this.goldColor = AppColors.gold,
    this.accentColor = AppColors.cream,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = math.min(size.width, size.height) * 0.44;

    final ringPaint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.08;
    canvas.drawCircle(center, r, ringPaint);

    final dotPaint = Paint()..color = goldColor;
    for (int i = 0; i < 12; i++) {
      final a = (i * 2 * math.pi) / 12;
      final p = Offset(
        center.dx + math.cos(a) * r * 0.87,
        center.dy + math.sin(a) * r * 0.87,
      );
      canvas.drawCircle(p, r * 0.045, dotPaint);
    }

    final petalFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;
    final petalStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.04;

    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate((i * 2 * math.pi) / 8);
      final path = Path()
        ..moveTo(0, -r * 0.16)
        ..quadraticBezierTo(r * 0.24, -r * 0.42, 0, -r * 0.72)
        ..quadraticBezierTo(-r * 0.24, -r * 0.42, 0, -r * 0.16)
        ..close();
      canvas.drawPath(path, petalFill);
      canvas.drawPath(path, petalStroke);
      canvas.restore();
    }

    canvas.drawCircle(center, r * 0.2, Paint()..color = goldColor);
    canvas.drawCircle(center, r * 0.1, Paint()..color = accentColor);
  }

  @override
  bool shouldRepaint(covariant MotiflyLogoPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.goldColor != goldColor ||
      oldDelegate.accentColor != accentColor;
}

/// Renders authentic vector cultural motifs for every entry in MotifCatalog.
class MotifArtworkPainter extends CustomPainter {
  final MotifArtworkType type;
  final List<Color> palette;
  final Color backgroundColor;

  const MotifArtworkPainter({
    required this.type,
    required this.palette,
    required this.backgroundColor,
  });

  Color _c(int index, [Color fallback = Colors.white]) {
    if (palette.isEmpty) return fallback;
    return palette[index % palette.length];
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = backgroundColor);
    final c = Offset(size.width / 2, size.height / 2);
    final r = math.min(size.width, size.height) * 0.42;

    switch (type) {
      case MotifArtworkType.sikkuKolam:
        _paintSikkuKolam(canvas, c, r);
        break;
      case MotifArtworkType.pulliLotusKolam:
        _paintPulliLotusKolam(canvas, c, r);
        break;
      case MotifArtworkType.athapookkalam:
        _paintAthapookkalam(canvas, c, r);
        break;
      case MotifArtworkType.kasavuBorder:
        _paintKasavuBorder(canvas, c, r);
        break;
      case MotifArtworkType.chittaraMotif:
        _paintChittaraMotif(canvas, c, r);
        break;
      case MotifArtworkType.kasutiGopura:
        _paintKasutiGopura(canvas, c, r);
        break;
      case MotifArtworkType.mugguluChariot:
        _paintMugguluChariot(canvas, c, r);
        break;
      case MotifArtworkType.kalamkariBoteh:
        _paintKalamkariBoteh(canvas, c, r);
        break;
      case MotifArtworkType.mandanaPeacock:
        _paintMandanaPeacock(canvas, c, r);
        break;
      case MotifArtworkType.jaipurBlockPrint:
        _paintJaipurBlockPrint(canvas, c, r);
        break;
      case MotifArtworkType.patolaNavratna:
        _paintPatolaNavratna(canvas, c, r);
        break;
      case MotifArtworkType.lippanMandala:
        _paintLippanMandala(canvas, c, r);
        break;
      case MotifArtworkType.diwaliRangoli:
        _paintDiwaliRangoli(canvas, c, r);
        break;
      case MotifArtworkType.alponaRangoli:
        _paintAlponaRangoli(canvas, c, r);
        break;
      case MotifArtworkType.kashmiriPaisley:
        _paintKashmiriPaisley(canvas, c, r);
        break;
      case MotifArtworkType.sacredLotusMandala:
        _paintSacredLotusMandala(canvas, c, r);
        break;
      case MotifArtworkType.kalachakraMandala:
        _paintKalachakraMandala(canvas, c, r);
        break;
      case MotifArtworkType.warliTarpaDance:
        _paintWarliTarpa(canvas, c, r);
        break;
      case MotifArtworkType.warliSacredTree:
        _paintWarliTree(canvas, c, r);
        break;
      case MotifArtworkType.madhubaniFishPair:
        _paintMadhubaniFish(canvas, c, r);
        break;
      case MotifArtworkType.madhubaniSunFace:
        _paintMadhubaniSun(canvas, c, r);
        break;
      case MotifArtworkType.gondTreeOfLife:
        _paintGondTree(canvas, c, r);
        break;
      case MotifArtworkType.aipanChowki:
        _paintAipanChowki(canvas, c, r);
        break;
      case MotifArtworkType.islamicStar:
        _paintIslamicStar(canvas, c, r);
        break;
    }
  }

  void _paintSikkuKolam(Canvas canvas, Offset c, double r) {
    final white = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.065
      ..strokeCap = StrokeCap.round;
    final dotPaint = Paint()..color = _c(2, AppColors.gold);

    final step = r * 0.34;
    for (int gx = -2; gx <= 2; gx++) {
      for (int gy = -2; gy <= 2; gy++) {
        if (gx.abs() + gy.abs() <= 2) {
          canvas.drawCircle(
            Offset(c.dx + gx * step, c.dy + gy * step),
            r * 0.04,
            dotPaint,
          );
        }
      }
    }

    for (int i = 0; i < 4; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate((i * math.pi) / 2);
      final loop = Path()
        ..moveTo(0, -step * 2.45)
        ..cubicTo(step * 1.4, -step * 2.45, step * 1.4, -step * 0.65, 0,
            -step * 0.65)
        ..cubicTo(-step * 1.4, -step * 0.65, -step * 1.4, -step * 2.45, 0,
            -step * 2.45);
      canvas.drawPath(loop, white);
      canvas.restore();
    }

    final outer = Path();
    for (int i = 0; i < 4; i++) {
      final a1 = i * math.pi / 2;
      final a2 = (i + 1) * math.pi / 2;
      final p1 = Offset(c.dx + math.cos(a1) * r * 0.92,
          c.dy + math.sin(a1) * r * 0.92);
      final ctrl = Offset(c.dx + math.cos((a1 + a2) / 2) * r * 0.45,
          c.dy + math.sin((a1 + a2) / 2) * r * 0.45);
      final p2 = Offset(c.dx + math.cos(a2) * r * 0.92,
          c.dy + math.sin(a2) * r * 0.92);
      if (i == 0) outer.moveTo(p1.dx, p1.dy);
      outer.quadraticBezierTo(ctrl.dx, ctrl.dy, p2.dx, p2.dy);
    }
    canvas.drawPath(outer, white);
  }

  void _paintPulliLotusKolam(Canvas canvas, Offset c, double r) {
    final line = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.055;
    final kaavi = Paint()
      ..color = _c(2, AppColors.gold)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045;

    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 4);
      final petal = Path()
        ..moveTo(0, -r * 0.15)
        ..quadraticBezierTo(r * 0.25, -r * 0.55, 0, -r * 0.92)
        ..quadraticBezierTo(-r * 0.25, -r * 0.55, 0, -r * 0.15);
      canvas.drawPath(petal, line);
      canvas.drawCircle(Offset(0, -r * 0.55), r * 0.04,
          Paint()..color = _c(2, AppColors.gold));
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.98, kaavi);
    canvas.drawCircle(c, r * 0.16, Paint()..color = _c(2, AppColors.gold));
  }

  void _paintAthapookkalam(Canvas canvas, Offset c, double r) {
    // 3 concentric floral petal rings
    final ringRadii = [0.96, 0.72, 0.46];
    for (int ring = 0; ring < 3; ring++) {
      final rad = r * ringRadii[ring];
      final count = ring == 0 ? 12 : 8;
      for (int i = 0; i < count; i++) {
        final a1 = (i * 2 * math.pi) / count;
        final a2 = ((i + 1) * 2 * math.pi) / count;
        final path = Path()
          ..moveTo(c.dx, c.dy)
          ..arcTo(
            Rect.fromCircle(center: c, radius: rad),
            a1,
            a2 - a1,
            false,
          )
          ..close();
        final color = _c((ring + i) % palette.length);
        canvas.drawPath(path, Paint()..color = color);
        canvas.drawPath(
          path,
          Paint()
            ..color = Colors.black.withValues(alpha: 0.15)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2,
        );
      }
    }
    canvas.drawCircle(c, r * 0.2, Paint()..color = _c(3));
    canvas.drawCircle(c, r * 0.1, Paint()..color = _c(0));
  }

  void _paintKasavuBorder(Canvas canvas, Offset c, double r) {
    final gold = Paint()..color = _c(0);
    final maroon = Paint()..color = _c(1);
    final green = Paint()..color = _c(2);

    // Parallel Zari bands
    canvas.drawRect(
      Rect.fromCenter(
          center: Offset(c.dx, c.dy - r * 0.35), width: r * 2.0, height: r * 0.16),
      gold,
    );
    canvas.drawRect(
      Rect.fromCenter(
          center: Offset(c.dx, c.dy + r * 0.35), width: r * 2.0, height: r * 0.16),
      gold,
    );
    canvas.drawRect(
      Rect.fromCenter(center: c, width: r * 2.0, height: r * 0.08),
      maroon,
    );

    // Temple rekku peaks along top & bottom
    for (int i = -3; i <= 3; i++) {
      final x = c.dx + i * r * 0.26;
      final topPeak = Path()
        ..moveTo(x - r * 0.11, c.dy - r * 0.43)
        ..lineTo(x, c.dy - r * 0.68)
        ..lineTo(x + r * 0.11, c.dy - r * 0.43)
        ..close();
      final botPeak = Path()
        ..moveTo(x - r * 0.11, c.dy + r * 0.43)
        ..lineTo(x, c.dy + r * 0.68)
        ..lineTo(x + r * 0.11, c.dy + r * 0.43)
        ..close();
      canvas.drawPath(topPeak, i.isEven ? gold : maroon);
      canvas.drawPath(botPeak, i.isEven ? gold : green);
    }
  }

  void _paintChittaraMotif(Canvas canvas, Offset c, double r) {
    final chalk = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045;
    final dot = Paint()..color = _c(1);

    canvas.drawRect(
      Rect.fromCenter(center: c, width: r * 1.85, height: r * 1.85),
      chalk,
    );
    canvas.drawRect(
      Rect.fromCenter(center: c, width: r * 1.55, height: r * 1.55),
      chalk,
    );

    // Diagonal diamond lattice
    final d = r * 0.72;
    for (int i = -2; i <= 2; i++) {
      final shift = i * r * 0.28;
      canvas.drawLine(
        Offset(c.dx - d + shift.abs() * 0.4, c.dy + shift),
        Offset(c.dx + shift, c.dy - d + shift.abs() * 0.4),
        chalk,
      );
      canvas.drawLine(
        Offset(c.dx - d + shift.abs() * 0.4, c.dy - shift),
        Offset(c.dx + shift, c.dy + d - shift.abs() * 0.4),
        chalk,
      );
    }
    canvas.drawCircle(c, r * 0.1, dot);
  }

  void _paintKasutiGopura(Canvas canvas, Offset c, double r) {
    final maroon = Paint()..color = _c(0);
    final gold = Paint()..color = _c(1);
    final blue = Paint()..color = _c(2);

    // 4-way stepped Kasuti temple spires
    for (int rot = 0; rot < 4; rot++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(rot * math.pi / 2);
      for (int tier = 0; tier < 5; tier++) {
        final w = r * (0.68 - tier * 0.12);
        final y = -r * (0.28 + tier * 0.12);
        canvas.drawRect(
          Rect.fromCenter(center: Offset(0, y), width: w, height: r * 0.08),
          tier.isEven ? maroon : blue,
        );
      }
      canvas.drawCircle(Offset(0, -r * 0.88), r * 0.045, gold);
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.14, gold);
  }

  void _paintMugguluChariot(Canvas canvas, Offset c, double r) {
    final white = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.05;
    final gold = Paint()..color = _c(1);

    // 8-spoke solar wheel
    canvas.drawCircle(c, r * 0.56, white);
    for (int i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      canvas.drawLine(
        c,
        Offset(c.dx + math.cos(a) * r * 0.56, c.dy + math.sin(a) * r * 0.56),
        white,
      );
      canvas.drawCircle(
        Offset(c.dx + math.cos(a) * r * 0.86, c.dy + math.sin(a) * r * 0.86),
        r * 0.07,
        gold,
      );
    }
    // Rotated diamond frame
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(math.pi / 4);
    canvas.drawRect(
      Rect.fromCenter(center: Offset.zero, width: r * 1.32, height: r * 1.32),
      white,
    );
    canvas.restore();
    canvas.drawCircle(c, r * 0.13, gold);
  }

  void _paintMandanaPeacock(Canvas canvas, Offset c, double r) {
    final white = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.05;
    final gold = Paint()..color = _c(1);

    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 4);
      final feather = Path()
        ..moveTo(0, -r * 0.2)
        ..quadraticBezierTo(r * 0.24, -r * 0.55, 0, -r * 0.88)
        ..quadraticBezierTo(-r * 0.24, -r * 0.55, 0, -r * 0.2);
      canvas.drawPath(feather, white);
      canvas.drawCircle(Offset(0, -r * 0.68), r * 0.055, gold);
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.96, white..strokeWidth = r * 0.035);
    canvas.drawCircle(c, r * 0.16, gold);
  }

  void _paintJaipurBlockPrint(Canvas canvas, Offset c, double r) {
    final maroon = Paint()..color = _c(0);
    final green = Paint()
      ..color = _c(1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.055;
    final indigo = Paint()..color = _c(2);

    // Pointed Mughal arch frame
    final arch = Path()
      ..moveTo(c.dx - r * 0.72, c.dy + r * 0.85)
      ..lineTo(c.dx - r * 0.72, c.dy - r * 0.25)
      ..quadraticBezierTo(c.dx - r * 0.5, c.dy - r * 0.8, c.dx, c.dy - r * 0.9)
      ..quadraticBezierTo(
          c.dx + r * 0.5, c.dy - r * 0.8, c.dx + r * 0.72, c.dy - r * 0.25)
      ..lineTo(c.dx + r * 0.72, c.dy + r * 0.85);
    canvas.drawPath(arch, green);

    // Central stem & blooming rosettes
    canvas.drawLine(
      Offset(c.dx, c.dy + r * 0.72),
      Offset(c.dx, c.dy - r * 0.52),
      green,
    );
    final blooms = [
      Offset(c.dx, c.dy - r * 0.48),
      Offset(c.dx - r * 0.32, c.dy - r * 0.08),
      Offset(c.dx + r * 0.32, c.dy - r * 0.08),
    ];
    for (final b in blooms) {
      for (int i = 0; i < 6; i++) {
        final a = i * math.pi / 3;
        canvas.drawCircle(
          Offset(b.dx + math.cos(a) * r * 0.12, b.dy + math.sin(a) * r * 0.12),
          r * 0.065,
          maroon,
        );
      }
      canvas.drawCircle(b, r * 0.06, indigo);
    }
  }

  void _paintPatolaNavratna(Canvas canvas, Offset c, double r) {
    final red = Paint()..color = _c(0);
    final green = Paint()..color = _c(1);
    final gold = Paint()..color = _c(2);
    final white = Paint()
      ..color = _c(3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.04;

    canvas.drawRect(
      Rect.fromCenter(center: c, width: r * 1.85, height: r * 1.85),
      white,
    );

    final step = r * 0.52;
    int idx = 0;
    for (int gx = -1; gx <= 1; gx++) {
      for (int gy = -1; gy <= 1; gy++) {
        final p = Offset(c.dx + gx * step, c.dy + gy * step);
        canvas.save();
        canvas.translate(p.dx, p.dy);
        canvas.rotate(math.pi / 4);
        final col = idx.isEven ? red : green;
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: r * 0.34, height: r * 0.34),
          col,
        );
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: r * 0.34, height: r * 0.34),
          white..strokeWidth = r * 0.025,
        );
        canvas.drawCircle(Offset.zero, r * 0.06, gold);
        canvas.restore();
        idx++;
      }
    }
  }

  void _paintLippanMandala(Canvas canvas, Offset c, double r) {
    final clayWhite = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.055;
    final mirror = Paint()..color = _c(1);
    final ochre = Paint()..color = _c(2);

    canvas.drawCircle(c, r * 0.94, clayWhite);
    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 4);
      canvas.drawLine(Offset(0, -r * 0.22), Offset(0, -r * 0.88), clayWhite);
      canvas.drawCircle(Offset(0, -r * 0.62), r * 0.085, mirror);
      canvas.drawCircle(Offset(0, -r * 0.62), r * 0.085, clayWhite..strokeWidth = 2);
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.22, mirror);
    canvas.drawCircle(c, r * 0.22, clayWhite);
    canvas.drawCircle(c, r * 0.08, ochre);
  }

  void _paintDiwaliRangoli(Canvas canvas, Offset c, double r) {
    canvas.drawCircle(c, r * 0.95, Paint()..color = _c(2).withValues(alpha: 0.2));
    canvas.drawCircle(
      c,
      r * 0.95,
      Paint()
        ..color = _c(2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.05,
    );

    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 4);
      final fillColor = i.isEven ? _c(0) : _c(3);
      final path = Path()
        ..moveTo(0, -r * 0.2)
        ..cubicTo(r * 0.34, -r * 0.45, r * 0.26, -r * 0.85, 0, -r * 0.9)
        ..cubicTo(-r * 0.26, -r * 0.85, -r * 0.34, -r * 0.45, 0, -r * 0.2);
      canvas.drawPath(path, Paint()..color = fillColor);
      canvas.drawPath(
        path,
        Paint()
          ..color = _c(1)
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 0.035,
      );
      canvas.drawCircle(
          Offset(0, -r * 0.72), r * 0.06, Paint()..color = _c(1));
      canvas.restore();
    }

    canvas.drawCircle(c, r * 0.24, Paint()..color = _c(1));
    canvas.drawCircle(c, r * 0.12, Paint()..color = _c(2));
  }

  void _paintAlponaRangoli(Canvas canvas, Offset c, double r) {
    final white = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.055
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 6; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 3);
      final spiral = Path()
        ..moveTo(0, -r * 0.22)
        ..quadraticBezierTo(r * 0.32, -r * 0.35, r * 0.2, -r * 0.7)
        ..quadraticBezierTo(r * 0.05, -r * 0.92, -r * 0.15, -r * 0.78);
      canvas.drawPath(spiral, white);
      canvas.drawCircle(
          Offset(0, -r * 0.95), r * 0.04, Paint()..color = _c(2));
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.2, white);
    canvas.drawCircle(c, r * 0.07, Paint()..color = _c(2));
  }

  void _paintKashmiriPaisley(Canvas canvas, Offset c, double r) {
    final outer = Path()
      ..moveTo(c.dx, c.dy - r * 0.88)
      ..cubicTo(c.dx + r * 0.4, c.dy - r * 0.95, c.dx + r * 0.72,
          c.dy - r * 0.35, c.dx + r * 0.46, c.dy + r * 0.38)
      ..cubicTo(c.dx + r * 0.22, c.dy + r * 0.95, c.dx - r * 0.65,
          c.dy + r * 0.85, c.dx - r * 0.48, c.dy + r * 0.1)
      ..cubicTo(c.dx - r * 0.34, c.dy - r * 0.45, c.dx - r * 0.2,
          c.dy - r * 0.7, c.dx, c.dy - r * 0.88)
      ..close();

    canvas.drawPath(outer, Paint()..color = _c(0).withValues(alpha: 0.14));
    canvas.drawPath(
      outer,
      Paint()
        ..color = _c(0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.065,
    );

    canvas.save();
    canvas.translate(c.dx, c.dy + r * 0.15);
    canvas.scale(0.62);
    final inner = Path()
      ..moveTo(0, -r * 0.88)
      ..cubicTo(r * 0.4, -r * 0.95, r * 0.72, -r * 0.35, r * 0.46, r * 0.38)
      ..cubicTo(
          r * 0.22, r * 0.95, -r * 0.65, r * 0.85, -r * 0.48, r * 0.1)
      ..cubicTo(-r * 0.34, -r * 0.45, -r * 0.2, -r * 0.7, 0, -r * 0.88);
    canvas.drawPath(
      inner,
      Paint()
        ..color = _c(1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.07,
    );
    canvas.restore();

    for (int i = 0; i < 6; i++) {
      final a = i * math.pi / 3;
      canvas.drawCircle(
        Offset(c.dx + math.cos(a) * r * 0.14,
            c.dy + r * 0.22 + math.sin(a) * r * 0.14),
        r * 0.065,
        Paint()..color = _c(2),
      );
    }
    canvas.drawCircle(Offset(c.dx, c.dy + r * 0.22), r * 0.07,
        Paint()..color = _c(0));
  }

  void _paintKalamkariBoteh(Canvas canvas, Offset c, double r) {
    for (final sign in [-1.0, 1.0]) {
      canvas.save();
      canvas.translate(c.dx + sign * r * 0.28, c.dy);
      canvas.scale(sign * 0.6, 0.75);
      final p = Path()
        ..moveTo(0, -r * 0.8)
        ..cubicTo(r * 0.45, -r * 0.8, r * 0.65, -r * 0.1, r * 0.35, r * 0.55)
        ..cubicTo(r * 0.1, r * 0.9, -r * 0.45, r * 0.75, -r * 0.35, r * 0.1)
        ..cubicTo(-r * 0.25, -r * 0.35, -r * 0.15, -r * 0.65, 0, -r * 0.8);
      canvas.drawPath(p, Paint()..color = _c(0).withValues(alpha: 0.15));
      canvas.drawPath(
        p,
        Paint()
          ..color = _c(0)
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 0.07,
      );
      canvas.drawCircle(
          Offset(r * 0.06, r * 0.2), r * 0.14, Paint()..color = _c(1));
      canvas.restore();
    }
    canvas.drawCircle(
        Offset(c.dx, c.dy - r * 0.55), r * 0.1, Paint()..color = _c(2));
  }

  void _paintSacredLotusMandala(Canvas canvas, Offset c, double r) {
    final goldStroke = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.04;

    canvas.drawCircle(c, r * 0.96, goldStroke);
    canvas.drawCircle(c, r * 0.84, goldStroke);

    for (int i = 0; i < 12; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * 2 * math.pi / 12);
      final outerPetal = Path()
        ..moveTo(0, -r * 0.35)
        ..quadraticBezierTo(r * 0.18, -r * 0.62, 0, -r * 0.84)
        ..quadraticBezierTo(-r * 0.18, -r * 0.62, 0, -r * 0.35);
      canvas.drawPath(
        outerPetal,
        Paint()..color = (i.isEven ? _c(1) : _c(2)).withValues(alpha: 0.88),
      );
      canvas.drawPath(outerPetal, goldStroke);

      final innerPetal = Path()
        ..moveTo(0, -r * 0.12)
        ..quadraticBezierTo(r * 0.11, -r * 0.26, 0, -r * 0.4)
        ..quadraticBezierTo(-r * 0.11, -r * 0.26, 0, -r * 0.12);
      canvas.drawPath(innerPetal, Paint()..color = _c(3));
      canvas.drawCircle(Offset(0, -r * 0.9), r * 0.028, Paint()..color = _c(0));
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.14, Paint()..color = _c(0));
  }

  void _paintKalachakraMandala(Canvas canvas, Offset c, double r) {
    final gold = Paint()
      ..color = _c(1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045;

    canvas.drawCircle(c, r * 0.94, gold);
    final sq = Rect.fromCenter(center: c, width: r * 1.15, height: r * 1.15);
    canvas.drawRect(sq, Paint()..color = _c(0).withValues(alpha: 0.45));
    canvas.drawRect(sq, gold);

    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 4);
      canvas.drawLine(Offset.zero, Offset(0, -r * 0.56), gold);
      canvas.drawCircle(
          Offset(0, -r * 0.46), r * 0.05, Paint()..color = _c(2));
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.16, Paint()..color = _c(1));
  }

  void _paintWarliTarpa(Canvas canvas, Offset c, double r) {
    final chalk = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = _c(0);

    canvas.drawCircle(c, r * 0.96, chalk..strokeWidth = r * 0.03);

    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 4);
      final y = -r * 0.62;
      canvas.drawCircle(Offset(0, y - r * 0.14), r * 0.05, fill);
      final upper = Path()
        ..moveTo(-r * 0.08, y - r * 0.08)
        ..lineTo(r * 0.08, y - r * 0.08)
        ..lineTo(0, y + r * 0.03)
        ..close();
      final lower = Path()
        ..moveTo(0, y + r * 0.03)
        ..lineTo(-r * 0.09, y + r * 0.16)
        ..lineTo(r * 0.09, y + r * 0.16)
        ..close();
      canvas.drawPath(upper, fill);
      canvas.drawPath(lower, fill);
      canvas.drawLine(Offset(-r * 0.14, y - r * 0.04),
          Offset(r * 0.14, y - r * 0.04), chalk);
      canvas.restore();
    }
    canvas.drawCircle(c, r * 0.16, fill);
    canvas.drawCircle(c, r * 0.24, chalk);
  }

  void _paintWarliTree(Canvas canvas, Offset c, double r) {
    final chalk = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.05
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = _c(0);

    final box = Rect.fromCenter(center: c, width: r * 1.85, height: r * 1.85);
    canvas.drawRect(box, chalk..strokeWidth = r * 0.04);

    canvas.drawLine(
        Offset(c.dx, c.dy + r * 0.72), Offset(c.dx, c.dy - r * 0.52), chalk);
    for (int i = 0; i < 3; i++) {
      final y = c.dy + r * 0.25 - i * r * 0.28;
      final span = r * (0.55 - i * 0.12);
      canvas.drawLine(Offset(c.dx, y), Offset(c.dx - span, y - r * 0.22), chalk);
      canvas.drawLine(Offset(c.dx, y), Offset(c.dx + span, y - r * 0.22), chalk);
      canvas.drawCircle(Offset(c.dx - span, y - r * 0.25), r * 0.06, fill);
      canvas.drawCircle(Offset(c.dx + span, y - r * 0.25), r * 0.06, fill);
    }
    canvas.drawCircle(Offset(c.dx + r * 0.58, c.dy - r * 0.58), r * 0.12, fill);
  }

  void _paintMadhubaniFish(Canvas canvas, Offset c, double r) {
    final ink = Paint()
      ..color = const Color(0xFF1F1612)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045;

    canvas.drawRect(
      Rect.fromCenter(center: c, width: r * 1.9, height: r * 1.9),
      ink,
    );
    canvas.drawRect(
      Rect.fromCenter(center: c, width: r * 1.72, height: r * 1.72),
      ink..strokeWidth = r * 0.03,
    );

    for (final idx in [0, 1]) {
      canvas.save();
      canvas.translate(c.dx, c.dy + (idx == 0 ? -r * 0.25 : r * 0.25));
      if (idx == 1) canvas.scale(-1, 1);

      final body = Path()
        ..moveTo(-r * 0.52, 0)
        ..quadraticBezierTo(0, -r * 0.34, r * 0.45, 0)
        ..quadraticBezierTo(0, r * 0.34, -r * 0.52, 0)
        ..close();
      final tail = Path()
        ..moveTo(-r * 0.48, 0)
        ..lineTo(-r * 0.72, -r * 0.2)
        ..lineTo(-r * 0.72, r * 0.2)
        ..close();

      canvas.drawPath(
        body,
        Paint()..color = idx == 0 ? _c(0) : _c(2),
      );
      canvas.drawPath(tail, Paint()..color = _c(1));
      canvas.drawPath(body, ink..strokeWidth = r * 0.045);
      canvas.drawPath(tail, ink);
      for (int s = -2; s <= 2; s++) {
        canvas.drawLine(
          Offset(s * r * 0.12, -r * 0.12),
          Offset(s * r * 0.12, r * 0.12),
          ink..strokeWidth = r * 0.025,
        );
      }
      canvas.drawCircle(
          Offset(r * 0.25, -r * 0.04), r * 0.045, Paint()..color = Colors.white);
      canvas.restore();
    }
  }

  void _paintMadhubaniSun(Canvas canvas, Offset c, double r) {
    final ink = Paint()
      ..color = const Color(0xFF1F1612)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.04;

    for (int i = 0; i < 12; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 6);
      final ray = Path()
        ..moveTo(-r * 0.13, -r * 0.42)
        ..lineTo(0, -r * 0.92)
        ..lineTo(r * 0.13, -r * 0.42)
        ..close();
      canvas.drawPath(ray, Paint()..color = i.isEven ? _c(0) : _c(1));
      canvas.drawPath(ray, ink);
      canvas.restore();
    }

    canvas.drawCircle(c, r * 0.46, Paint()..color = _c(1));
    canvas.drawCircle(c, r * 0.46, ink);
    canvas.drawCircle(c, r * 0.36, ink..strokeWidth = r * 0.03);
    canvas.drawCircle(
        Offset(c.dx - r * 0.13, c.dy - r * 0.06),
        r * 0.045,
        Paint()..color = const Color(0xFF1F1612));
    canvas.drawCircle(
        Offset(c.dx + r * 0.13, c.dy - r * 0.06),
        r * 0.045,
        Paint()..color = const Color(0xFF1F1612));
    canvas.drawCircle(
        Offset(c.dx, c.dy - r * 0.16), r * 0.04, Paint()..color = _c(2));
  }

  void _paintGondTree(Canvas canvas, Offset c, double r) {
    final trunkPaint = Paint()
      ..color = _c(3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.12
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(c.dx, c.dy + r * 0.85),
      Offset(c.dx, c.dy + r * 0.05),
      trunkPaint,
    );

    final pods = [
      Offset(c.dx, c.dy - r * 0.42),
      Offset(c.dx - r * 0.42, c.dy - r * 0.14),
      Offset(c.dx + r * 0.42, c.dy - r * 0.14),
      Offset(c.dx - r * 0.28, c.dy - r * 0.56),
      Offset(c.dx + r * 0.28, c.dy - r * 0.56),
    ];
    for (int i = 0; i < pods.length; i++) {
      final p = pods[i];
      final color = _c(i);
      canvas.drawCircle(p, r * 0.28, Paint()..color = color);
      for (int d = 0; d < 6; d++) {
        final a = d * math.pi / 3;
        canvas.drawCircle(
          Offset(p.dx + math.cos(a) * r * 0.14,
              p.dy + math.sin(a) * r * 0.14),
          r * 0.035,
          Paint()..color = Colors.white,
        );
      }
      canvas.drawCircle(p, r * 0.04, Paint()..color = _c(2));
    }
  }

  void _paintAipanChowki(Canvas canvas, Offset c, double r) {
    final white = Paint()
      ..color = _c(0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.05;

    canvas.drawRect(
        Rect.fromCenter(center: c, width: r * 1.85, height: r * 1.85), white);
    canvas.drawRect(
        Rect.fromCenter(center: c, width: r * 1.55, height: r * 1.55), white);

    for (final dir in [-1.0, 1.0]) {
      final tri = Path();
      for (int i = 0; i < 3; i++) {
        final angle = (dir * math.pi / 2) + i * (2 * math.pi / 3);
        final pt = Offset(c.dx + math.cos(angle) * r * 0.68,
            c.dy + math.sin(angle) * r * 0.68);
        if (i == 0) {
          tri.moveTo(pt.dx, pt.dy);
        } else {
          tri.lineTo(pt.dx, pt.dy);
        }
      }
      tri.close();
      canvas.drawPath(tri, white);
    }
    canvas.drawCircle(c, r * 0.09, Paint()..color = _c(0));
  }

  void _paintIslamicStar(Canvas canvas, Offset c, double r) {
    final gold = Paint()
      ..color = _c(1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.055;
    final side = r * 1.25;

    canvas.drawRect(Rect.fromCenter(center: c, width: side, height: side), gold);
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(math.pi / 4);
    canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: side, height: side), gold);
    canvas.restore();

    canvas.drawCircle(
      c,
      r * 0.25,
      Paint()
        ..color = _c(2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.04,
    );
    canvas.drawCircle(c, r * 0.09, Paint()..color = _c(1));
  }

  @override
  bool shouldRepaint(covariant MotifArtworkPainter oldDelegate) =>
      oldDelegate.type != type ||
      oldDelegate.backgroundColor != backgroundColor ||
      oldDelegate.palette != palette;
}
