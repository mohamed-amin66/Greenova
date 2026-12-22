import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/main.dart' show ModulesTab;
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_models.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_module_entry.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_observation_screen.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/screens/plant_screens.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_photo_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../profil_et_identification_de_lagriculteur/test_helpers.dart';
import 'plant_integration_test.dart' show insertCropAndPlot;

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

  testWidgets(
      'Santé & Plantes is scoped to management and returns to the tools list',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final env = TestEnv();
    await env.load();
    await env.farmer.saveProfile(
      firstName: 'Salma', lastName: 'Ali', farmName: 'Ferme',
    );
    await env.auth.setupPin('1234', farmerId: env.farmer.farmer!.id);
    await tester.pumpWidget(MultiProvider(
      providers: [
        Provider.value(value: database),
        Provider.value(value: repository),
        ChangeNotifierProvider.value(value: provider),
      ],
      child: env.app(),
    ));
    await tester.pumpAndSettle();
    expect(find.byType(PlantModuleEntry), findsNothing);
    Future<void> tap(String text) async {
      await tester.tap(find.text(text).last);
      await tester.pumpAndSettle();
    }

    final card = find.byKey(const Key('dashboard_health'));
    expect(find.descendant(of: card, matching: find.text('0')), findsOneWidget);
    final id = await repository.create(
      Plant.empty().copyWith(cropId: 'crop-1', plotId: 'plot-1'),
    );
    await tester.pumpAndSettle();
    expect(find.descendant(of: card, matching: find.text('1')), findsOneWidget);
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(find.byType(PlantModuleEntry), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await repository.delete(id);
    await tester.pumpAndSettle();
    expect(find.descendant(of: card, matching: find.text('0')), findsOneWidget);
    await tap('Gestion');
    await tap('Santé des plantes');
    expect(find.byType(PlantModuleEntry), findsOneWidget);
    expect(find.text('Accueil'), findsNothing);
    await tester.tap(find.byTooltip('Options Santé & Plantes'));
    await tester.pumpAndSettle();
    await tap('Statistiques');
    expect(find.text('Plantes suivies · 0'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(ModulesTab), findsOneWidget);

    expect(find.byType(PlantModuleEntry), findsNothing);
    env.auth.lock();
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('dashboard, catalog, filters, timeline and refresh use SQLite',
      (tester) async {
    final first = await repository.create(Plant.empty().copyWith(
        id: 'first',
        cropId: 'crop-1',
        plotId: 'plot-1',
        healthStatus: 'sick',
        plantedDate: DateTime(2021)));
    final second = await repository.create(Plant.empty().copyWith(
        id: 'second',
        cropId: 'crop-1',
        plotId: 'plot-1',
        plantedDate: DateTime(2023)));
    await tester.pumpWidget(app(child: const PlantModuleEntry()));
    await tester.pumpAndSettle();
    Future<void> tap(String label) async {
      final f = find.text(label).last;
      await tester.ensureVisible(f);
      await tester.tap(f);
      await tester.pumpAndSettle();
    }

    expect(find.text('2'), findsOneWidget);
    expect(find.text('À surveiller · 1'), findsOneWidget);
    await tap('Parcelles associées');
    await tap('Parcelle A');
    expect(find.byType(PlantCard), findsNWidgets(2));
    expect(tester.widgetList<PlantCard>(find.byType(PlantCard)).first.plant.id,
        second);
    await tap('Plantation');
    expect(tester.widgetList<PlantCard>(find.byType(PlantCard)).first.plant.id,
        first);
    await tester.enterText(find.byType(TextField), 'absent');
    await tester.pumpAndSettle();
    expect(find.byType(PlantCard), findsNothing);
    await tester.enterText(find.byType(TextField), 'tomate');
    await tester.pumpAndSettle();
    await tap('Culture');
    await tap('Tomate');
    await tap('État sanitaire');
    await tap('Malade');
    expect(find.byType(PlantCard), findsOneWidget);
    await tester.tap(find.byTooltip('Actualiser'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(PlantCard));
    await tester.pumpAndSettle();
    await tap('Ajouter une observation');
    await tester.enterText(find.byType(TextFormField).first, 'Taches');
    await tester.enterText(find.byType(TextFormField).at(1), 'Suivi');
    await tester.enterText(find.byType(TextFormField).at(2), 'Rouille, Mildiou');
    await tester.enterText(find.byType(TextFormField).last, 'Feuilles');
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    await tap('Enregistrer');
    expect(find.text('Symptômes · Taches'), findsOneWidget);
    expect(find.text('Maladies · Rouille, Mildiou'), findsOneWidget);
    expect((await database.select(database.observations).getSingle()).notes,
        'Feuilles');
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tap('Observations');
    await tap('Taches');
    expect(find.text('Traitement · Suivi'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
  testWidgets(
      'small display, empty dashboard and diagnostic without predictions',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(app(child: const PlantModuleEntry()));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsNWidgets(3));
    expect(find.text('1'), findsNWidgets(2));
    await tester.scrollUntilVisible(find.text('Diagnostic des maladies'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Diagnostic des maladies'));
    await tester.pumpAndSettle();
    expect(find.text('Diagnostic des maladies'), findsOneWidget);
    expect(find.text('Aucune analyse enregistrée.'), findsOneWidget);
    expect(await database.select(database.predictions).get(), isEmpty);
  });
  test('private photo cleanup preserves originals and referenced copies',
      () async {
    final root = await Directory.systemTemp.createTemp('greenova_cleanup');
    addTearDown(() => root.delete(recursive: true));
    final original = await File('${root.path}/image.jpg').writeAsBytes([1, 2]);
    final service = PlantPhotoService(
        applicationDocumentsDirectory: () async => root,
        imagePick: (_) async => XFile(original.path));
    final saved = (await service.pickFromGallery())!;
    final id = await repository
        .create(Plant.empty().copyWith(cropId: 'crop-1', plotId: 'plot-1'));
    await repository.addObservation(Observation(
        id: '',
        plantId: id,
        date: DateTime.now(),
        photoPath: saved,
        symptoms: '',
        treatment: '',
        notes: '',
        diseases: const [],
        createdAt: DateTime.now()));
    await discardPhoto(database, saved, service: service);
    expect(File(saved).existsSync(), isTrue);
    await repository.delete(id);
    await discardPhoto(database, saved, service: service);
    await discardPhoto(database, original.path, service: service);
    expect(File(saved).existsSync(), isFalse);
    expect(original.existsSync(), isTrue);
  });
}
