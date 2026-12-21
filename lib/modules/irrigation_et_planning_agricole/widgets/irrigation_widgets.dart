// Widgets communs - Module 6

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/field_art.dart';
import '../models/irrigation_models.dart';
import '../services/recurrence.dart';

// ---------------------------------------------------------------------
// Dates en français (sans dépendre des données de locale d'intl)
// ---------------------------------------------------------------------

const _days = ['lundi', 'mardi', 'mercredi', 'jeudi', 'vendredi', 'samedi', 'dimanche'];
const _months = [
  'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
  'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
];
const _monthsShort = ['janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin', 'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'];

String frLongDate(DateTime d) => '${_days[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

String frShortDate(DateTime d) => '${d.day} ${_monthsShort[d.month - 1]}';

String frShortDateYear(DateTime d) => '${d.day} ${_monthsShort[d.month - 1]} ${d.year}';

String frTime(DateTime d) => '${d.hour.toString().padLeft(2, '0')}h${d.minute.toString().padLeft(2, '0')}';

/// « Aujourd'hui », « Demain », « Hier » ou la date longue.
String frRelativeDay(DateTime d, DateTime now) {
  final diff = daysBetween(now, d);
  if (diff == 0) return "Aujourd'hui";
  if (diff == 1) return 'Demain';
  if (diff == -1) return 'Hier';
  final s = frLongDate(d);
  return s[0].toUpperCase() + s.substring(1);
}

String formatLitres(double litres) {
  if (litres >= 10000) return '${(litres / 1000).toStringAsFixed(1).replaceAll('.', ',')} m³';
  final rounded = litres.round().toString();
  final buf = StringBuffer();
  for (var i = 0; i < rounded.length; i++) {
    if (i > 0 && (rounded.length - i) % 3 == 0) buf.write('\u202f');
    buf.write(rounded[i]);
  }
  return '$buf L';
}

String formatMinutes(int minutes) {
  if (minutes < 60) return '$minutes min';
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return m == 0 ? '$h h' : '$h h ${m.toString().padLeft(2, '0')}';
}

/// Lecture tolérante des nombres saisis (« 1 200,5 » → 1200.5).
double? parseNumber(String text) =>
    double.tryParse(text.trim().replaceAll(RegExp(r'[\s\u202f]'), '').replaceAll(',', '.'));

String dayKey(DateTime d) =>
    '${d.year}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}';

// ---------------------------------------------------------------------
// Éléments visuels
// ---------------------------------------------------------------------

class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.status});

  final PlannedStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, fg, bg, icon) = switch (status) {
      PlannedStatus.done => ('Fait', GreenovaColors.forest, GreenovaColors.sage, Icons.check_rounded),
      PlannedStatus.dueNow => ('Maintenant', GreenovaColors.forestDeep, GreenovaColors.wheatLight, Icons.water_drop_rounded),
      PlannedStatus.missed => ('Oublié', GreenovaColors.danger, const Color(0xFFF6DCD5), Icons.error_outline_rounded),
      PlannedStatus.upcoming => ('Prévu', GreenovaColors.water, const Color(0xFFD9ECF1), Icons.schedule_rounded),
    };
    return Pill(label: label, foreground: fg, background: bg, icon: icon);
  }
}

class Pill extends StatelessWidget {
  const Pill({super.key, required this.label, required this.foreground, required this.background, this.icon});

  final String label;
  final Color foreground;
  final Color background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(label, style: TextStyle(color: foreground, fontSize: 11, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// Carte claire aux coins en feuille, cohérente avec le reste de l'application.
class LeafCard extends StatelessWidget {
  const LeafCard({super.key, required this.child, this.onTap, this.padding = const EdgeInsets.all(14), this.color});

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color ?? GreenovaColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: leafRadius(22, 6),
        side: const BorderSide(color: GreenovaColors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: Padding(padding: padding, child: child)),
    );
  }
}

/// Ligne d'information : icône + texte discret.
class InfoLine extends StatelessWidget {
  const InfoLine({super.key, required this.icon, required this.text, this.color = GreenovaColors.inkMuted});

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Flexible(
          child: Text(text, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: color)),
        ),
      ],
    );
  }
}

/// Champ texte avec suggestions (parcelles / cultures déjà connues).
class SuggestField extends StatelessWidget {
  const SuggestField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    required this.suggestions,
    this.validator,
    this.fieldKey,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final List<String> suggestions;
  final String? Function(String?)? validator;
  final Key? fieldKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          key: fieldKey,
          controller: controller,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
          validator: validator,
        ),
        if (suggestions.isNotEmpty)
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              final shown = suggestions.where((s) => s != value.text.trim()).take(6).toList();
              if (shown.isEmpty) return const SizedBox(height: 4);
              return Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final s in shown)
                      ActionChip(
                        label: Text(s),
                        visualDensity: VisualDensity.compact,
                        onPressed: () => controller.text = s,
                      ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}

/// Ligne « paramètre » cliquable (date, heure…).
class PickerTile extends StatelessWidget {
  const PickerTile({super.key, required this.icon, required this.label, required this.value, required this.onTap, this.trailing});

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return LeafCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: GreenovaColors.water),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, color: GreenovaColors.inkMuted, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          trailing ?? const Icon(Icons.chevron_right_rounded, color: GreenovaColors.inkMuted),
        ],
      ),
    );
  }
}

/// Bandeau aquatique en tête des écrans du module.
class WaterHeader extends StatelessWidget {
  const WaterHeader({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: leafRadius(30, 8),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF235F74), GreenovaColors.water, Color(0xFF6FB3C2)],
        ),
      ),
      child: CustomPaint(painter: const _RipplePainter(), child: child),
    );
  }
}

/// Ondes concentriques discrètes, comme une goutte sur l'eau.
class _RipplePainter extends CustomPainter {
  const _RipplePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white.withValues(alpha: 0.12);
    final c = Offset(size.width * 0.92, size.height * 0.15);
    for (var i = 1; i <= 4; i++) {
      canvas.drawCircle(c, 22.0 * i, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Écran vide illustré.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.message, this.action});

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 12),
      child: Column(
        children: [
          LeafBadge(icon: icon, color: GreenovaColors.water, size: 64),
          const SizedBox(height: 14),
          Text(title, textAlign: TextAlign.center, style: AppTheme.display(20)),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center, style: const TextStyle(color: GreenovaColors.inkMuted, height: 1.4)),
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}
