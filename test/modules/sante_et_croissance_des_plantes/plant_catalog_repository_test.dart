import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_catalog_repository.dart';

void main() {
  late db.AppDatabase database;
  late PlantCatalogRepository repository;

  setUp(() async {
    database = db.AppDatabase.memory();
    repository = PlantCatalogRepository(database);
  });

  tearDown(() async => database.close());

  test('reads crops', () async {
    await database.into(database.crops).insert(
          db.CropsCompanion.insert(
            id: 'crop-1',
            name: 'Tomate',
            scientificName: 'Solanum lycopersicum',
            description: 'Culture test',
            season: 'ete',
            plantingDaysToMaturity: 90,
            category: 'legume',
            createdAt: DateTime.utc(2026),
          ),
        );

    final crops = await repository.getCrops();
    expect(crops.single.id, 'crop-1');
  });

  test('reads plots', () async {
    await database.into(database.crops).insert(
          db.CropsCompanion.insert(
            id: 'crop-1',
            name: 'Tomate',
            scientificName: 'Solanum lycopersicum',
            description: 'Culture test',
            season: 'ete',
            plantingDaysToMaturity: 90,
            category: 'legume',
            createdAt: DateTime.utc(2026),
          ),
        );
    await database.into(database.plots).insert(
          db.PlotsCompanion.insert(
            id: 'plot-1',
            name: 'Parcelle A',
            latitude: 36.8,
            longitude: 10.1,
            areaInHectares: 2.5,
            cropId: const Value('crop-1'),
            createdAt: DateTime.utc(2026),
          ),
        );

    final plots = await repository.getPlots();
    expect(plots.single.id, 'plot-1');
  });

  test('empty catalog', () async {
    expect(await repository.getCrops(), isEmpty);
    expect(await repository.getPlots(), isEmpty);
  });
}
