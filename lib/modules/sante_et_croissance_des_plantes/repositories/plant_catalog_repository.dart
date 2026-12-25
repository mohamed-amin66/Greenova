import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/database/app_database.dart' as database;
import '../../../../shared/models/shared_models.dart' as models;

class PlantCatalogRepository {
  PlantCatalogRepository(this._database);

  final database.AppDatabase _database;

  Future<List<models.Crop>> getCrops() async {
    final rows = await _database.select(_database.crops).get();
    return rows
        .map(
          (row) => models.Crop(
            id: row.id,
            name: row.name,
            scientificName: row.scientificName,
            description: row.description,
            season: row.season,
            plantingDaysToMaturity: row.plantingDaysToMaturity,
            category: row.category,
            createdAt: row.createdAt,
          ),
        )
        .toList();
  }

  Future<List<models.PlotReference>> getPlots() async {
    final rows = await _database.select(_database.plots).get();
    return rows
        .map(
          (row) => models.PlotReference(
            id: row.id,
            name: row.name,
            latitude: row.latitude,
            longitude: row.longitude,
            areaInHectares: row.areaInHectares,
            cropId: row.cropId,
            createdAt: row.createdAt,
          ),
        )
        .toList();
  }

  String _key(String name) =>
      name.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

  void _checkName(String name, String? id, Iterable<(String, String)> entries) {
    if (name.trim().isEmpty) {
      throw const CatalogError('Le nom est obligatoire.');
    }
    if (entries.any((row) => row.$1 != id && _key(row.$2) == _key(name))) {
      throw const CatalogError('Ce nom existe déjà dans cette liste.');
    }
  }

  void _checkChanged(int count) {
    if (count != 1) {
      throw const CatalogError(
          'Cette fiche n’existe plus. Actualisez la liste.');
    }
  }

  Future<String> saveCrop(
          {String? id,
          required String name,
          required String scientificName,
          required String description,
          required String season,
          required int plantingDaysToMaturity,
          required String category}) =>
      _database.transaction(() async {
        final table = _database.crops;
        final rows = await _database.select(table).get();
        _checkName(name, id, rows.map((r) => (r.id, r.name)));
        if ([scientificName, description, season, category]
                .any((v) => v.trim().isEmpty) ||
            plantingDaysToMaturity <= 0 ||
            plantingDaysToMaturity > 0x7fffffffffffffff) {
          throw const CatalogError(
              'Complétez la fiche et indiquez une durée positive.');
        }
        final key = id ?? const Uuid().v4();
        final values = database.CropsCompanion(
            name: Value(name.trim()),
            scientificName: Value(scientificName.trim()),
            description: Value(description.trim()),
            season: Value(season.trim()),
            plantingDaysToMaturity: Value(plantingDaysToMaturity),
            category: Value(category.trim()));
        if (id == null) {
          await _database.into(table).insert(values.copyWith(
              id: Value(key), createdAt: Value(DateTime.now())));
        } else {
          _checkChanged(await (_database.update(table)
                ..where((r) => r.id.equals(id)))
              .write(values));
        }
        return key;
      });

  Future<String> savePlot(
          {String? id,
          required String name,
          required double latitude,
          required double longitude,
          required double areaInHectares,
          required String? cropId}) =>
      _database.transaction(() async {
        final table = _database.plots;
        final rows = await _database.select(table).get();
        _checkName(name, id, rows.map((r) => (r.id, r.name)));
        if (!latitude.isFinite ||
            latitude.abs() > 90 ||
            !longitude.isFinite ||
            longitude.abs() > 180 ||
            !areaInHectares.isFinite ||
            areaInHectares <= 0) {
          throw const CatalogError('Coordonnées ou superficie invalides.');
        }
        if (cropId != null &&
            await (_database.select(_database.crops)
                      ..where((r) => r.id.equals(cropId)))
                    .getSingleOrNull() ==
                null) {
          throw const CatalogError('La culture sélectionnée n’existe plus.');
        }
        final key = id ?? const Uuid().v4();
        final values = database.PlotsCompanion(
            name: Value(name.trim()),
            latitude: Value(latitude),
            longitude: Value(longitude),
            areaInHectares: Value(areaInHectares),
            cropId: Value(cropId),
            updatedAt: Value(DateTime.now()));
        if (id == null) {
          await _database.into(table).insert(values.copyWith(
              id: Value(key), createdAt: Value(DateTime.now())));
        } else {
          _checkChanged(await (_database.update(table)
                ..where((r) => r.id.equals(id)))
              .write(values));
        }
        return key;
      });

  Future<void> deleteCrop(String id) => _database.transaction(() async {
        // SQLite would silently clear Plots.cropId via ON DELETE SET NULL.
        final plots = await (_database.select(_database.plots)
              ..where((r) => r.cropId.equals(id))
              ..limit(1))
            .get();
        final plants = await (_database.select(_database.plants)
              ..where((r) => r.cropId.equals(id))
              ..limit(1))
            .get();
        if (plants.isNotEmpty || plots.isNotEmpty) {
          final links = [
            if (plants.isNotEmpty) 'des plantes',
            if (plots.isNotEmpty) 'des parcelles'
          ];
          throw CatalogError(
              'Suppression impossible. Cette culture est liée à ${links.join(" et à ")}. Modifiez ces associations d’abord.');
        }
        _checkChanged(await (_database.delete(_database.crops)
              ..where((r) => r.id.equals(id)))
            .go());
      });

  Future<void> deletePlot(String id) => _database.transaction(() async {
        final plants = await (_database.select(_database.plants)
              ..where((r) => r.plotId.equals(id))
              ..limit(1))
            .get();
        if (plants.isNotEmpty) {
          throw const CatalogError(
              'Suppression impossible. Déplacez d’abord les plantes de cette parcelle.');
        }
        _checkChanged(await (_database.delete(_database.plots)
              ..where((r) => r.id.equals(id)))
            .go());
      });
}

class CatalogError implements Exception {
  const CatalogError(this.message);
  final String message;
  @override
  String toString() => message;
}
