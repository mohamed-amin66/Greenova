import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/repositories/base_repository.dart';
import '../models/plot_models.dart';

/// Culture proposée dans le formulaire d'une parcelle.
typedef CropOption = ({String id, String name});

/// La parcelle porte encore des plantes suivies dans le module Santé.
class PlotInUseException implements Exception {
  const PlotInUseException();

  @override
  String toString() => 'Suppression impossible. Déplacez ou supprimez '
      'd’abord les plantes de cette parcelle.';
}

class PlotRepository extends BaseRepository<Plot> {
  final AppDatabase _database;

  PlotRepository({AppDatabase? database})
      : _database = database ?? AppDatabase();

  @override
  Future<Plot?> getById(String id) async {
    final query = _database.select(_database.plots)
      ..where((table) => table.id.equals(id));

    final row = await query.getSingleOrNull();

    if (row == null) return null;

    return _loadPlotWithRelations(row);
  }

  @override
  Future<List<Plot>> getAll() async {
    final rows = await _database.select(_database.plots).get();

    final plots = <Plot>[];

    for (final row in rows) {
      plots.add(await _loadPlotWithRelations(row));
    }

    return plots;
  }

  /// Cultures partagées avec le module Santé, par ordre alphabétique.
  Future<List<CropOption>> getCrops() async {
    final query = _database.select(_database.crops)
      ..orderBy([(table) => OrderingTerm.asc(table.name)]);

    final rows = await query.get();

    return [for (final row in rows) (id: row.id, name: row.name)];
  }

  Future<List<Plot>> getByCropId(String cropId) async {
    final query = _database.select(_database.plots)
      ..where((table) => table.cropId.equals(cropId));

    final rows = await query.get();
    final plots = <Plot>[];

    for (final row in rows) {
      plots.add(await _loadPlotWithRelations(row));
    }

    return plots;
  }

  @override
  Future<String> create(Plot item) async {
    final id = generateId();
    final now = DateTime.now();

    final plot = item.copyWith(
      id: id,
      updatedAt: now,
    );

    await _database.transaction(() async {
      await _database.into(_database.plots).insert(
            PlotsCompanion.insert(
              id: plot.id,
              name: plot.name,
              cropId: Value(
                plot.cropId.isEmpty ? null : plot.cropId,
              ),
              areaInHectares: plot.areaInHectares,
              latitude: plot.latitude,
              longitude: plot.longitude,
              createdAt: plot.createdAt,
              updatedAt: Value(plot.updatedAt),
            ),
          );

      for (final point in plot.points) {
        await _database.into(_database.plotPoints).insert(
              PlotPointsCompanion.insert(
                id: point.id,
                plotId: id,
                latitude: point.latitude,
                longitude: point.longitude,
                altitude: Value(point.altitude),
                accuracy: Value(point.accuracy),
                timestamp: point.timestamp,
              ),
            );
      }

      if (plot.terrain != null) {
        final terrain = plot.terrain!;

        await _database.into(_database.terrainMeasurements).insert(
              TerrainMeasurementsCompanion.insert(
                id: terrain.id,
                plotId: id,
                slope: terrain.slope,
                direction: terrain.direction,
                measurementsJson: jsonEncode(terrain.measurements),
                timestamp: terrain.timestamp,
              ),
            );
      }
    });

    return id;
  }

  @override
  Future<void> update(Plot item) async {
    await _database.transaction(() async {
      final updatedRows = await (_database.update(_database.plots)
            ..where((table) => table.id.equals(item.id)))
          .write(
        PlotsCompanion(
          name: Value(item.name),
          cropId: Value(
            item.cropId.isEmpty ? null : item.cropId,
          ),
          areaInHectares: Value(item.areaInHectares),
          latitude: Value(item.latitude),
          longitude: Value(item.longitude),
          updatedAt: Value(DateTime.now()),
        ),
      );

      if (updatedRows == 0) return;

      await (_database.delete(_database.plotPoints)
            ..where((table) => table.plotId.equals(item.id)))
          .go();

      await (_database.delete(_database.terrainMeasurements)
            ..where((table) => table.plotId.equals(item.id)))
          .go();

      for (final point in item.points) {
        await _database.into(_database.plotPoints).insert(
              PlotPointsCompanion.insert(
                id: point.id,
                plotId: item.id,
                latitude: point.latitude,
                longitude: point.longitude,
                altitude: Value(point.altitude),
                accuracy: Value(point.accuracy),
                timestamp: point.timestamp,
              ),
            );
      }

      if (item.terrain != null) {
        final terrain = item.terrain!;

        await _database.into(_database.terrainMeasurements).insert(
              TerrainMeasurementsCompanion.insert(
                id: terrain.id,
                plotId: item.id,
                slope: terrain.slope,
                direction: terrain.direction,
                measurementsJson: jsonEncode(terrain.measurements),
                timestamp: terrain.timestamp,
              ),
            );
      }
    });
  }

  @override
  Future<void> delete(String id) async {
    await _database.transaction(() async {
      final plant = await (_database.select(_database.plants)
            ..where((table) => table.plotId.equals(id))
            ..limit(1))
          .getSingleOrNull();

      if (plant != null) throw const PlotInUseException();

      await (_database.delete(_database.plotPoints)
            ..where((table) => table.plotId.equals(id)))
          .go();

      await (_database.delete(_database.terrainMeasurements)
            ..where((table) => table.plotId.equals(id)))
          .go();

      await (_database.delete(_database.plots)
            ..where((table) => table.id.equals(id)))
          .go();
    });
  }

  @override
  Future<void> deleteAll() async {
    await _database.transaction(() async {
      await _database.delete(_database.plotPoints).go();
      await _database.delete(_database.terrainMeasurements).go();
      await _database.delete(_database.plots).go();
    });
  }

  @override
  Future<int> count() async {
    final countExpression = _database.plots.id.count();

    final query = _database.selectOnly(_database.plots)
      ..addColumns([countExpression]);

    final result = await query.getSingle();

    return result.read(countExpression) ?? 0;
  }

  Future<Plot> _loadPlotWithRelations(PlotRow row) async {
    final pointsQuery = _database.select(_database.plotPoints)
      ..where((table) => table.plotId.equals(row.id))
      ..orderBy([
        (table) => OrderingTerm.asc(table.timestamp),
      ]);

    final pointRows = await pointsQuery.get();

    final points = pointRows.map((point) {
      return GPSPoint(
        id: point.id,
        plotId: point.plotId,
        latitude: point.latitude,
        longitude: point.longitude,
        altitude: point.altitude,
        accuracy: point.accuracy,
        timestamp: point.timestamp,
      );
    }).toList();

    final terrainQuery = _database.select(_database.terrainMeasurements)
      ..where((table) => table.plotId.equals(row.id));

    final terrainRow = await terrainQuery.getSingleOrNull();

    TerrainData? terrain;

    if (terrainRow != null) {
      final decodedMeasurements =
          jsonDecode(terrainRow.measurementsJson) as List<dynamic>;

      terrain = TerrainData(
        id: terrainRow.id,
        plotId: terrainRow.plotId,
        slope: terrainRow.slope,
        direction: terrainRow.direction,
        measurements: decodedMeasurements
            .map((value) => (value as num).toDouble())
            .toList(),
        timestamp: terrainRow.timestamp,
      );
    }

    return Plot(
      id: row.id,
      name: row.name,
      cropId: row.cropId ?? '',
      areaInHectares: row.areaInHectares,
      latitude: row.latitude,
      longitude: row.longitude,
      points: points,
      terrain: terrain,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt ?? row.createdAt,
    );
  }
}
