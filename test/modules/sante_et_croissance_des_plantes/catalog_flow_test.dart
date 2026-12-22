import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_module_entry.dart';
import 'plant_integration_test.dart' show insertCropAndPlot;

void main() {
  late db.AppDatabase database;
  setUp(() => database = db.AppDatabase.memory());
  tearDown(() async => database.close());
  Future<void> start(WidgetTester tester) async {
    tester.view.physicalSize = const Size(420, 950);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MultiProvider(providers: [
      Provider<db.AppDatabase>.value(value: database),
      ChangeNotifierProvider(
          create: (_) => PlantProvider(PlantRepository(database)))
    ], child: const MaterialApp(home: PlantModuleEntry())));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String label) async {
    final f = find.text(label).last;
    await tester.ensureVisible(f);
    await tester.pumpAndSettle();
    await tester.tap(f);
    await tester.pumpAndSettle();
  }

  Future<void> back(WidgetTester tester) async {
    await tester.pageBack();
    await tester.pumpAndSettle();
  }

  void count(String title, int number) {
    final card =
        find.ancestor(of: find.text(title), matching: find.byType(Card));
    expect(find.descendant(of: card, matching: find.text('$number')),
        findsOneWidget);
  }

  testWidgets('empty catalog to edited crop and plot to linked plant',
      (tester) async {
    await start(tester);
    Future<void> choose(String text) => tap(tester, text);
    Future<void> fill(List<String> fields) async {
      for (var i = 0; i < fields.length; i++) {
        await tester.enterText(find.byType(TextFormField).at(i), fields[i]);
      }
    }

    count('Gestion des cultures', 0);
    count('Gestion des parcelles', 0);
    await choose('Gestion des cultures');
    expect(find.text('Aucune culture enregistrée'), findsOneWidget);
    await choose('Ajouter une culture');
    await choose('Enregistrer');
    expect(find.text('Champ obligatoire'), findsWidgets);
    await fill(
        ['Tomate', 'Solanum lycopersicum', 'Fruit', 'Été', '90', 'Serre']);
    await choose('Enregistrer');
    expect(find.text('Tomate'), findsOneWidget);
    await choose('Modifier');
    expect(find.text('Solanum lycopersicum'), findsOneWidget);
    await fill(['Tomate ronde']);
    await choose('Enregistrer');
    await back(tester);
    count('Gestion des cultures', 1);
    await choose('Gestion des parcelles');
    expect(find.text('Aucune parcelle enregistrée'), findsOneWidget);
    await choose('Ajouter une parcelle');
    await fill(['Est', '-2,5', '1', '2,75']);
    await choose('Aucune culture');
    await choose('Tomate ronde');
    await choose('Enregistrer');
    expect(find.text('Est'), findsOneWidget);
    await choose('Modifier');
    expect(find.text('-2.5'), findsOneWidget);
    await fill(['Ouest']);
    await choose('Enregistrer');
    await back(tester);
    count('Gestion des parcelles', 1);
    count('Parcelles associées', 0);
    await choose('Ajouter une plante');
    await choose('Culture');
    await choose('Tomate ronde');
    await choose('Parcelle');
    await choose('Ouest');
    await choose('Créer la plante');
    final plant = await database.select(database.plants).getSingle();
    final plot = await database.select(database.plots).getSingle();
    expect(plant.plotId, plot.id);
    expect(plant.cropId, plot.cropId);
    expect(plot.areaInHectares, 2.75);
    count('Parcelles associées', 1);
    await choose('Gestion des parcelles');
    await choose('Supprimer');
    await choose('Supprimer');
    expect(find.text('Suppression bloquée'), findsOneWidget);
    await choose('Fermer');
    await choose('Voir les plantes');
    expect(find.textContaining('Tomate ronde · #'), findsOneWidget);
  });
  testWidgets('protect linked crop, cancel, then delete plot and crop',
      (tester) async {
    await tester.runAsync(() => insertCropAndPlot(database));
    await start(tester);
    Future<void> choose(String s) => tap(tester, s);
    await choose('Gestion des cultures');
    await choose('Supprimer');
    await choose('Supprimer');
    expect(find.textContaining('liée à des parcelles'), findsOneWidget);
    await choose('Fermer');
    await back(tester);
    await choose('Gestion des parcelles');
    await choose('Supprimer');
    await choose('Annuler');
    expect(find.text('Parcelle A'), findsOneWidget);
    await choose('Supprimer');
    await choose('Supprimer');
    await back(tester);
    count('Gestion des parcelles', 0);
    await choose('Gestion des cultures');
    await choose('Supprimer');
    await choose('Supprimer');
    await back(tester);
    count('Gestion des cultures', 0);
    expect(await database.select(database.crops).get(), isEmpty);
    expect(await database.select(database.plots).get(), isEmpty);
  });
}
