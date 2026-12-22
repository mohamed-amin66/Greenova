import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_models.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_screens.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('detail navigation passes plant id', (tester) async {
    final repository = FakePlantRepository();
    repository.plants = [testPlant('plant-123')];
    final provider = PlantProvider(repository);

    await tester.pumpWidget(
      ChangeNotifierProvider<PlantProvider>.value(
        value: provider,
        child: const MaterialApp(home: PlantListScreen()),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(PlantCard), findsOneWidget);
    await tester.tap(find.byType(PlantCard));
    await tester.pumpAndSettle();

    expect(find.byType(PlantDetailScreen), findsOneWidget);
    expect(
      tester.widget<PlantDetailScreen>(find.byType(PlantDetailScreen)).plantId,
      'plant-123',
    );

    provider.dispose();
  });

  testWidgets('create and camera actions show explanations', (tester) async {
    final repository = FakePlantRepository();
    repository.plants = [];
    final provider = PlantProvider(repository);
    final database = db.AppDatabase.memory();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<db.AppDatabase>.value(value: database),
          ChangeNotifierProvider<PlantProvider>.value(value: provider),
        ],
        child: const MaterialApp(home: PlantListScreen()),
      ),
    );
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Ajouter une plante'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Une culture et une parcelle existantes sont nécessaires pour créer une plante.',
      ),
      findsOneWidget,
    );

    provider.dispose();
    await database.close();
  });

  testWidgets('photo action opens observation from detail', (tester) async {
    final repository = FakePlantRepository();
    repository.plants = [testPlant('plant-123')];
    final provider = PlantProvider(repository);

    await tester.pumpWidget(
      ChangeNotifierProvider<PlantProvider>.value(
        value: provider,
        child: const MaterialApp(home: PlantListScreen()),
      ),
    );
    await tester.pump();
    await tester.pump();

    await tester.tap(find.byType(PlantCard));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ajouter une photo'));
    await tester.pumpAndSettle();

    expect(find.text('Galerie'), findsOneWidget);

    provider.dispose();
  });
}

class FakePlantRepository implements PlantRepository {
  List<Plant> plants = [];
  List<Observation> observations = [];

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
  Future<List<Plant>> getByPlotId(String plotId) async =>
      plants.where((plant) => plant.plotId == plotId).toList();

  @override
  Future<List<Plant>> getByCropId(String cropId) async =>
      plants.where((plant) => plant.cropId == cropId).toList();

  @override
  Future<String> create(Plant item) async => item.id;

  @override
  Future<void> update(Plant item) async {}

  @override
  Future<void> delete(String id) async {}

  @override
  Future<void> deleteAll() async {}

  @override
  Future<int> count() async => plants.length;

  @override
  Future<List<Observation>> getObservationsByPlantId(String plantId) async =>
      observations
          .where((observation) => observation.plantId == plantId)
          .toList();

  @override
  Future<String> addObservation(Observation observation) async =>
      observation.id;

  @override
  Future<void> deleteObservation(String id) async {}

  @override
  String generateId() => 'generated';

  @override
  DateTime getCurrentTimestamp() => DateTime.now();
}

Plant testPlant(String id) {
  final now = DateTime.utc(2026);
  return Plant(
    id: id,
    cropId: 'crop-1',
    plotId: 'plot-1',
    plantedDate: now,
    healthStatus: 'healthy',
    notes: '',
    createdAt: now,
    updatedAt: now,
  );
}
