import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/health_demo_data_service.dart';

void main() {
  late db.AppDatabase database;
  late HealthDemoDataService service;

  setUp(() async {
    database = db.AppDatabase.memory();
    service = HealthDemoDataService(database);
  });

  tearDown(() async {
    await database.close();
  });

  test('loadDemoData creates 7 crops, 4 plots, 8 plants, 5 observations', () async {
    final result = await service.loadDemoData();

    expect(result.cropsCreated, 7);
    expect(result.plotsCreated, 4);
    expect(result.plantsCreated, 8);
    expect(result.observationsCreated, 5);

    final crops = await database.select(database.crops).get();
    final plots = await database.select(database.plots).get();
    final plants = await database.select(database.plants).get();
    final observations = await database.select(database.observations).get();

    expect(crops, hasLength(7));
    expect(plots, hasLength(4));
    expect(plants, hasLength(8));
    expect(observations, hasLength(5));
  });

  test('verifies relations between plants, crops and plots', () async {
    await service.loadDemoData();

    final crops = await database.select(database.crops).get();
    final plots = await database.select(database.plots).get();
    final plants = await database.select(database.plants).get();

    final cropIds = crops.map((c) => c.id).toSet();
    final plotIds = plots.map((p) => p.id).toSet();

    for (final plant in plants) {
      expect(cropIds.contains(plant.cropId), isTrue,
          reason: 'Plant ${plant.id} must reference a valid crop');
      expect(plotIds.contains(plant.plotId), isTrue,
          reason: 'Plant ${plant.id} must reference a valid plot');
      expect(['healthy', 'sick', 'treated', 'unknown'].contains(plant.healthStatus), isTrue);
    }
  });

  test('verifies observation creation and plant linkage', () async {
    await service.loadDemoData();

    final plants = await database.select(database.plants).get();
    final plantIds = plants.map((p) => p.id).toSet();

    final observations = await database.select(database.observations).get();
    expect(observations, hasLength(5));

    for (final obs in observations) {
      expect(plantIds.contains(obs.plantId), isTrue,
          reason: 'Observation ${obs.id} must reference a valid plant');
      expect(obs.notes, contains('[DEMO]'));
    }
  });

  test('prevents duplicates when loaded twice', () async {
    final firstResult = await service.loadDemoData();
    expect(firstResult.cropsCreated, 7);

    final secondResult = await service.loadDemoData();
    expect(secondResult.cropsCreated, 0);
    expect(secondResult.plotsCreated, 0);
    expect(secondResult.plantsCreated, 0);
    expect(secondResult.observationsCreated, 0);

    final crops = await database.select(database.crops).get();
    final plots = await database.select(database.plots).get();
    final plants = await database.select(database.plants).get();
    final observations = await database.select(database.observations).get();

    expect(crops, hasLength(7));
    expect(plots, hasLength(4));
    expect(plants, hasLength(8));
    expect(observations, hasLength(5));
  });

  test('preserves existing real data when loading and deleting demo data', () async {
    final now = DateTime.now();
    await database.into(database.crops).insert(
          db.CropsCompanion.insert(
            id: 'real_crop_1',
            name: 'Maïs',
            scientificName: 'Zea mays',
            description: 'Culture réelle',
            season: 'Été',
            plantingDaysToMaturity: 90,
            category: 'Céréale',
            createdAt: now,
          ),
        );
    await database.into(database.plots).insert(
          db.PlotsCompanion.insert(
            id: 'real_plot_1',
            name: 'Champ Principal',
            latitude: 45.0,
            longitude: 2.0,
            areaInHectares: 10.0,
            cropId: const Value('real_crop_1'),
            createdAt: now,
          ),
        );
    await database.into(database.plants).insert(
          db.PlantsCompanion.insert(
            id: 'real_plant_1',
            cropId: 'real_crop_1',
            plotId: 'real_plot_1',
            plantedDate: now,
            healthStatus: 'healthy',
            notes: const Value('Plante de test réelle'),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await database.into(database.observations).insert(
          db.ObservationsCompanion.insert(
            id: 'real_obs_1',
            plantId: 'real_plant_1',
            observedAt: now,
            notes: const Value('Observation réelle'),
            createdAt: now,
          ),
        );

    await service.loadDemoData();

    final deleteResult = await service.deleteDemoData();
    expect(deleteResult.success, isTrue);
    expect(deleteResult.cropsDeleted, 7);
    expect(deleteResult.plotsDeleted, 4);
    expect(deleteResult.plantsDeleted, 8);
    expect(deleteResult.observationsDeleted, 5);

    final realCrops = await (database.select(database.crops)..where((t) => t.id.equals('real_crop_1'))).get();
    final realPlots = await (database.select(database.plots)..where((t) => t.id.equals('real_plot_1'))).get();
    final realPlants = await (database.select(database.plants)..where((t) => t.id.equals('real_plant_1'))).get();
    final realObs = await (database.select(database.observations)..where((t) => t.id.equals('real_obs_1'))).get();

    expect(realCrops, hasLength(1));
    expect(realPlots, hasLength(1));
    expect(realPlants, hasLength(1));
    expect(realObs, hasLength(1));
  });

  test('refuses deletion if real plant depends on demo crop', () async {
    await service.loadDemoData();

    final now = DateTime.now();
    await database.into(database.plants).insert(
          db.PlantsCompanion.insert(
            id: 'real_plant_linked_to_demo_crop',
            cropId: 'demo_crop_tomate',
            plotId: 'demo_plot_nord',
            plantedDate: now,
            healthStatus: 'healthy',
            createdAt: now,
            updatedAt: now,
          ),
        );

    final deleteResult = await service.deleteDemoData();
    expect(deleteResult.success, isFalse);
    expect(deleteResult.errorMessage, contains('Suppression annulée'));
  });

  test('persists demo data across database close and reopen', () async {
    final tempDir = Directory.systemTemp.createTempSync('drift_test_');
    final dbFile = File('${tempDir.path}/test_persist.sqlite');

    try {
      final db1 = db.AppDatabase(NativeDatabase(dbFile));
      final service1 = HealthDemoDataService(db1);
      await service1.loadDemoData();
      await db1.close();

      final db2 = db.AppDatabase(NativeDatabase(dbFile));
      final crops = await db2.select(db2.crops).get();
      final plots = await db2.select(db2.plots).get();
      final plants = await db2.select(db2.plants).get();
      final obs = await db2.select(db2.observations).get();

      expect(crops, hasLength(7));
      expect(plots, hasLength(4));
      expect(plants, hasLength(8));
      expect(obs, hasLength(5));

      await db2.close();
    } finally {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    }
  });
}
