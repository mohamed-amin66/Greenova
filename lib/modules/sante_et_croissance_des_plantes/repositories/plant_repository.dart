// Template de Repository - Module 1: Santé et croissance des plantes

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/repositories/base_repository.dart';
import '../models/plant_models.dart';

class PlantRepository extends BaseRepository<Plant> {
  PlantRepository(database.AppDatabase db) : _database = db;

  final database.AppDatabase _database;

  @override
  Future<Plant?> getById(String id) async {
    final row = await (_database.select(_database.plants)
          ..where((table) => table.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _plantFromRow(row);
  }

  @override
  Future<List<Plant>> getAll() async {
    final rows = await _database.select(_database.plants).get();
    return rows.map(_plantFromRow).toList();
  }

  Future<List<Plant>> getByPlotId(String plotId) async {
    final rows = await (_database.select(_database.plants)
          ..where((table) => table.plotId.equals(plotId)))
        .get();
    return rows.map(_plantFromRow).toList();
  }

  Future<List<Plant>> getByCropId(String cropId) async {
    final rows = await (_database.select(_database.plants)
          ..where((table) => table.cropId.equals(cropId)))
        .get();
    return rows.map(_plantFromRow).toList();
  }

  @override
  Future<String> create(Plant item) async {
    await _ensureCropExists(item.cropId);
    await _ensurePlotExists(item.plotId);

    final id = const Uuid().v4();
    await _database.into(_database.plants).insert(
          database.PlantsCompanion.insert(
            id: id,
            cropId: item.cropId,
            plotId: item.plotId,
            plantedDate: item.plantedDate,
            healthStatus: item.healthStatus,
            notes: item.notes.isEmpty ? const Value(null) : Value(item.notes),
            createdAt: item.createdAt,
            updatedAt: item.updatedAt,
          ),
        );
    return id;
  }

  @override
  Future<void> update(Plant item) async {
    await _ensureCropExists(item.cropId);
    await _ensurePlotExists(item.plotId);

    final affected = await (_database.update(_database.plants)
          ..where((table) => table.id.equals(item.id)))
        .write(
      database.PlantsCompanion(
        cropId: Value(item.cropId),
        plotId: Value(item.plotId),
        plantedDate: Value(item.plantedDate),
        healthStatus: Value(item.healthStatus),
        notes: item.notes.isEmpty ? const Value(null) : Value(item.notes),
        createdAt: Value(item.createdAt),
        updatedAt: Value(item.updatedAt),
      ),
    );
    if (affected == 0) {
      throw StateError('Plant not found: ${item.id}');
    }
  }

  @override
  Future<void> delete(String id) async {
    final affected = await (_database.delete(_database.plants)
          ..where((table) => table.id.equals(id)))
        .go();
    if (affected == 0) {
      throw StateError('Plant not found: $id');
    }
  }

  @override
  Future<void> deleteAll() async {
    await _database.delete(_database.plants).go();
  }

  @override
  Future<int> count() async {
    final countExpression = _database.plants.id.count();
    final query = _database.selectOnly(_database.plants)
      ..addColumns([countExpression]);
    final row = await query.getSingle();
    return row.read(countExpression) ?? 0;
  }

  Future<List<Observation>> getObservationsByPlantId(
    String plantId,
  ) async {
    final observations = await (_database.select(_database.observations)
          ..where((table) => table.plantId.equals(plantId))
          ..orderBy([
            (table) => OrderingTerm(
                  expression: table.observedAt,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();

    final result = <Observation>[];
    for (final row in observations) {
      final photos = await (_database.select(_database.photos)
            ..where((table) => table.observationId.equals(row.id))
            ..orderBy([
              (table) => OrderingTerm(
                    expression: table.capturedAt,
                    mode: OrderingMode.asc,
                  ),
            ])
            ..limit(1))
          .get();

      result.add(
        Observation(
          id: row.id,
          plantId: row.plantId,
          date: row.observedAt,
          photoPath: photos.isEmpty ? '' : photos.first.localPath,
          symptoms: row.symptoms ?? '',
          treatment: row.treatment ?? '',
          diseases: row.diseases,
          notes: row.notes ?? '',
          createdAt: row.createdAt,
        ),
      );
    }
    return result;
  }

  Future<String> addObservation(Observation observation) async {
    final plant = await (_database.select(_database.plants)
          ..where((table) => table.id.equals(observation.plantId)))
        .getSingleOrNull();
    if (plant == null) {
      throw StateError('Plant not found: ${observation.plantId}');
    }

    final id = const Uuid().v4();
    await _database.transaction(() async {
      await _database.into(_database.observations).insert(
            database.ObservationsCompanion.insert(
              id: id,
              plantId: observation.plantId,
              observedAt: observation.date,
              diseases: Value(observation.diseases),
              symptoms: observation.symptoms.isEmpty
                  ? const Value(null)
                  : Value(observation.symptoms),
              treatment: observation.treatment.isEmpty
                  ? const Value(null)
                  : Value(observation.treatment),
              notes: observation.notes.isEmpty
                  ? const Value(null)
                  : Value(observation.notes),
              growthStage: const Value.absent(),
              createdAt: observation.createdAt,
            ),
          );

      if (observation.photoPath.isNotEmpty) {
        await _database.into(_database.photos).insert(
              database.PhotosCompanion.insert(
                id: const Uuid().v4(),
                observationId: id,
                localPath: observation.photoPath,
                source: 'unknown',
                capturedAt: observation.date,
                createdAt: observation.createdAt,
              ),
            );
      }
    });
    return id;
  }

  Future<void> deleteObservation(String id) async {
    await (_database.delete(_database.observations)
          ..where((table) => table.id.equals(id)))
        .go();
  }

  Plant _plantFromRow(database.Plant row) {
    return Plant(
      id: row.id,
      cropId: row.cropId,
      plotId: row.plotId,
      plantedDate: row.plantedDate,
      healthStatus: row.healthStatus,
      notes: row.notes ?? '',
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  Future<void> _ensureCropExists(String cropId) async {
    final crop = await (_database.select(_database.crops)
          ..where((table) => table.id.equals(cropId)))
        .getSingleOrNull();
    if (crop == null) {
      throw StateError('Crop not found: $cropId');
    }
  }

  Future<void> _ensurePlotExists(String plotId) async {
    final plot = await (_database.select(_database.plots)
          ..where((table) => table.id.equals(plotId)))
        .getSingleOrNull();
    if (plot == null) {
      throw StateError('Plot not found: $plotId');
    }
  }
}
