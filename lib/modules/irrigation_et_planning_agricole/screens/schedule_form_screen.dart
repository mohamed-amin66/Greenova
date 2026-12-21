// Écran - Module 6 : créer / modifier un programme d'irrigation

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/field_art.dart';
import '../models/irrigation_models.dart';
import '../providers/irrigation_provider.dart';
import '../services/location_service.dart';
import '../services/recurrence.dart';
import '../widgets/irrigation_widgets.dart';

class ScheduleFormScreen extends StatefulWidget {
  const ScheduleFormScreen({super.key, this.schedule, required this.location});

  /// Programme à modifier, ou null pour en créer un.
  final IrrigationSchedule? schedule;
  final LocationService location;

  @override
  State<ScheduleFormScreen> createState() => _ScheduleFormScreenState();
}

class _ScheduleFormScreenState extends State<ScheduleFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late IrrigationSchedule _draft;
  late final TextEditingController _plot;
  late final TextEditingController _crop;
  late final TextEditingController _duration;
  late final TextEditingController _water;
  bool _locating = false;
  String? _weekdayError;

  bool get _isNew => widget.schedule == null;

  static const reminderChoices = [0, 15, 30, 60];

  @override
  void initState() {
    super.initState();
    final now = context.read<IrrigationProvider>().now;
    _draft = widget.schedule ?? IrrigationSchedule.empty(now: now);
    _plot = TextEditingController(text: _draft.plotName);
    _crop = TextEditingController(text: _draft.cropName);
    _duration = TextEditingController(text: _draft.durationMinutes.toString());
    _water = TextEditingController(text: _draft.waterLitres.round().toString());
  }

  @override
  void dispose() {
    _plot.dispose();
    _crop.dispose();
    _duration.dispose();
    _water.dispose();
    super.dispose();
  }

  void _update(IrrigationSchedule Function(IrrigationSchedule s) change) => setState(() => _draft = change(_draft));

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _draft.hour, minute: _draft.minute),
      helpText: "Heure de l'arrosage",
    );
    if (picked != null) _update((s) => s.copyWith(hour: picked.hour, minute: picked.minute));
  }

  Future<void> _pickStart() async {
    final now = context.read<IrrigationProvider>().now;
    final picked = await showDatePicker(
      context: context,
      initialDate: _draft.startDate,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
      helpText: 'Début du programme',
    );
    if (picked == null) return;
    _update((s) {
      final end = s.endDate;
      return s.copyWith(startDate: picked, clearEndDate: end != null && end.isBefore(picked));
    });
  }

  Future<void> _pickEnd() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _draft.endDate ?? _draft.startDate.add(const Duration(days: 90)),
      firstDate: _draft.startDate,
      lastDate: DateTime(_draft.startDate.year + 3),
      helpText: 'Fin du programme',
    );
    if (picked != null) _update((s) => s.copyWith(endDate: picked));
  }

  Future<void> _locate() async {
    setState(() => _locating = true);
    final result = await widget.location.currentPosition();
    if (!mounted) return;
    setState(() => _locating = false);
    final point = result.point;
    if (point == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result.error ?? 'Position introuvable')));
      return;
    }
    _update((s) => s.copyWith(plotLatitude: point.latitude, plotLongitude: point.longitude));
  }

  Future<void> _save() async {
    setState(() {
      _weekdayError = _draft.frequency == IrrigationFrequency.weekdays && _draft.weekdays.isEmpty
          ? 'Choisissez au moins un jour.'
          : null;
    });
    final valid = _formKey.currentState!.validate();
    if (!valid || _weekdayError != null) return;
    final plot = _plot.text.trim();
    final crop = _crop.text.trim();
    final schedule = _draft.copyWith(
      name: crop.isEmpty ? plot : '$plot · $crop',
      plotName: plot,
      cropName: crop,
      durationMinutes: parseNumber(_duration.text)!.round(),
      waterLitres: parseNumber(_water.text)!,
    );
    final provider = context.read<IrrigationProvider>();
    final navigator = Navigator.of(context);
    await provider.saveSchedule(schedule);
    navigator.pop(true);
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer ce programme ?'),
        content: const Text("Les rappels seront annulés. L'historique des arrosages déjà faits est conservé."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Annuler')),
          TextButton(
            key: const Key('sched_delete_confirm'),
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: GreenovaColors.danger),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final provider = context.read<IrrigationProvider>();
    final navigator = Navigator.of(context);
    await provider.deleteSchedule(_draft.id);
    navigator.pop(true);
  }

  String? _positiveNumber(String? v, {bool allowZero = false}) {
    final n = parseNumber(v ?? '');
    if (n == null) return 'Nombre attendu';
    if (n < 0 || (!allowZero && n == 0)) return allowZero ? 'Valeur positive attendue' : 'Doit être supérieur à 0';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<IrrigationProvider>();
    final preview = _previewDates(provider.now);
    return Scaffold(
      appBar: AppBar(
        title: Text(_isNew ? 'Nouveau programme' : 'Modifier le programme'),
        actions: [
          if (!_isNew)
            IconButton(
              key: const Key('sched_delete'),
              tooltip: 'Supprimer',
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: _delete,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            const SectionLabel('Parcelle et culture'),
            SuggestField(
              fieldKey: const Key('sched_plot'),
              controller: _plot,
              label: 'Parcelle (ex. A3, Verger nord)',
              icon: Icons.terrain_rounded,
              suggestions: provider.plotNames,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Indiquez la parcelle' : null,
            ),
            const SizedBox(height: 12),
            SuggestField(
              fieldKey: const Key('sched_crop'),
              controller: _crop,
              label: 'Culture (facultatif)',
              icon: Icons.eco_rounded,
              suggestions: provider.cropNames,
            ),
            const SizedBox(height: 12),
            _gpsCard(),
            const SizedBox(height: 22),
            const SectionLabel('Rythme'),
            SegmentedButton<IrrigationFrequency>(
              key: const Key('sched_frequency'),
              segments: const [
                ButtonSegment(value: IrrigationFrequency.daily, label: Text('Chaque jour')),
                ButtonSegment(value: IrrigationFrequency.everyNDays, label: Text('Tous les N j')),
                ButtonSegment(value: IrrigationFrequency.weekdays, label: Text('Jours fixes')),
              ],
              selected: {_draft.frequency},
              showSelectedIcon: false,
              onSelectionChanged: (v) => _update((s) => s.copyWith(frequency: v.first)),
            ),
            const SizedBox(height: 12),
            if (_draft.frequency == IrrigationFrequency.everyNDays) _intervalStepper(),
            if (_draft.frequency == IrrigationFrequency.weekdays) _weekdayPicker(),
            const SizedBox(height: 12),
            PickerTile(
              key: const Key('sched_time'),
              icon: Icons.schedule_rounded,
              label: 'Heure',
              value: _draft.timeLabel,
              onTap: _pickTime,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: PickerTile(
                    icon: Icons.event_rounded,
                    label: 'Début',
                    value: frShortDateYear(_draft.startDate),
                    onTap: _pickStart,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PickerTile(
                    icon: Icons.event_busy_rounded,
                    label: 'Fin',
                    value: _draft.endDate == null ? 'Sans fin' : frShortDateYear(_draft.endDate!),
                    onTap: _pickEnd,
                    trailing: _draft.endDate == null
                        ? null
                        : IconButton(
                            tooltip: 'Retirer la date de fin',
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () => _update((s) => s.copyWith(clearEndDate: true)),
                          ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _previewCard(preview),
            const SizedBox(height: 22),
            const SectionLabel('Arrosage prévu'),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    key: const Key('sched_duration'),
                    controller: _duration,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Durée', suffixText: 'min', prefixIcon: Icon(Icons.timer_outlined)),
                    validator: (v) => _positiveNumber(v),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    key: const Key('sched_water'),
                    controller: _water,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Eau estimée', suffixText: 'L', prefixIcon: Icon(Icons.water_drop_outlined)),
                    validator: (v) => _positiveNumber(v, allowZero: true),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const SectionLabel('Rappel sur le téléphone'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final m in reminderChoices)
                  ChoiceChip(
                    key: Key('sched_reminder_$m'),
                    label: Text(m == 0 ? "À l'heure" : '$m min avant'),
                    selected: _draft.reminderMinutesBefore == m,
                    onSelected: (_) => _update((s) => s.copyWith(reminderMinutesBefore: m)),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Le rappel fonctionne sans Internet, même application fermée.',
              style: TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              key: const Key('sched_save'),
              onPressed: _save,
              icon: const Icon(Icons.check_rounded),
              label: Text(_isNew ? 'Créer le programme' : 'Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gpsCard() {
    final has = _draft.hasPlotLocation;
    return LeafCard(
      color: has ? GreenovaColors.sage.withValues(alpha: 0.5) : null,
      child: Row(
        children: [
          Icon(has ? Icons.location_on_rounded : Icons.location_searching_rounded, color: GreenovaColors.leaf),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(has ? 'Position de la parcelle enregistrée' : 'Position GPS de la parcelle',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  has
                      ? GeoPoint(_draft.plotLatitude!, _draft.plotLongitude!).label
                      : 'Placez-vous sur la parcelle pour la localiser.',
                  style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
                ),
              ],
            ),
          ),
          if (_locating)
            const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5))
          else
            TextButton(
              key: const Key('sched_gps'),
              onPressed: _locate,
              child: Text(has ? 'Refaire' : 'Localiser'),
            ),
        ],
      ),
    );
  }

  Widget _intervalStepper() {
    final n = _draft.intervalDays;
    return LeafCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            key: const Key('sched_interval_minus'),
            onPressed: n > 2 ? () => _update((s) => s.copyWith(intervalDays: n - 1)) : null,
            icon: const Icon(Icons.remove_circle_outline_rounded),
          ),
          Expanded(
            child: Text('Tous les $n jours', textAlign: TextAlign.center, style: AppTheme.display(18)),
          ),
          IconButton(
            key: const Key('sched_interval_plus'),
            onPressed: n < 30 ? () => _update((s) => s.copyWith(intervalDays: n + 1)) : null,
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
        ],
      ),
    );
  }

  Widget _weekdayPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (var d = 1; d <= 7; d++)
              FilterChip(
                key: Key('sched_day_$d'),
                label: Text(weekdayShortLabels[d - 1]),
                selected: _draft.weekdays.contains(d),
                onSelected: (on) => _update((s) {
                  final days = {...s.weekdays};
                  on ? days.add(d) : days.remove(d);
                  return s.copyWith(weekdays: days.toList()..sort());
                }),
              ),
          ],
        ),
        if (_weekdayError != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(_weekdayError!, style: const TextStyle(color: GreenovaColors.danger, fontSize: 12)),
          ),
      ],
    );
  }

  List<DateTime> _previewDates(DateTime now) {
    final result = <DateTime>[];
    var cursor = now;
    for (var i = 0; i < 4; i++) {
      final next = nextOccurrence(_draft, cursor);
      if (next == null) break;
      result.add(next);
      cursor = next;
    }
    return result;
  }

  Widget _previewCard(List<DateTime> dates) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFD9ECF1),
        borderRadius: leafRadius(20, 6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_draft.rhythmLabel, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF235F74))),
          const SizedBox(height: 6),
          Text(
            dates.isEmpty
                ? 'Aucun arrosage à venir avec ces réglages.'
                : 'Prochains : ${dates.map((d) => '${frLongDate(d).split(' ').take(2).join(' ')} ${frShortDate(d).split(' ').last}').join(' · ')}',
            key: const Key('sched_preview'),
            style: const TextStyle(fontSize: 12, color: GreenovaColors.ink, height: 1.4),
          ),
        ],
      ),
    );
  }
}
