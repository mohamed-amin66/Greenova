import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../parcelles_et_caracteristiques_du_terrain/repositories/plot_repository.dart';
import '../models/harvest_record.dart';
import '../services/harvest_hardware.dart';

class HarvestFormScreen extends StatefulWidget {
  const HarvestFormScreen({super.key});

  @override
  State<HarvestFormScreen> createState() => _HarvestFormScreenState();
}

class _HarvestFormScreenState extends State<HarvestFormScreen> {
  final _form = GlobalKey<FormState>();
  final _plot = TextEditingController();
  final _crop = TextEditingController();
  final _kg = TextEditingController();
  final _revenue = TextEditingController();
  final _expense = TextEditingController();
  final _hardware = HarvestHardware();
  List<String> _plots = [];
  String? _photo, _audio;
  Position? _position;
  bool _recording = false;

  @override
  void initState() {
    super.initState();
    context.read<PlotRepository>().getAll().then((plots) {
      if (mounted) setState(() => _plots = [for (final p in plots) p.name]);
    });
  }

  @override
  void dispose() {
    for (final c in [_plot, _crop, _kg, _revenue, _expense]) {
      c.dispose();
    }
    _hardware.dispose();
    super.dispose();
  }

  void _message(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _takePhoto() async {
    final path = await _hardware.takePhoto();
    if (path != null && mounted) setState(() => _photo = path);
  }

  Future<void> _locate() async {
    final p = await _hardware.currentPosition();
    if (p == null) return _message('GPS indisponible ou refusé');
    if (mounted) setState(() => _position = p);
  }

  Future<void> _toggleRecording() async {
    if (_recording) {
      final path = await _hardware.stopRecording();
      if (mounted) {
        setState(() {
          _recording = false;
          _audio = path;
        });
      }
    } else if (await _hardware.startRecording()) {
      if (mounted) setState(() => _recording = true);
    } else {
      _message('Microphone refusé');
    }
  }

  double? _number(String s) => double.tryParse(s.trim().replaceAll(',', '.'));

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    if (_recording) await _toggleRecording();
    if (!mounted) return;
    Navigator.pop(
      context,
      HarvestRecord(
        plot: _plot.text.trim(),
        crop: _crop.text.trim(),
        date: DateTime.now(),
        kg: _number(_kg.text)!,
        revenue: _number(_revenue.text)!,
        expense: _number(_expense.text)!,
        photo: _photo,
        audio: _audio,
        latitude: _position?.latitude,
        longitude: _position?.longitude,
      ),
    );
  }

  Widget _field(TextEditingController c, String label, {bool number = false}) =>
      TextFormField(
        controller: c,
        decoration: InputDecoration(labelText: label),
        keyboardType:
            number ? const TextInputType.numberWithOptions(decimal: true) : null,
        validator: (v) {
          if (v == null || v.trim().isEmpty) return 'Obligatoire';
          if (number && (_number(v) ?? -1) < 0) return 'Nombre invalide';
          return null;
        },
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Nouvelle récolte')),
        body: Form(
          key: _form,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _field(_plot, 'Parcelle'),
                Wrap(spacing: 8, children: [
                  for (final name in _plots)
                    ActionChip(
                        label: Text(name), onPressed: () => _plot.text = name),
                ]),
                _field(_crop, 'Culture'),
                _field(_kg, 'Quantité (kg)', number: true),
                _field(_revenue, 'Ventes (TND)', number: true),
                _field(_expense, 'Dépenses (TND)', number: true),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _takePhoto,
                  icon: const Icon(Icons.photo_camera),
                  label: Text(_photo == null ? 'Photo' : 'Photo ajoutée ✓'),
                ),
                OutlinedButton.icon(
                  onPressed: _locate,
                  icon: const Icon(Icons.location_on),
                  label: Text(_position == null
                      ? 'Position GPS'
                      : 'Position ajoutée ✓'),
                ),
                OutlinedButton.icon(
                  onPressed: _toggleRecording,
                  icon: Icon(_recording ? Icons.stop : Icons.mic),
                  label: Text(_recording
                      ? 'Arrêter'
                      : _audio == null
                          ? 'Note vocale'
                          : 'Note ajoutée ✓'),
                ),
                const SizedBox(height: 16),
                FilledButton(
                    onPressed: _submit, child: const Text('Enregistrer')),
              ],
            ),
          ),
        ),
      );
}
