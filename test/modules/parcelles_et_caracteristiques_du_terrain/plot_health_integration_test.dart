import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart';
import 'package:greenova/modules/parcelles_et_caracteristiques_du_terrain/models/plot_models.dart';
import 'package:greenova/modules/parcelles_et_caracteristiques_du_terrain/providers/plot_provider.dart';
import 'package:greenova/modules/parcelles_et_caracteristiques_du_terrain/repositories/plot_repository.dart';
import 'package:greenova/modules/parcelles_et_caracteristiques_du_terrain/screens/plot_screens.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/health_demo_data_service.dart';
import 'package:provider/provider.dart';

/// Base telle que l'ancien `main` (module 2, version 1) la créait.
AppDatabase _oldParcelDatabase() =>
    AppDatabase(NativeDatabase.memory(setup: (sqlite) {
      sqlite
        ..execute('CREATE TABLE plots (id TEXT NOT NULL, name TEXT NOT NULL, '
            'crop_id TEXT, area_in_hectares REAL NOT NULL, '
            'latitude REAL NOT NULL, longitude REAL NOT NULL, '
            'created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL, '
            'PRIMARY KEY (id))')
        ..execute('CREATE TABLE plot_points (id TEXT NOT NULL, '
            'plot_id TEXT NOT NULL REFERENCES plots (id) ON DELETE CASCADE, '
            'latitude REAL NOT NULL, longitude REAL NOT NULL, altitude REAL, '
            'accuracy REAL, timestamp INTEGER NOT NULL, PRIMARY KEY (id))')
        ..execute('CREATE TABLE terrain_measurements (id TEXT NOT NULL, '
            'plot_id TEXT NOT NULL REFERENCES plots (id) ON DELETE CASCADE, '
            'slope REAL NOT NULL, direction TEXT NOT NULL, '
            'measurements_json TEXT NOT NULL, timestamp INTEGER NOT NULL, '
            'PRIMARY KEY (id))')
        ..execute("INSERT INTO plots VALUES ('a','Nord','Tomate',2,36,10,5,6),"
            "('b','Sud','Tomate',1,36,10,5,6),('c','Est',NULL,1,36,10,5,6)")
        ..execute("INSERT INTO plot_points VALUES ('p','a',36,10,NULL,NULL,5)")
        ..execute("INSERT INTO terrain_measurements VALUES "
            "('t','a',4.5,'Nord','[4.5]',5)")
        ..execute('PRAGMA user_version = 1');
    }));

Plot _plot({String name = 'Ouest', String cropId = ''}) => Plot(
      id: '',
      name: name,
      cropId: cropId,
      areaInHectares: 1,
      latitude: 36,
      longitude: 10,
      points: const [],
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

Future<void> _addCrop(AppDatabase db, String id, String name) =>
    db.into(db.crops).insert(CropsCompanion.insert(
        id: id,
        name: name,
        scientificName: '-',
        description: '-',
        season: '-',
        plantingDaysToMaturity: 90,
        category: '-',
        createdAt: DateTime(2026)));

void main() {
  group('mise à jour depuis la base du module 2', () {
    test('garde parcelles, points, pente et cultures saisies', () async {
      final db = _oldParcelDatabase();
      addTearDown(db.close);
      final repository = PlotRepository(database: db);

      final plots = {for (final p in await repository.getAll()) p.id: p};
      expect(plots.length, 3);
      expect(plots['a']!.points.single.id, 'p');
      expect(plots['a']!.terrain!.slope, 4.5);
      expect(plots['c']!.cropId, isEmpty);

      final crop = (await repository.getCrops()).single;
      expect(crop.name, 'Tomate');
      expect([plots['a']!.cropId, plots['b']!.cropId], [crop.id, crop.id]);
      expect(await db.customSelect('PRAGMA foreign_key_check').get(), isEmpty);
    });

    test('accepte ensuite les exemples du module Santé', () async {
      final db = _oldParcelDatabase();
      addTearDown(db.close);
      final result = await HealthDemoDataService(db).loadDemoData();
      expect(result.plotsCreated, greaterThan(0));
      expect(result.plantsCreated, greaterThan(0));
    });
  });

  test('refuse de supprimer une parcelle qui a des plantes', () async {
    final db = AppDatabase.memory();
    addTearDown(db.close);
    await _addCrop(db, 'c1', 'Tomate');
    final provider = PlotProvider(PlotRepository(database: db));
    expect(await provider.createPlot(_plot(cropId: 'c1')), isTrue);
    final id = provider.plots.single.id;
    await db.into(db.plants).insert(PlantsCompanion.insert(
        id: 'pl',
        cropId: 'c1',
        plotId: id,
        plantedDate: DateTime(2026),
        healthStatus: 'healthy',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026)));

    expect(await provider.deletePlot(id), isFalse);
    expect(provider.error, startsWith('Suppression impossible'));

    await db.delete(db.plants).go();
    expect(await provider.deletePlot(id), isTrue);
    expect(await db.select(db.plots).get(), isEmpty);
  });

  testWidgets('le formulaire enregistre la culture choisie dans la liste',
      (tester) async {
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase.memory();
    addTearDown(db.close);
    await tester.runAsync(() => _addCrop(db, 'c1', 'Tomate'));
    final provider = PlotProvider(PlotRepository(database: db));

    await tester.pumpWidget(ChangeNotifierProvider.value(
        value: provider, child: const MaterialApp(home: PlotFormScreen())));
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DropdownButtonFormField<String?>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tomate').last);
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    for (final (i, text) in ['Ouest', '1.5', '36', '10'].indexed) {
      await tester.enterText(fields.at(i), text);
    }
    await tester.tap(find.text('Save Parcel'));
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pump();

    final row = (await tester.runAsync(() => db.select(db.plots).get()))!.single;
    expect((row.name, row.cropId), ('Ouest', 'c1'));
  });
}
