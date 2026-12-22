import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/prediction_repository.dart';

void main() {
  late db.AppDatabase database;
  late PredictionRepository repository;
  setUp(() async {
    database = db.AppDatabase.memory();
    repository = PredictionRepository(database);
    await database.into(database.crops).insert(db.CropsCompanion.insert(
        id: 'c',
        name: 'Tomate',
        scientificName: 'Tomato',
        description: '',
        season: 'été',
        plantingDaysToMaturity: 80,
        category: 'fruit',
        createdAt: DateTime.utc(2026)));
    await database.into(database.plots).insert(db.PlotsCompanion.insert(
        id: 'p',
        name: 'Nord',
        latitude: 0,
        longitude: 0,
        areaInHectares: 1,
        createdAt: DateTime.utc(2026)));
    await database.into(database.plants).insert(db.PlantsCompanion.insert(
        id: 'x',
        cropId: 'c',
        plotId: 'p',
        plantedDate: DateTime.utc(2026),
        healthStatus: 'unknown',
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026)));
  });
  tearDown(() async => database.close());
  test('saves linked indicative prediction and reads it from SQLite', () async {
    final date = DateTime.utc(2026, 4);
    await repository.save(
        plantId: 'x',
        photoPath: '/private/leaf.jpg',
        label: 'tomato_healthy',
        confidence: .88,
        modelName: 'Plantulus Doctor',
        modelVersion: 'test',
        analyzedAt: date);
    final rows = await repository.getAll();
    expect(rows.single.plantId, 'x');
    expect(rows.single.cropName, 'Tomate');
    expect(rows.single.plotName, 'Nord');
    expect(rows.single.photoPath, '/private/leaf.jpg');
    expect(rows.single.score, .88);
    expect(
        (await database.select(database.predictions).getSingle()).isIndicative,
        isTrue);
  });
  test('prediction, photo and observation insert atomically', () async {
    await expectLater(
        repository.save(
            plantId: 'missing',
            photoPath: '/x',
            label: 'class',
            confidence: .5,
            modelName: 'm',
            modelVersion: 'v',
            analyzedAt: DateTime.now()),
        throwsStateError);
    expect(await database.select(database.observations).get(), isEmpty);
    expect(await database.select(database.photos).get(), isEmpty);
    expect(await database.select(database.predictions).get(), isEmpty);
  });
}
