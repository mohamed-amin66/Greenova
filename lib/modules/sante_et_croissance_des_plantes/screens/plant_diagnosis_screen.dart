import 'dart:io';
import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/database/app_database.dart' hide Plant;
import '../models/plant_models.dart';
import '../providers/plant_provider.dart';
import '../repositories/plant_catalog_repository.dart';
import '../repositories/prediction_repository.dart';
import '../services/plant_disease_detection_service.dart';
import '../services/plant_image_preprocessor.dart';
import '../services/plant_photo_service.dart';
import '../models/plant_prediction_result.dart';

class PlantDiagnosisScreen extends StatefulWidget {
  const PlantDiagnosisScreen({super.key});
  @override
  State<PlantDiagnosisScreen> createState() => _PlantDiagnosisScreenState();
}

class _PlantDiagnosisScreenState extends State<PlantDiagnosisScreen> {
  final photoService = PlantPhotoService();
  final detector = PlantDiseaseDetectionService(minimumScore: .70);
  final catalog =
      ValueNotifier<({Map<String, String> crops, Map<String, String> plots})>(
          (crops: {}, plots: {}));
  final analysisKey = GlobalKey<FormState>();
  Plant? selected;
  String? path, error;
  PlantPredictionResult? result;
  List<SavedPrediction> history = [];
  bool loading = true, busy = false;
  @override
  void initState() {
    super.initState();
    Future.microtask(load);
  }

  @override
  void dispose() {
    if (path != null) unawaited(photoService.removePrivateCopy(path!));
    detector.dispose();
    catalog.dispose();
    super.dispose();
  }

  Future<void> load() async {
    try {
      final db = context.read<AppDatabase>();
      await context.read<PlantProvider>().loadAllPlants();
      final c = await PlantCatalogRepository(db).getCrops();
      final p = await PlantCatalogRepository(db).getPlots();
      final h = await PredictionRepository(db).getAll();
      if (mounted) {
        setState(() {
          catalog.value = (
            crops: {for (final x in c) x.id: x.name},
            plots: {for (final x in p) x.id: x.name}
          );
          history = h;
          loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          error = 'Chargement impossible : $e';
          loading = false;
        });
      }
    }
  }

  Future<void> selectPhoto(ImageSource source) async {
    if (busy) return;
    try {
      final next = source == ImageSource.camera
          ? await photoService.takePhoto()
          : await photoService.pickFromGallery();
      if (next == null || !mounted) return;
      await const _ImageValidator().check(next);
      final old = path;
      setState(() {
        path = next;
        result = null;
        error = null;
      });
      if (old != null) await photoService.removePrivateCopy(old);
    } catch (e) {
      if (mounted) {
        setState(() => error =
            'Photo invalide ou inaccessible. Choisissez une autre image.');
      }
    }
  }

