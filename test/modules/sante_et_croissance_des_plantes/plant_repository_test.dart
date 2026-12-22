import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_models.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';

void main() {
  late db.AppDatabase database;
  late PlantRepository repository;

  setUp(() async {
    database = db.AppDatabase.memory();
    await insertCropAndPlot(database);
    repository = PlantRepository(database);
  });

  tearDown(() async {
    await database.close();
  });

  test('constructs with AppDatabase', () {
    expect(repository, isA<PlantRepository>());
  });

  test('creates plant and generates identifier', () async {
    final id = await repository.create(testPlant());
    expect(id, isNotEmpty);
    expect((await repository.getById(id))?.id, id);
  });

  test('reads plant by identifier and all plants', () async {
    final id = await repository.create(testPlant());
    expect((await repository.getById(id))?.cropId, 'crop-1');
    expect(await repository.getAll(), hasLength(1));
  });

  test('filters plants by plot and crop', () async {
    await repository.create(testPlant());
    expect(await repository.getByPlotId('plot-1'), hasLength(1));
    expect(await repository.getByCropId('crop-1'), hasLength(1));
  });

  test('updates plant', () async {
    final id = await repository.create(testPlant());
    await repository.update(testPlant(id: id, healthStatus: 'treated'));
    expect((await repository.getById(id))?.healthStatus, 'treated');
  });

  test('deletes plant', () async {
    final id = await repository.create(testPlant());
    await repository.delete(id);
    expect(await repository.getById(id), isNull);
  });

  test('deletes all plants and counts', () async {
    await repository.create(testPlant());
    expect(await repository.count(), 1);
    await repository.deleteAll();
    expect(await repository.count(), 0);
  });

  test('rejects missing crop', () async {
    expect(
      repository.create(testPlant(cropId: 'missing-crop')),
      throwsStateError,
    );
  });

  test('rejects missing plot', () async {
    expect(
      repository.create(testPlant(plotId: 'missing-plot')),
      throwsStateError,
    );
  });

  test('creates, reads and deletes observation', () async {
    final plantId = await repository.create(testPlant());
    final observation = testObservation(plantId);
    final id = await repository.addObservation(observation);
    expect((await repository.getObservationsByPlantId(plantId)).single.id, id);
    await repository.deleteObservation(id);
    expect(await repository.getObservationsByPlantId(plantId), isEmpty);
  });

  test('persists photo linked to observation', () async {
    final plantId = await repository.create(testPlant());
    await repository.addObservation(
      testObservation(plantId, photoPath: '/tmp/photo.jpg'),
    );
    final observations = await repository.getObservationsByPlantId(plantId);
    expect(observations.single.photoPath, '/tmp/photo.jpg');
  });

  test('observation and photo insertion is atomic', () async {
    final plantId = await repository.create(testPlant());
    await database.customStatement(
      "CREATE TRIGGER fail_photo BEFORE INSERT ON photos BEGIN SELECT RAISE(FAIL, 'photo failure'); END;",
    );

    await expectLater(
      repository.addObservation(
        testObservation(plantId, photoPath: '/tmp/photo.jpg'),
      ),
      throwsA(anything),
    );
    expect(await repository.getObservationsByPlantId(plantId), isEmpty);
  });

  test('preserves multiple diseases on an observation', () async {
    final plantId = await repository.create(testPlant());
    const diseases = ['Rouille', 'Mildiou'];
    await repository.addObservation(
      testObservation(plantId).copyWith(diseases: diseases),
    );
    expect((await repository.getObservationsByPlantId(plantId)).single.diseases, diseases);
  });

  test('respects cascade and restrict relations', () async {
    final plantId = await repository.create(testPlant());
    await repository.addObservation(
      testObservation(plantId, photoPath: '/tmp/photo.jpg'),
    );
    await repository.delete(plantId);
    expect(await repository.getObservationsByPlantId(plantId), isEmpty);

    await repository.create(testPlant());
    await expectLater(
      (database.delete(database.crops)
            ..where((table) => table.id.equals('crop-1')))
          .go(),
      throwsA(anything),
    );
  });
}

Future<void> insertCropAndPlot(db.AppDatabase database) async {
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
}

Plant testPlant({
  String id = '',
  String cropId = 'crop-1',
  String plotId = 'plot-1',
  String healthStatus = 'healthy',
}) {
  final now = DateTime.utc(2026);
  return Plant(
    id: id,
    cropId: cropId,
    plotId: plotId,
    plantedDate: now,
    healthStatus: healthStatus,
    notes: '',
    createdAt: now,
    updatedAt: now,
  );
}

Observation testObservation(
  String plantId, {
  String photoPath = '',
}) {
  final now = DateTime.utc(2026);
  return Observation(
    id: '',
    plantId: plantId,
    date: now,
    photoPath: photoPath,
    symptoms: '',
    treatment: '',
    diseases: const [],
    notes: '',
    createdAt: now,
  );
}
