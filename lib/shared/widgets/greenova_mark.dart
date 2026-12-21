// Marque Greenova : une pousse qui sort d'un champ labouré, devant un soleil levant.
//
// Ce même dessin sert :
//  • dans l'application (GreenovaLogo, écran de démarrage),
//  • à générer les icônes Android / web (tool/generate_app_icons_test.dart).

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Style de rendu de la marque.
enum MarkStyle {
  /// Couleurs complètes.
  color,

  /// Silhouette d'une seule couleur (icônes à thème d'Android 13+).
  monochrome,
}

/// Dessine la marque centrée dans un cercle de rayon [scale] × min(largeur, hauteur) / 2.
class GreenovaMarkPainter extends CustomPainter {
  const GreenovaMarkPainter({
    this.style = MarkStyle.color,
    this.scale = 1,
    this.background = false,
    this.cornerRadius = 0.23,
    this.monoColor = Colors.white,
  });

  final MarkStyle style;

  /// Taille de la marque par rapport à la zone disponible (1 = remplit le cercle inscrit).
  final double scale;

  /// Dessine le fond vert forêt (carré arrondi) derrière la marque.
  final bool background;

  /// Arrondi du fond, en fraction du côté.
  final double cornerRadius;
  final Color monoColor;

  static const _sun = GreenovaColors.wheat;
  static const _sunLight = Color(0xFFF2C766);
  static const _field = GreenovaColors.leaf;
  static const _fieldDark = Color(0xFF3B5F25);
  static const _furrow = GreenovaColors.sprout;
  static const _stem = GreenovaColors.cream;
  static const _leafLight = GreenovaColors.sprout;
  static const _leafDark = Color(0xFF6E9A3C);

  @override
  void paint(Canvas canvas, Size size) {
    final side = math.min(size.width, size.height);
    final center = size.center(Offset.zero);

    if (background) {
      final rect = Rect.fromCenter(center: center, width: side, height: side);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(side * cornerRadius)),
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(0, -0.25),
            radius: 0.95,
            colors: [Color(0xFF2D5A3C), GreenovaColors.forest, GreenovaColors.forestDeep],
            stops: [0, 0.55, 1],
          ).createShader(rect),
      );
    }

    // Repère : cercle unité centré, y vers le bas.
    final r = side / 2 * scale;
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..scale(r);

    if (style == MarkStyle.monochrome) {
      _paintMonochrome(canvas);
    } else {
      _paintColor(canvas);
    }
    canvas.restore();
  }

  // Champ : lentille en bas du cercle, bord supérieur légèrement bombé.
  Path _fieldPath() => Path()
    ..moveTo(-1.2, 0.42)
    ..quadraticBezierTo(0, 0.12, 1.2, 0.42)
    ..lineTo(1.2, 1.2)
    ..lineTo(-1.2, 1.2)
    ..close();

  Path _circle() => Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: 1));

  /// Feuille en amande de [from] vers [to], largeur relative [width].
  Path _leaf(Offset from, Offset to, double width, {double bend = 0}) {
    final d = to - from;
    final n = Offset(-d.dy, d.dx) * width;
    final mid = from + d * 0.5 + n * bend;
    return Path()
      ..moveTo(from.dx, from.dy)
      ..quadraticBezierTo((mid + n).dx, (mid + n).dy, to.dx, to.dy)
      ..quadraticBezierTo((mid - n).dx, (mid - n).dy, from.dx, from.dy)
      ..close();
  }

  Path _stemPath() => Path()
    ..moveTo(0.0, 0.44)
    ..cubicTo(0.03, 0.25, -0.06, 0.02, 0.03, -0.20);

  static const _leftFrom = Offset(-0.01, 0.06);
  static const _leftTo = Offset(-0.56, -0.36);
  static const _rightFrom = Offset(0.03, -0.18);
  static const _rightTo = Offset(0.56, -0.70);

  void _paintColor(Canvas canvas) {
    final circle = _circle();

    // Soleil levant
    const sunCenter = Offset(0, -0.12);
    const sunRadius = 0.6;
    canvas.drawCircle(
      sunCenter,
      sunRadius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.2, -0.4),
          colors: [_sunLight, _sun],
        ).createShader(Rect.fromCircle(center: sunCenter, radius: sunRadius)),
    );

    // Champ + sillons (dans le cercle)
    canvas
      ..save()
      ..clipPath(circle);
    final field = _fieldPath();
    canvas
      ..drawPath(
        field,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_field, _fieldDark],
          ).createShader(const Rect.fromLTRB(-1, 0.2, 1, 1)),
      )
      ..clipPath(field);
    final furrow = Paint()
      ..color = _furrow.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.035
      ..strokeCap = StrokeCap.round;
    const vanishing = Offset(0, 0.05);
    for (var i = -4; i <= 4; i++) {
      if (i == 0) continue; // la tige occupe le sillon central
      canvas.drawLine(vanishing, Offset(i * 0.42, 1.25), furrow);
    }
    canvas.restore();

    // Tige
    canvas.drawPath(
      _stemPath(),
      Paint()
        ..color = _stem
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.085
        ..strokeCap = StrokeCap.round,
    );

    // Feuilles + nervures
    final vein = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.028
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawPath(_leaf(_leftFrom, _leftTo, 0.42, bend: 0.12), Paint()..color = _leafLight)
      ..drawLine(_leftFrom, _leftFrom + (_leftTo - _leftFrom) * 0.78, vein..color = _leafDark.withValues(alpha: 0.7))
      ..drawPath(_leaf(_rightFrom, _rightTo, 0.40, bend: -0.12), Paint()..color = _leafDark)
      ..drawLine(_rightFrom, _rightFrom + (_rightTo - _rightFrom) * 0.78, vein..color = _leafLight.withValues(alpha: 0.75));
  }

  void _paintMonochrome(Canvas canvas) {
    final fill = Paint()..color = monoColor;
    final stroke = Paint()
      ..color = monoColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final leftLeaf = _leaf(_leftFrom, _leftTo, 0.42, bend: 0.12);
    final rightLeaf = _leaf(_rightFrom, _rightTo, 0.40, bend: -0.12);

    // Soleil en anneau, champ plein, pousse pleine : lisible en une couleur.
    // Un liseré vide sépare les feuilles de l'anneau.
    canvas
      ..saveLayer(const Rect.fromLTRB(-1.2, -1.2, 1.2, 1.2), Paint())
      ..drawCircle(const Offset(0, -0.12), 0.56, stroke..strokeWidth = 0.08);
    final gap = Paint()
      ..blendMode = BlendMode.clear
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.16
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(leftLeaf, gap)
      ..drawPath(rightLeaf, gap)
      ..restore();
    canvas
      ..save()
      ..clipPath(_circle())
      ..drawPath(_fieldPath().shift(const Offset(0, 0.12)), fill)
      ..restore()
      ..drawPath(_stemPath(), stroke..strokeWidth = 0.1)
      ..drawPath(leftLeaf, fill)
      ..drawPath(rightLeaf, fill);
  }

  @override
  bool shouldRepaint(covariant GreenovaMarkPainter old) =>
      old.style != style || old.scale != scale || old.background != background || old.monoColor != monoColor;
}

/// Icône de l'application (fond vert + marque), à toutes les tailles.
class GreenovaAppIcon extends StatelessWidget {
  const GreenovaAppIcon({super.key, this.size = 48});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: const CustomPaint(painter: GreenovaMarkPainter(background: true, scale: 0.78)),
    );
  }
}
