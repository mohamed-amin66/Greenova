import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_models.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_edit_screen.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_screens.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  late db.AppDatabase database;
  late FakePlantRepository repository;
  late PlantProvider provider;

  setUp(() async {
    database = db.AppDatabase.memory();
    await insertCatalog(database);
    repository = FakePlantRepository();
    repository.plants = [testPlant()];
    provider = PlantProvider(repository);
  });

  tearDown(() async {
    provider.dispose();
    await database.close();
  });

  Widget app(Widget child) => MultiProvider(
        providers: [
          Provider<db.AppDatabase>.value(value: database),
          ChangeNotifierProvider<PlantProvider>.value(value: provider),
        ],
        child: MaterialApp(home: child),
      );

  testWidgets('edit form is prefilled', (tester) async {
    await tester.pumpWidget(app(PlantEditScreen(plant: testPlant())));
    await tester.pump();
    await tester.pump();

    expect(find.text('Modifier la plante'), findsOneWidget);
    expect(find.text('Tomate'), findsOneWidget);
    expect(find.text('Parcelle A'), findsOneWidget);
  });

  testWidgets('edit success', (tester) async {
    await tester.pumpWidget(app(PlantEditScreen(plant: testPlant())));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(repository.updated, isTrue);
  });

  testWidgets('edit failure', (tester) async {
    repository.updateError = Exception('update failed');
    await tester.pumpWidget(app(PlantEditScreen(plant: testPlant())));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(repository.updated, isFalse);
  });

  testWidgets('delete confirmation can be cancelled', (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(app(const PlantDetailScreen(plantId: 'plant-1')));
    await tester.pump();
    await tester.pump();
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Supprimer'), 300);
    await tester.tap(find.text('Supprimer').last);
    await tester.pumpAndSettle();
    expect(find.text('Supprimer la plante ?'), findsOneWidget);

    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(repository.deletedId, isNull);
  });

  testWidgets('delete confirmation succeeds', (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(app(const PlantDetailScreen(plantId: 'plant-1')));
    await tester.pump();
    await tester.pump();
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Supprimer'), 300);
    await tester.tap(find.text('Supprimer').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer').last);
    await tester.pumpAndSettle();

    expect(repository.deletedId, 'plant-1');
  });
}

Future<void> insertCatalog(db.AppDatabase database) async {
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

Plant testPlant() {
  final now = DateTime.utc(2026);
  return Plant(
    id: 'plant-1',
    cropId: 'crop-1',
    plotId: 'plot-1',
    plantedDate: now,
    healthStatus: 'healthy',
    notes: 'notes',
    createdAt: now,
    updatedAt: now,
  );
}

class FakePlantRepository implements PlantRepository {
  List<Plant> plants = [];
  List<Observation> observations = [];
  bool updated = false;
  String? deletedId;
  Object? updateError;

  @override
  Future<Plant?> getById(String id) async {
    for (final plant in plants) {
      if (plant.id == id) return plant;
    }
    return null;
  }

  @override
  Future<List<Plant>> getAll() async => List<Plant>.from(plants);

  @override
  Future<List<Observation>> getObservationsByPlantId(String plantId) async => [];

  @override
  Future<List<Plant>> getByPlotId(String plotId) async => plants;

  @override
  Future<List<Plant>> getByCropId(String cropId) async => plants;

  @override
  Future<String> create(Plant item) async => 'created';

  @override
  Future<void> update(Plant item) async {
    if (updateError != null) throw updateError!;
    updated = true;
  }

  @override
  Future<void> delete(String id) async {
    deletedId = id;
  }

  @override
  Future<void> deleteAll() async {}

  @override
  Future<int> count() async => plants.length;

  @override
  Future<String> addObservation(Observation observation) async => observation.id;

  @override
  Future<void> deleteObservation(String id) async {}

  @override
  String generateId() => 'generated';

  @override
  DateTime getCurrentTimestamp() => DateTime.now();
}
