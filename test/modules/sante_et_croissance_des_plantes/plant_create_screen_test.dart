import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_create_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  late db.AppDatabase database;
  late PlantRepository repository;
  late PlantProvider provider;

  setUp(() async {
    database = db.AppDatabase.memory();
    await insertCatalog(database);
    repository = PlantRepository(database);
    provider = PlantProvider(repository);
  });

  tearDown(() async {
    provider.dispose();
    await database.close();
  });

  Widget app() => MultiProvider(
        providers: [
          Provider<db.AppDatabase>.value(value: database),
          Provider<PlantRepository>.value(value: repository),
          ChangeNotifierProvider<PlantProvider>.value(value: provider),
        ],
        child: const MaterialApp(home: PlantCreateScreen()),
      );

  testWidgets('shows catalog form', (tester) async {
    await tester.pumpWidget(app());
    await tester.pump();
    await tester.pump();

    expect(find.text('Culture'), findsOneWidget);
    expect(find.text('Parcelle'), findsOneWidget);
    expect(find.text('Créer la plante'), findsOneWidget);
  });

  testWidgets('requires culture and plot', (tester) async {
    await tester.pumpWidget(app());
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Créer la plante'));
    await tester.pump();

    expect(find.text('Sélectionnez une culture'), findsOneWidget);
    expect(find.text('Sélectionnez une parcelle'), findsOneWidget);
  });

  testWidgets('creates plant after selections', (tester) async {
    await tester.pumpWidget(app());
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Culture'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tomate').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Parcelle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Parcelle A').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Créer la plante'));
    await tester.pumpAndSettle();

    expect(await repository.count(), 1);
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
