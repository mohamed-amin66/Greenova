import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/database/app_database.dart' as db;

class SavedPrediction {
  const SavedPrediction(
      {required this.id,
      required this.plantId,
      required this.cropName,
      required this.plotName,
      required this.photoPath,
      required this.label,
      required this.score,
      required this.analyzedAt});
  final String id, plantId, cropName, plotName, photoPath, label;
  final double score;
  final DateTime analyzedAt;
}

class PredictionRepository {
  PredictionRepository(this.database);
  final db.AppDatabase database;

  Future<String> save(
      {required String plantId,
      required String photoPath,
      required String label,
      required double confidence,
      required String modelName,
      required String modelVersion,
      required DateTime analyzedAt}) async {
    if (!confidence.isFinite ||
        confidence < 0 ||
        confidence > 1 ||
        photoPath.isEmpty) {
      throw ArgumentError('Invalid prediction');
    }
    final photoId = const Uuid().v4(),
        observationId = const Uuid().v4(),
        predictionId = const Uuid().v4();
    await database.transaction(() async {
      final plant = await (database.select(database.plants)
            ..where((p) => p.id.equals(plantId)))
          .getSingleOrNull();
      if (plant == null) throw StateError('Plante introuvable');
      await database.into(database.observations).insert(
          db.ObservationsCompanion.insert(
              id: observationId,
              plantId: plantId,
              observedAt: analyzedAt,
              createdAt: analyzedAt,
              notes: const Value('Analyse indicative Plantulus Doctor')));
      await database.into(database.photos).insert(db.PhotosCompanion.insert(
          id: photoId,
          observationId: observationId,
          localPath: photoPath,
          source: 'diagnostic',
          capturedAt: analyzedAt,
          createdAt: analyzedAt));
      await database.into(database.predictions).insert(
          db.PredictionsCompanion.insert(
              id: predictionId,
              observationId: observationId,
              photoId: Value(photoId),
              resultLabel: label,
              confidence: confidence,
              modelName: modelName,
              modelVersion: modelVersion,
              analyzedAt: analyzedAt,
              isIndicative: true));
    });
    return predictionId;
  }

  Future<List<SavedPrediction>> getAll() async {
    final query = database.select(database.predictions).join([
      innerJoin(
          database.observations,
          database.observations.id
              .equalsExp(database.predictions.observationId)),
      innerJoin(database.plants,
          database.plants.id.equalsExp(database.observations.plantId)),
      innerJoin(
          database.crops, database.crops.id.equalsExp(database.plants.cropId)),
      innerJoin(
          database.plots, database.plots.id.equalsExp(database.plants.plotId)),
      leftOuterJoin(database.photos,
          database.photos.id.equalsExp(database.predictions.photoId)),
    ])
      ..orderBy([OrderingTerm.desc(database.predictions.analyzedAt)]);
    final rows = await query.get();
    return rows.map((r) {
      final p = r.readTable(database.predictions),
          plant = r.readTable(database.plants);
      return SavedPrediction(
          id: p.id,
          plantId: plant.id,
          cropName: r.readTable(database.crops).name,
          plotName: r.readTable(database.plots).name,
          photoPath: r.readTableOrNull(database.photos)?.localPath ?? '',
          label: p.resultLabel,
          score: p.confidence,
          analyzedAt: p.analyzedAt);
    }).toList();
  }
}
