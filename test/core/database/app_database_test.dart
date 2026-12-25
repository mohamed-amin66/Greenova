import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart';
import 'package:path/path.dart' as p;

void main() {
  test('upgrades v1 observations without losing notes', () async {
    final db = AppDatabase(NativeDatabase.memory(setup: (sqlite) {
      sqlite.execute('''CREATE TABLE observations (
        id TEXT PRIMARY KEY, plant_id TEXT NOT NULL, observed_at INTEGER NOT NULL,
        symptoms TEXT, treatment TEXT, notes TEXT, growth_stage TEXT,
        created_at INTEGER NOT NULL)''');
      sqlite.execute("INSERT INTO observations VALUES "
          "('o1','p1',1,NULL,NULL,'Suivi',NULL,1)");
      sqlite.execute('PRAGMA user_version = 1');
    }));
    addTearDown(db.close);
    final row = await db.select(db.observations).getSingle();
    expect(row.notes, 'Suivi');
    expect(row.diseases, isEmpty);
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), 3);
  });

  test('upgrades the v2 health schema with parcel detail tables', () async {
    final db = AppDatabase(NativeDatabase.memory(setup: (sqlite) {
      sqlite.execute('''CREATE TABLE plots (
        id TEXT PRIMARY KEY, name TEXT NOT NULL, latitude REAL NOT NULL,
        longitude REAL NOT NULL, area_in_hectares REAL NOT NULL,
        crop_id TEXT, created_at INTEGER NOT NULL)''');
      sqlite.execute(
          "INSERT INTO plots VALUES ('plot-1','Parcelle',1,2,3,NULL,1)");
      sqlite.execute('PRAGMA user_version = 2');
    }));
    addTearDown(db.close);

    final plot = await db.select(db.plots).getSingle();
    expect(plot.id, 'plot-1');
    expect(plot.updatedAt, isA<DateTime>());
    expect(await db.select(db.plotPoints).get(), isEmpty);
    expect(await db.select(db.terrainMeasurements).get(), isEmpty);
  });

  test('refuses a newer schema without changing its version', () async {
    final directory = await Directory.systemTemp.createTemp('greenova_version');
    addTearDown(() => directory.delete(recursive: true));
    final file = File(p.join(directory.path, 'greenova.sqlite'));
    final initial = AppDatabase(NativeDatabase(file));
    final version =
        await initial.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), 3);
    await initial.customStatement('PRAGMA user_version = 4');
    await initial.close();

    for (var attempt = 0; attempt < 2; attempt++) {
      final reopened = AppDatabase(NativeDatabase(file));
      try {
        await expectLater(
          reopened.customSelect('SELECT 1').get(),
          throwsA(isA<StateError>().having(
            (error) => error.message,
            'migration',
            contains('4 → 3'),
          )),
        );
      } finally {
        await reopened.close();
      }
    }
  });

  group('AppDatabase', () {
    late AppDatabase database;

    setUp(() {
      database = AppDatabase.memory();
    });

    tearDown(() async {
      await database.close();
    });

    test('opens and enables foreign keys', () async {
      await database.customSelect('PRAGMA foreign_keys').get();
      final row =
          await database.customSelect('PRAGMA foreign_keys').getSingle();
      expect(row.read<int>('foreign_keys'), 1);
    });

    test('inserts and reads a crop', () async {
      await database.into(database.crops).insert(
            CropsCompanion.insert(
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

      final crops = await database.select(database.crops).get();
      expect(crops.single.name, 'Tomate');
    });

    test('inserts and reads a plot', () async {
      await database.into(database.crops).insert(
            crop('crop-1'),
          );
      await database.into(database.plots).insert(
            PlotsCompanion.insert(
              id: 'plot-1',
              name: 'Parcelle A',
              latitude: 36.8,
              longitude: 10.1,
              areaInHectares: 2.5,
              cropId: const Value('crop-1'),
              createdAt: DateTime.utc(2026),
            ),
          );

      final plots = await database.select(database.plots).get();
      expect(plots.single.name, 'Parcelle A');
    });

    test('inserts a plant', () async {
      await insertCropAndPlot(database);
      await database.into(database.plants).insert(plant('plant-1'));

      expect(
          (await database.select(database.plants).get()).single.id, 'plant-1');
    });

    test('rejects a missing crop', () async {
      await database.into(database.plots).insert(
            PlotsCompanion.insert(
              id: 'plot-1',
              name: 'Parcelle A',
              latitude: 36.8,
              longitude: 10.1,
              areaInHectares: 2.5,
              createdAt: DateTime.utc(2026),
            ),
          );

      expect(
        database.into(database.plants).insert(
              PlantsCompanion.insert(
                id: 'plant-1',
                cropId: 'missing-crop',
                plotId: 'plot-1',
                plantedDate: DateTime.utc(2026),
                healthStatus: 'healthy',
                createdAt: DateTime.utc(2026),
                updatedAt: DateTime.utc(2026),
              ),
            ),
        throwsA(anything),
      );
    });

    test('rejects a missing plot', () async {
      await database.into(database.crops).insert(crop('crop-1'));

      expect(
        database.into(database.plants).insert(
              PlantsCompanion.insert(
                id: 'plant-1',
                cropId: 'crop-1',
                plotId: 'missing-plot',
                plantedDate: DateTime.utc(2026),
                healthStatus: 'healthy',
                createdAt: DateTime.utc(2026),
                updatedAt: DateTime.utc(2026),
              ),
            ),
        throwsA(anything),
      );
    });

    test('stores several observations for a plant', () async {
      await insertCropAndPlot(database);
      await database.into(database.plants).insert(plant('plant-1'));
      await database.into(database.observations).insert(
            observation('observation-1', 'plant-1'),
          );
      await database.into(database.observations).insert(
            observation('observation-2', 'plant-1'),
          );

      final observations = await database.select(database.observations).get();
      expect(observations.length, 2);
    });

    test('stores several photos for an observation', () async {
      await insertPlantWithObservation(database);
      await database
          .into(database.photos)
          .insert(photo('photo-1', 'observation-1'));
      await database
          .into(database.photos)
          .insert(photo('photo-2', 'observation-1'));

      expect((await database.select(database.photos).get()).length, 2);
    });

    test('stores prediction with photo', () async {
      await insertPlantWithObservation(database);
      await database
          .into(database.photos)
          .insert(photo('photo-1', 'observation-1'));
      await database.into(database.predictions).insert(
            PredictionsCompanion.insert(
              id: 'prediction-1',
              observationId: 'observation-1',
              photoId: const Value('photo-1'),
              resultLabel: 'healthy',
              confidence: 0.9,
              modelName: 'greenova-model',
              modelVersion: '1',
              analyzedAt: DateTime.utc(2026),
              isIndicative: true,
            ),
          );

      expect((await database.select(database.predictions).get()).single.photoId,
          'photo-1');
    });

    test('stores prediction without photo', () async {
      await insertPlantWithObservation(database);
      await database.into(database.predictions).insert(
            PredictionsCompanion.insert(
              id: 'prediction-1',
              observationId: 'observation-1',
              resultLabel: 'healthy',
              confidence: 0.5,
              modelName: 'greenova-model',
              modelVersion: '1',
              analyzedAt: DateTime.utc(2026),
              isIndicative: true,
            ),
          );

      expect((await database.select(database.predictions).get()).single.photoId,
          null);
    });

    test('rejects confidence outside 0 and 1', () async {
      await insertPlantWithObservation(database);

      for (final confidence in [-0.1, 1.1]) {
        expect(
          database.into(database.predictions).insert(
                PredictionsCompanion.insert(
                  id: 'prediction-${confidence.toString()}',
                  observationId: 'observation-1',
                  resultLabel: 'healthy',
                  confidence: confidence,
                  modelName: 'greenova-model',
                  modelVersion: '1',
                  analyzedAt: DateTime.utc(2026),
                  isIndicative: true,
                ),
              ),
          throwsA(anything),
        );
      }
    });

    test('restricts deletion of crops and plots referenced by plants',
        () async {
      await insertCropAndPlot(database);
      await database.into(database.plants).insert(plant('plant-1'));

      expect(database.delete(database.crops).go(), throwsA(anything));
      expect(database.delete(database.plots).go(), throwsA(anything));
    });

    test('cascades plant observations and their photos/predictions', () async {
      await insertPlantWithObservation(database);
      await database
          .into(database.photos)
          .insert(photo('photo-1', 'observation-1'));
      await database.into(database.predictions).insert(
            PredictionsCompanion.insert(
              id: 'prediction-1',
              observationId: 'observation-1',
              photoId: const Value('photo-1'),
              resultLabel: 'healthy',
              confidence: 0.8,
              modelName: 'greenova-model',
              modelVersion: '1',
              analyzedAt: DateTime.utc(2026),
              isIndicative: true,
            ),
          );

      await (database.delete(database.plants)
            ..where((table) => table.id.equals('plant-1')))
          .go();

      expect(await database.select(database.observations).get(), isEmpty);
      expect(await database.select(database.photos).get(), isEmpty);
      expect(await database.select(database.predictions).get(), isEmpty);
    });

    test('sets prediction photo reference to null when photo is deleted',
        () async {
      await insertPlantWithObservation(database);
      await database
          .into(database.photos)
          .insert(photo('photo-1', 'observation-1'));
      await database.into(database.predictions).insert(
            PredictionsCompanion.insert(
              id: 'prediction-1',
              observationId: 'observation-1',
              photoId: const Value('photo-1'),
              resultLabel: 'healthy',
              confidence: 0.8,
              modelName: 'greenova-model',
              modelVersion: '1',
              analyzedAt: DateTime.utc(2026),
              isIndicative: true,
            ),
          );

      await (database.delete(database.photos)
            ..where((table) => table.id.equals('photo-1')))
          .go();

      expect((await database.select(database.predictions).get()).single.photoId,
          null);
    });
  });

  test('persists data after file database closes and reopens', () async {
    final directory =
        await Directory.systemTemp.createTemp('greenova_drift_test');
    final file = File(p.join(directory.path, 'greenova.sqlite'));
    final first = AppDatabase(NativeDatabase(file));
    await first.into(first.crops).insert(crop('crop-file'));
    await first.close();

    final second = AppDatabase(NativeDatabase(file));
    final crops = await second.select(second.crops).get();
    expect(crops.single.id, 'crop-file');
    await second.close();
    await directory.delete(recursive: true);
  });
}

CropsCompanion crop(String id) => CropsCompanion.insert(
      id: id,
      name: 'Tomate',
      scientificName: 'Solanum lycopersicum',
      description: 'Culture test',
      season: 'ete',
      plantingDaysToMaturity: 90,
      category: 'legume',
      createdAt: DateTime.utc(2026),
    );

Future<void> insertCropAndPlot(AppDatabase database) async {
  await database.into(database.crops).insert(crop('crop-1'));
  await database.into(database.plots).insert(
        PlotsCompanion.insert(
          id: 'plot-1',
          name: 'Parcelle A',
          latitude: 36.8,
          longitude: 10.1,
          areaInHectares: 2.5,
          cropId: const Value('crop-1'),
          createdAt: DateTime.utc(2026),
        ),
      );
}

PlantsCompanion plant(String id) => PlantsCompanion.insert(
      id: id,
      cropId: 'crop-1',
      plotId: 'plot-1',
      plantedDate: DateTime.utc(2026),
      healthStatus: 'healthy',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

ObservationsCompanion observation(String id, String plantId) =>
    ObservationsCompanion.insert(
      id: id,
      plantId: plantId,
      observedAt: DateTime.utc(2026),
      createdAt: DateTime.utc(2026),
    );

PhotosCompanion photo(String id, String observationId) =>
    PhotosCompanion.insert(
      id: id,
      observationId: observationId,
      localPath: '/tmp/$id.jpg',
      source: 'camera',
      capturedAt: DateTime.utc(2026),
      createdAt: DateTime.utc(2026),
    );

Future<void> insertPlantWithObservation(AppDatabase database) async {
  await insertCropAndPlot(database);
  await database.into(database.plants).insert(plant('plant-1'));
  await database
      .into(database.observations)
      .insert(observation('observation-1', 'plant-1'));
}
