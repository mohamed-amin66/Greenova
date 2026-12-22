import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/observation_history_repository.dart';

void main() {
  late db.AppDatabase database;
  late ObservationHistoryRepository repository;

  setUp(() async {
    database = db.AppDatabase.memory();
    repository = ObservationHistoryRepository(database);
    await insertBaseData(database);
  });

  tearDown(() async => database.close());

  test('returns observations in descending date order', () async {
    await database.into(database.observations).insert(
          db.ObservationsCompanion.insert(
            id: 'observation-old',
            plantId: 'plant-1',
            observedAt: DateTime.utc(2025),
            createdAt: DateTime.utc(2025),
          ),
        );
    await database.into(database.observations).insert(
          db.ObservationsCompanion.insert(
            id: 'observation-new',
            plantId: 'plant-1',
            observedAt: DateTime.utc(2026),
            createdAt: DateTime.utc(2026),
          ),
        );

    final history = await repository.getByPlantId('plant-1');
    expect(history.map((entry) => entry.id), [
      'observation-new',
      'observation-old',
    ]);
  });

  test('loads photos linked to an observation', () async {
    await database.into(database.observations).insert(
          db.ObservationsCompanion.insert(
            id: 'observation-1',
            plantId: 'plant-1',
            observedAt: DateTime.utc(2026),
            createdAt: DateTime.utc(2026),
          ),
        );
    await database.into(database.photos).insert(
          db.PhotosCompanion.insert(
            id: 'photo-1',
            observationId: 'observation-1',
            localPath: '/photos/test.jpg',
            source: 'camera',
            capturedAt: DateTime.utc(2026),
            createdAt: DateTime.utc(2026),
          ),
        );

    final history = await repository.getByPlantId('plant-1');
    expect(history.single.photos.single.localPath, '/photos/test.jpg');
  });

  test('returns empty history', () async {
    expect(await repository.getByPlantId('plant-1'), isEmpty);
  });
}

Future<void> insertBaseData(db.AppDatabase database) async {
  await database.into(database.crops).insert(
        db.CropsCompanion.insert(
          id: 'crop-1',
          name: 'Tomate',
          scientificName: 'Solanum',
          description: '',
          season: '',
          plantingDaysToMaturity: 90,
          category: 'legume',
          createdAt: DateTime.utc(2026),
        ),
      );
  await database.into(database.plots).insert(
        db.PlotsCompanion.insert(
          id: 'plot-1',
          name: 'Plot',
          latitude: 0,
          longitude: 0,
          areaInHectares: 1,
          cropId: const Value('crop-1'),
          createdAt: DateTime.utc(2026),
        ),
      );
  await database.into(database.plants).insert(
        db.PlantsCompanion.insert(
          id: 'plant-1',
          cropId: 'crop-1',
          plotId: 'plot-1',
          plantedDate: DateTime.utc(2026),
          healthStatus: 'healthy',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        ),
      );
}
