// Éléments visuels partagés : paysage de champs, sillons, formes de feuille.

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Coins asymétriques en forme de feuille, motif récurrent de Greenova.
BorderRadius leafRadius([double big = 22, double small = 6]) => BorderRadius.only(
      topLeft: Radius.circular(big),
      bottomRight: Radius.circular(big),
      topRight: Radius.circular(small),
      bottomLeft: Radius.circular(small),
    );

/// Paysage peint : soleil (ou lune), collines et rangs de cultures.
class FieldLandscapePainter extends CustomPainter {
  const FieldLandscapePainter({this.night = false});

  final bool night;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ciel
    final sky = Rect.fromLTWH(0, 0, w, h);
    canvas.drawRect(
      sky,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: night
              ? const [GreenovaColors.forestDeep, Color(0xFF22402C)]
              : const [Color(0xFF2B4A33), Color(0xFF6E8B45)],
        ).createShader(sky),
    );

    // Soleil couchant / lune
    final sunCenter = Offset(w * 0.78, h * 0.36);
    final r = h * (night ? 0.10 : 0.15);
    canvas
      ..drawCircle(
        sunCenter,
        r * 2.2,
        Paint()
          ..color = GreenovaColors.wheat.withValues(alpha: night ? 0.10 : 0.22)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
      )
      ..drawCircle(
        sunCenter,
        r,
        Paint()
          ..color = night ? GreenovaColors.wheatLight : GreenovaColors.wheat,
      );

    // Colline du fond
    final back = Path()
      ..moveTo(0, h * 0.60)
      ..quadraticBezierTo(w * 0.28, h * 0.40, w * 0.58, h * 0.56)
      ..quadraticBezierTo(w * 0.82, h * 0.68, w, h * 0.52)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      back,
      Paint()
        ..color = (night ? const Color(0xFF2E5138) : GreenovaColors.sprout)
            .withValues(alpha: night ? 0.9 : 0.55),
    );

    // Colline du milieu avec rangs de cultures
    final mid = Path()
      ..moveTo(0, h * 0.76)
      ..quadraticBezierTo(w * 0.42, h * 0.56, w, h * 0.72)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      mid,
      Paint()..color = night ? const Color(0xFF26452F) : GreenovaColors.leaf,
    );
    canvas
      ..save()
      ..clipPath(mid);
    final rows = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = GreenovaColors.sprout.withValues(alpha: night ? 0.18 : 0.40);
    for (var i = 1; i <= 6; i++) {
      final dy = h * 0.035 * i;
      canvas.drawPath(
        Path()
          ..moveTo(0, h * 0.76 + dy)
          ..quadraticBezierTo(w * 0.42, h * 0.56 + dy, w, h * 0.72 + dy),
        rows,
      );
    }
    canvas.restore();

    // Champ du premier plan : sillons en perspective
    final front = Path()
      ..moveTo(0, h * 0.90)
      ..quadraticBezierTo(w * 0.5, h * 0.79, w, h * 0.88)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      front,
      Paint()..color = night ? GreenovaColors.forestDeep : GreenovaColors.forest,
    );
    canvas
      ..save()
      ..clipPath(front);
    final furrow = Paint()
      ..strokeWidth = 1.4
      ..color = GreenovaColors.wheat.withValues(alpha: night ? 0.12 : 0.28);
    final vanishing = Offset(w * 0.5, h * 0.80);
    for (var i = -8; i <= 8; i++) {
      canvas.drawLine(vanishing, Offset(w * 0.5 + i * w * 0.09, h * 1.05), furrow);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(FieldLandscapePainter oldDelegate) =>
      oldDelegate.night != night;
}

/// Bandeau illustré (paysage) avec du contenu par-dessus.
class FieldBanner extends StatelessWidget {
  const FieldBanner({
    super.key,
    required this.child,
    this.height = 180,
    this.night = false,
    this.borderRadius,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final double height;
  final bool night;
  final BorderRadius? borderRadius;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: FieldLandscapePainter(night: night)),
            Padding(padding: padding, child: child),
          ],
        ),
      ),
    );
  }
}

/// Pastille d'icône en forme de feuille.
class LeafBadge extends StatelessWidget {
  const LeafBadge({
    super.key,
    required this.icon,
    this.color = GreenovaColors.leaf,
    this.size = 44,
    this.filled = false,
  });

  final IconData icon;
  final Color color;
  final double size;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: filled ? color : color.withValues(alpha: 0.14),
        borderRadius: leafRadius(size * 0.5, size * 0.14),
      ),
      child: Icon(icon, size: size * 0.5, color: filled ? Colors.white : color),
    );
  }
}

/// Logo Greenova : pousse dans une feuille.
class GreenovaLogo extends StatelessWidget {
  const GreenovaLogo({super.key, this.size = 40, this.light = false});

  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        LeafBadge(
          icon: Icons.spa_rounded,
          size: size,
          filled: true,
          color: light ? GreenovaColors.wheat : GreenovaColors.forest,
        ),
        SizedBox(width: size * 0.28),
        Text(
          'Greenova',
          style: AppTheme.display(
            size * 0.55,
            color: light ? Colors.white : GreenovaColors.ink,
          ),
        ),
      ],
    );
  }
}

/// Fine ligne de séparation décorée d'un épi de blé.
class WheatDivider extends StatelessWidget {
  const WheatDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: GreenovaColors.line)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Icon(Icons.grass_rounded, size: 16, color: GreenovaColors.wheat),
        ),
        Expanded(child: Divider(color: GreenovaColors.line)),
      ],
    );
  }
}

/// Titre de section : petite capitale + trait de terre cuite.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 14,
            height: 3,
            decoration: BoxDecoration(
              color: GreenovaColors.terracotta,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text.toUpperCase(), style: AppTheme.overline)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
