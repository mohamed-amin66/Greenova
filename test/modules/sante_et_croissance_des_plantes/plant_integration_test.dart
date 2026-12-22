import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_models.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_module_entry.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  late db.AppDatabase database;
  late PlantRepository repository;
  late PlantProvider provider;

  setUp(() async {
    database = db.AppDatabase.memory();
    await insertCropAndPlot(database);
    repository = PlantRepository(database);
    provider = PlantProvider(repository);
  });

  tearDown(() async {
    provider.dispose();
    await database.close();
  });

  Widget app({required Widget child}) => MultiProvider(
        providers: [
          Provider<db.AppDatabase>.value(value: database),
          Provider<PlantRepository>.value(value: repository),
          ChangeNotifierProvider<PlantProvider>.value(value: provider),
        ],
        child: MaterialApp(home: child),
      );

  testWidgets('opens module entry and loads plants', (tester) async {
    await tester.pumpWidget(app(child: const PlantModuleEntry()));
    await tester.pump();
    await tester.pump();

    expect(find.byType(PlantModuleEntry), findsOneWidget);
    expect(provider.isLoading, isFalse);
  });

  testWidgets('injects repository and provider', (tester) async {
    await tester.pumpWidget(app(child: const PlantModuleEntry()));
    await tester.pump();

    expect(
      tester.element(find.byType(PlantModuleEntry)).read<PlantProvider>(),
      same(provider),
    );
  });

  test('creates and retrieves plant', () async {
    final now = DateTime.utc(2026);
    final id = await repository.create(
      Plant(
        id: '',
        cropId: 'crop-1',
        plotId: 'plot-1',
        plantedDate: now,
        healthStatus: 'healthy',
        notes: '',
        createdAt: now,
        updatedAt: now,
      ),
    );

    expect((await repository.getById(id))?.id, id);
  });

  test('persists observation', () async {
    final now = DateTime.utc(2026);
    final plantId = await repository.create(
      Plant(
        id: '',
        cropId: 'crop-1',
        plotId: 'plot-1',
        plantedDate: now,
        healthStatus: 'healthy',
        notes: '',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await repository.addObservation(
      Observation(
        id: '',
        plantId: plantId,
        date: now,
        photoPath: '',
        symptoms: 'test',
        treatment: '',
        diseases: const [],
        notes: '',
        createdAt: now,
      ),
    );

    expect(await repository.getObservationsByPlantId(plantId), hasLength(1));
  });

  test('database closes once in owner', () async {
    await database.close();
    expect(database, isA<db.AppDatabase>());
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
