// Écran - Module 6 : noter un arrosage réellement effectué

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/field_art.dart';
import '../models/irrigation_models.dart';
import '../providers/irrigation_provider.dart';
import '../services/location_service.dart';
import '../widgets/irrigation_widgets.dart';

class RecordFormScreen extends StatefulWidget {
  const RecordFormScreen({super.key, required this.record, required this.location, this.isNew = true});

  final IrrigationRecord record;
  final LocationService location;
  final bool isNew;

  @override
  State<RecordFormScreen> createState() => _RecordFormScreenState();
}

class _RecordFormScreenState extends State<RecordFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late IrrigationRecord _draft;
  late final TextEditingController _plot;
  late final TextEditingController _crop;
  late final TextEditingController _duration;
  late final TextEditingController _water;
  late final TextEditingController _notes;
  IrrigationSchedule? _schedule;

  /// Tant que l'agriculteur n'a pas touché à l'eau, on l'estime d'après le débit du programme.
  bool _waterEdited = false;
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    _draft = widget.record;
    _schedule = context.read<IrrigationProvider>().scheduleById(_draft.scheduleId);
    _plot = TextEditingController(text: _draft.plotName);
    _crop = TextEditingController(text: _draft.cropName);
    _duration = TextEditingController(text: _draft.durationMinutes.toString());
    _water = TextEditingController(text: _draft.waterLitres.round().toString());
    _notes = TextEditingController(text: _draft.notes);
    _waterEdited = !widget.isNew;
    _duration.addListener(_estimateWater);
  }

  @override
  void dispose() {
    _plot.dispose();
    _crop.dispose();
    _duration.dispose();
    _water.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _estimateWater() {
    final rate = _schedule?.litresPerMinute ?? 0;
    final minutes = parseNumber(_duration.text);
    if (_waterEdited || rate <= 0 || minutes == null) return;
    final estimate = (rate * minutes).round().toString();
    if (_water.text != estimate) _water.text = estimate;
  }

  Future<void> _pickDate() async {
    final now = context.read<IrrigationProvider>().now;
    final picked = await showDatePicker(
      context: context,
      initialDate: _draft.performedAt.isAfter(now) ? now : _draft.performedAt,
      firstDate: DateTime(now.year - 2),
      lastDate: now,
      helpText: "Date de l'arrosage",
    );
    if (picked == null) return;
    final t = _draft.performedAt;
    setState(() => _draft = _draft.copyWith(performedAt: DateTime(picked.year, picked.month, picked.day, t.hour, t.minute)));
  }

  Future<void> _pickTime() async {
    final t = _draft.performedAt;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: t.hour, minute: t.minute),
      helpText: 'Heure de début',
    );
    if (picked == null) return;
    setState(() => _draft = _draft.copyWith(performedAt: DateTime(t.year, t.month, t.day, picked.hour, picked.minute)));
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
    setState(() => _draft = _draft.copyWith(latitude: point.latitude, longitude: point.longitude));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<IrrigationProvider>();
    if (_draft.performedAt.isAfter(provider.now.add(const Duration(minutes: 5)))) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Un arrosage effectué ne peut pas être dans le futur.")),
      );
      return;
    }
    final record = _draft.copyWith(
      plotName: _plot.text.trim(),
      cropName: _crop.text.trim(),
      durationMinutes: parseNumber(_duration.text)!.round(),
      waterLitres: parseNumber(_water.text)!,
      notes: _notes.text.trim(),
    );
    final navigator = Navigator.of(context);
    await provider.saveRecord(record);
    navigator.pop(true);
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer cet arrosage ?'),
        content: const Text("Il sera retiré de l'historique."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Annuler')),
          TextButton(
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
    await provider.deleteRecord(_draft.id);
    navigator.pop(true);
  }

  String? _number(String? v, {bool allowZero = false}) {
    final n = parseNumber(v ?? '');
    if (n == null) return 'Nombre attendu';
    if (n < 0 || (!allowZero && n == 0)) return allowZero ? 'Valeur positive attendue' : 'Doit être supérieur à 0';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<IrrigationProvider>();
    final fromSchedule = _schedule != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isNew ? 'Noter un arrosage' : "Détail de l'arrosage"),
        actions: [
          if (!widget.isNew)
            IconButton(
              key: const Key('rec_delete'),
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
            if (fromSchedule) ...[
              WaterHeader(
                child: Row(
                  children: [
                    const LeafBadge(icon: Icons.event_available_rounded, color: Colors.white, size: 42),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('PRÉVU AU PLANNING', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
                          const SizedBox(height: 2),
                          Text(_schedule!.name, style: AppTheme.display(18, color: Colors.white)),
                          Text(
                            '${_schedule!.rhythmLabel} · ${formatMinutes(_schedule!.durationMinutes)} · ${formatLitres(_schedule!.waterLitres)}',
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
            const SectionLabel('Où ?'),
            SuggestField(
              fieldKey: const Key('rec_plot'),
              controller: _plot,
              label: 'Parcelle',
              icon: Icons.terrain_rounded,
              suggestions: fromSchedule ? const [] : provider.plotNames,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Indiquez la parcelle' : null,
            ),
            const SizedBox(height: 12),
            SuggestField(
              fieldKey: const Key('rec_crop'),
              controller: _crop,
              label: 'Culture (facultatif)',
              icon: Icons.eco_rounded,
              suggestions: fromSchedule ? const [] : provider.cropNames,
            ),
            const SizedBox(height: 12),
            _gpsCard(),
            const SizedBox(height: 22),
            const SectionLabel('Quand ?'),
            Row(
              children: [
                Expanded(
                  child: PickerTile(
                    key: const Key('rec_date'),
                    icon: Icons.event_rounded,
                    label: 'Date',
                    value: frShortDateYear(_draft.performedAt),
                    onTap: _pickDate,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PickerTile(
                    key: const Key('rec_time'),
                    icon: Icons.schedule_rounded,
                    label: 'Début',
                    value: frTime(_draft.performedAt),
                    onTap: _pickTime,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const SectionLabel('Combien ?'),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    key: const Key('rec_duration'),
                    controller: _duration,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Durée', suffixText: 'min', prefixIcon: Icon(Icons.timer_outlined)),
                    validator: (v) => _number(v),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    key: const Key('rec_water'),
                    controller: _water,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Eau estimée', suffixText: 'L', prefixIcon: Icon(Icons.water_drop_outlined)),
                    validator: (v) => _number(v, allowZero: true),
                    onChanged: (_) => _waterEdited = true,
                  ),
                ),
              ],
            ),
            if (fromSchedule && (_schedule!.litresPerMinute > 0))
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 4),
                child: Text(
                  'Estimation automatique : ${_schedule!.litresPerMinute.toStringAsFixed(1).replaceAll('.', ',')} L/min (débit du programme).',
                  style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
                ),
              ),
            const SizedBox(height: 22),
            const SectionLabel('État du terrain'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in SoilCondition.values)
                  ChoiceChip(
                    key: Key('rec_soil_${c.name}'),
                    label: Text(c.label),
                    selected: _draft.soilCondition == c,
                    onSelected: (_) => setState(() => _draft = _draft.copyWith(soilCondition: c)),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            const Text('Météo', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: GreenovaColors.inkMuted)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final w in WeatherCondition.values)
                  ChoiceChip(
                    key: Key('rec_weather_${w.name}'),
                    label: Text(w.label),
                    selected: _draft.weather == w,
                    onSelected: (on) => setState(
                      () => _draft = on ? _draft.copyWith(weather: w) : _draft.copyWith(clearWeather: true),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              key: const Key('rec_notes'),
              controller: _notes,
              minLines: 2,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Observations',
                hintText: 'Fuite sur le goutteur, sol craquelé, feuilles flétries…',
                prefixIcon: Icon(Icons.edit_note_rounded),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Sans capteur, la quantité d'eau et l'humidité du sol sont des estimations saisies à la main.",
              style: TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
            ),
            const SizedBox(height: 26),
            FilledButton.icon(
              key: const Key('rec_save'),
              onPressed: _save,
              icon: const Icon(Icons.check_rounded),
              label: Text(widget.isNew ? "Enregistrer l'arrosage" : 'Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gpsCard() {
    final has = _draft.hasLocation;
    final s = _schedule;
    String detail = 'Prouve que la saisie a été faite sur place.';
    if (has) {
      final here = GeoPoint(_draft.latitude!, _draft.longitude!);
      detail = here.label;
      if (s != null && s.hasPlotLocation) {
        final d = distanceMeters(here, GeoPoint(s.plotLatitude!, s.plotLongitude!));
        detail = 'À ${formatDistance(d)} de la parcelle';
      }
    }
    return LeafCard(
      color: has ? GreenovaColors.sage.withValues(alpha: 0.5) : null,
      child: Row(
        children: [
          Icon(has ? Icons.my_location_rounded : Icons.location_searching_rounded, color: GreenovaColors.leaf),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(has ? 'Position enregistrée' : 'Ajouter ma position', style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(detail, key: const Key('rec_gps_detail'), style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted)),
              ],
            ),
          ),
          if (_locating)
            const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5))
          else
            TextButton(key: const Key('rec_gps'), onPressed: _locate, child: Text(has ? 'Refaire' : 'GPS')),
        ],
      ),
    );
  }
}