  Future<void> analyze() async {
    if (busy) return;
    if (selected == null || path == null) {
      setState(() => error = 'Sélectionnez une plante et une photo.');
      return;
    }
    final database = context.read<AppDatabase>();
    setState(() {
      busy = true;
      error = null;
      result = null;
    });
    try {
      final prediction = await detector.predict(await File(path!).readAsBytes(),
          expectedCrop:
              _modelCrop(catalog.value.crops[selected!.cropId] ?? ''));
      await PredictionRepository(database).save(
          plantId: selected!.id,
          photoPath: path!,
          label: prediction.predictedClass,
          confidence: prediction.confidence,
          modelName: 'Plantulus Doctor',
          modelVersion: PlantulusAssets.revision,
          analyzedAt: DateTime.now());
      if (!mounted) return;
      setState(() => result = prediction);
      await load();
    } catch (e) {
      if (mounted) {
        setState(() => error =
            'Analyse impossible : ${e is FormatException ? 'image ou modèle invalide' : e}');
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  String? _modelCrop(String name) {
    const map = {
      'tomate': 'Tomato',
      'pomme de terre': 'Potato',
      'poivron': 'Bell Pepper',
      'vigne': 'Grape',
      'pêcher': 'Peach',
      'pecher': 'Peach',
      'olivier': 'Olive',
      'agrumes': 'Orange'
    };
    return map[name.trim().toLowerCase()];
  }

  @override
  Widget build(BuildContext context) {
    final plants = context.watch<PlantProvider>().plants;
    return Scaffold(
        appBar: AppBar(title: const Text('Diagnostic des maladies')),
        body: loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(padding: const EdgeInsets.all(16), children: [
                DropdownButtonFormField<Plant>(
                    initialValue: selected,
                    isExpanded: true,
                    decoration: const InputDecoration(
                        labelText: 'Plante', border: OutlineInputBorder()),
                    items: [
                      for (final p in plants)
                        DropdownMenuItem(
                            value: p,
                            child: Text(
                                '${catalog.value.crops[p.cropId] ?? p.cropId} · ${catalog.value.plots[p.plotId] ?? p.plotId}',
                                overflow: TextOverflow.ellipsis))
                    ],
                    onChanged:
                        busy ? null : (p) => setState(() => selected = p)),
                const SizedBox(height: 12),
                if (selected != null)
                  Text(
                      'Culture : ${catalog.value.crops[selected!.cropId] ?? selected!.cropId} · Parcelle : ${catalog.value.plots[selected!.plotId] ?? selected!.plotId}'),
                const SizedBox(height: 16),
                if (path != null)
                  ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.file(File(path!),
                          height: 240,
                          fit: BoxFit.cover,
                          errorBuilder: (_, e, s) =>
                              const Text('Photo indisponible'))),
                Wrap(spacing: 8, children: [
                  OutlinedButton.icon(
                      onPressed:
                          busy ? null : () => selectPhoto(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Caméra')),
                  OutlinedButton.icon(
                      onPressed:
                          busy ? null : () => selectPhoto(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Galerie')),
                  if (path != null)
                    TextButton(
                        onPressed: busy
                            ? null
                            : () => setState(() {
                                  final old = path;
                                  path = null;
                                  result = null;
                                  if (old != null) {
                                    unawaited(
                                        photoService.removePrivateCopy(old));
                                  }
                                }),
                        child: const Text('Retirer'))
                ]),
                if (busy) const LinearProgressIndicator(),
                ElevatedButton.icon(
                    onPressed: busy ? null : analyze,
                    icon: const Icon(Icons.biotech),
                    label: Text(
                        busy ? 'Analyse en cours…' : 'Analyser la feuille')),
                if (error != null)
                  Text(error!,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.error)),
                if (result case final r?) _result(r),
                const SizedBox(height: 20),
                Text('Historique des analyses',
                    style: Theme.of(context).textTheme.titleLarge),
                if (history.isEmpty) const Text('Aucune analyse enregistrée.'),
                for (final h in history)
                  Card(
                      child: ListTile(
                          leading: h.photoPath.isEmpty
                              ? const Icon(Icons.eco)
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(File(h.photoPath),
                                      width: 48,
                                      height: 48,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, e, s) =>
                                          const Icon(Icons.broken_image))),
                          title: Text('${h.cropName} · ${h.label}'),
                          subtitle: Text(
                              '${h.plotName} · ${h.analyzedAt.toLocal()} · ${(h.score * 100).toStringAsFixed(1)} %'),
                          onTap: () => showDialog<void>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                      title: Text(h.label),
                                      content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (h.photoPath.isNotEmpty)
                                              Image.file(File(h.photoPath),
                                                  height: 180),
                                            Text(
                                                '${h.cropName} · ${h.plotName}'),
                                            Text(
                                                'Score brut ${(h.score * 100).toStringAsFixed(2)} %')
                                          ]),
                                      actions: [
                                        TextButton(
                                            onPressed: () => Navigator.pop(ctx),
                                            child: const Text('Fermer'))
                                      ])))),
                const Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Text(
                        'Cette analyse est indicative et ne remplace pas l’avis d’un spécialiste agricole.'))
              ]));
  }

  Widget _result(PlantPredictionResult r) {
    final known = r.best.crop;
    final unsupported = known == 'Orange' &&
        r.best.label == 'orange_haunglongbing_citrus_greening';
    return Card(
        color: r.isUncertain ? Colors.amber.shade50 : Colors.green.shade50,
        child: Padding(
            padding: const EdgeInsets.all(16),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(r.displayLabel,
                  style: Theme.of(context).textTheme.titleLarge),
              Text('Classe : ${_french(r.best.label)}'),
              Text('Culture reconnue : $known'),
              Text(
                  'Score brut du modèle : ${(r.confidence * 100).toStringAsFixed(2)} %'),
              if (unsupported)
                const Text(
                    'Couverture agrumes limitée à une classe d’oranger.'),
              if (r.isUncertain)
                const Text(
                    'Résultat incertain ou incompatible avec la plante sélectionnée.'),
              const Text(
                  'Les classes suivantes sont des scores du modèle, sans garantie agronomique.'),
              for (final s in [r.best, ...r.alternatives])
                Text(
                    '${_french(s.label)} · ${(s.score * 100).toStringAsFixed(2)} %')
            ])));
  }

  String _french(String label) => label
      .replaceAll('_', ' ')
      .replaceAll('healthy', 'feuille saine')
      .replaceAll('early blight', 'alternariose')
      .replaceAll('black rot', 'pourriture noire')
      .replaceAll('late blight', 'mildiou');
}

class _ImageValidator {
  const _ImageValidator();
  Future<void> check(String p) async {
    final bytes = await File(p).readAsBytes();
    const PlantImagePreprocessor().prepare(bytes);
  }
}
