import '../../../core/database/app_database.dart' show AppDatabase;
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/plant_models.dart';
import '../providers/plant_provider.dart';
import '../services/plant_photo_service.dart';

class PlantObservationScreen extends StatefulWidget {
  const PlantObservationScreen({
    super.key,
    required this.plantId,
    this.photoFirst = false,
    this.service,
  });

  final String plantId;
  final bool photoFirst;
  final PlantPhotoService? service;

  @override
  State<PlantObservationScreen> createState() => _PlantObservationScreenState();
}

class _PlantObservationScreenState extends State<PlantObservationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _symptomsController = TextEditingController();
  final _diseasesController = TextEditingController();
  final _treatmentController = TextEditingController();
  final _notesController = TextEditingController();
  late final _photoService = widget.service ?? PlantPhotoService();
  bool picking = false;
  AppDatabase? database;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    database = context.read<AppDatabase?>();
  }

  DateTime _observedAt = DateUtils.dateOnly(DateTime.now());
  String _photoPath = '';
  bool _submitting = false;

  @override
  void dispose() {
    if (!_submitting && _photoPath.isNotEmpty) _deleteOwnedPhoto(_photoPath);
    _symptomsController.dispose();
    _diseasesController.dispose();
    _treatmentController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _observedAt,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null && mounted) setState(() => _observedAt = date);
  }

  Future<void> _pickPhoto(bool fromCamera) async {
    final previousPath = _photoPath;
    if (picking || _submitting) return;
    setState(() => picking = true);
    try {
      final path = fromCamera
          ? await _photoService.takePhoto()
          : await _photoService.pickFromGallery();
      if (path == null) return;
      if (!mounted) {
        await _deleteOwnedPhoto(path);
        return;
      }
      setState(() => _photoPath = path);
      if (previousPath.isNotEmpty && previousPath != path) {
        await _deleteOwnedPhoto(previousPath);
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossible de récupérer la photo : $error')),
      );
    } finally {
      if (mounted) setState(() => picking = false);
    }
  }

  Future<void> _deleteOwnedPhoto(String path) async {
    try {
      await discardPhoto(database, path, service: _photoService);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossible de nettoyer la photo : $error')),
      );
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_photoPath.isEmpty &&
        (widget.photoFirst ||
            [_symptomsController, _notesController, _treatmentController, _diseasesController]
                .every((c) => c.text.trim().isEmpty))) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(widget.photoFirst
              ? 'Sélectionnez une photo'
              : 'Ajoutez une note, un symptôme, un traitement ou une photo')));
      return;
    }
    setState(() => _submitting = true);
    final now = DateTime.now();
    final success = await context.read<PlantProvider>().addObservation(
          Observation(
            id: '',
            plantId: widget.plantId,
            date: _observedAt,
            photoPath: _photoPath,
            symptoms: _symptomsController.text.trim(),
            treatment: _treatmentController.text.trim(),
            diseases: _diseasesController.text.split(',')
                .map((name) => name.trim())
                .where((name) => name.isNotEmpty)
                .toSet().toList(),
            notes: _notesController.text.trim(),
            createdAt: now,
          ),
        );
    if (success) _photoPath = '';
    if (!mounted) {
      if (_photoPath.isNotEmpty) await _deleteOwnedPhoto(_photoPath);
      return;
    }
    setState(() => _submitting = false);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Observation enregistrée')));
      Navigator.of(context).pop();
    } else if (_photoPath.isNotEmpty) {
      final failedPhotoPath = _photoPath;
      setState(() => _photoPath = '');
      await _deleteOwnedPhoto(failedPhotoPath);
      if (!mounted) return;
      final providerError =
          context.read<PlantProvider>().error ?? 'Enregistrement impossible';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(providerError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvelle observation')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (widget.photoFirst)
              const Text(
                  'La photo sera liée à une nouvelle observation datée.'),
            Wrap(spacing: 8, children: [
              OutlinedButton.icon(
                  onPressed:
                      picking || _submitting ? null : () => _pickPhoto(true),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Caméra')),
              OutlinedButton.icon(
                  onPressed:
                      picking || _submitting ? null : () => _pickPhoto(false),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Galerie')),
            ]),
            if (picking) const LinearProgressIndicator(),
            if (_photoPath.isNotEmpty) ...[
              PhotoPreview(path: _photoPath),
              const Text(
                  'Pour remplacer la photo, choisissez une nouvelle image.'),
              TextButton(
                  onPressed: picking || _submitting
                      ? null
                      : () {
                          final old = _photoPath;
                          setState(() => _photoPath = '');
                          _deleteOwnedPhoto(old);
                        },
                  child: const Text('Retirer la photo'))
            ],
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Date d’observation'),
              subtitle: Text(
                  '${_observedAt.day}/${_observedAt.month}/${_observedAt.year}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickDate,
            ),
            TextFormField(
              controller: _symptomsController,
              decoration: const InputDecoration(labelText: 'Symptômes'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _treatmentController,
              decoration:
                  const InputDecoration(labelText: 'Traitement appliqué'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _diseasesController,
              decoration: const InputDecoration(
                labelText: 'Maladies observées',
                hintText: 'Séparer les noms par une virgule',
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              decoration:
                  const InputDecoration(labelText: 'Notes (facultatif)'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            if (context.watch<PlantProvider>().error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  context.watch<PlantProvider>().error!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ElevatedButton(
              onPressed: picking || _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> discardPhoto(AppDatabase? db, String path,
    {PlantPhotoService? service}) async {
  if (db != null &&
      (await (db.select(db.photos)
                ..where((p) => p.localPath.equals(path))
                ..limit(1))
              .get())
          .isNotEmpty) {
    return;
  }
  await (service ?? PlantPhotoService()).removePrivateCopy(path);
}

class PhotoPreview extends StatelessWidget {
  const PhotoPreview({super.key, required this.path});
  final String path;
  @override
  Widget build(BuildContext context) => ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.file(File(path),
          height: 200,
          cacheWidth: 720,
          fit: BoxFit.contain,
          errorBuilder: (_, error, stack) => const Text('Image indisponible')));
}
