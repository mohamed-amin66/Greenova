import 'dart:io';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_catalog_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_models.dart';

void main() {
  late db.AppDatabase database;
  late PlantCatalogRepository repo;
  setUp(() {
    database = db.AppDatabase.memory();
    repo = PlantCatalogRepository(database);
  });
  tearDown(() async => database.close());
  Future<String> crop(String name, {String? id}) => repo.saveCrop(
      id: id,
      name: name,
      scientificName: 'Solanum lycopersicum',
      category: 'Fruit',
      season: 'Été',
      description: 'Sous serre',
      plantingDaysToMaturity: 90);
  Future<String> plot(String name,
          {String? id, String? cropId, double latitude = 12.5}) =>
      repo.savePlot(
          id: id,
          name: name,
          latitude: latitude,
          longitude: -1.25,
          areaInHectares: 2.75,
          cropId: cropId);
  final blocked = throwsA(isA<CatalogError>());
  test('crop CRUD, duplicate names and stable identity', () async {
    final id = await crop('Tomate');
    final before = (await repo.getCrops()).single;
    await expectLater(crop(' TOMATE '), blocked);
    await crop('Tomate cerise', id: id);
    final after = (await repo.getCrops()).single;
    expect(after.id, id);
    expect(after.name, 'Tomate cerise');
    expect(after.createdAt, before.createdAt);
    await repo.deleteCrop(id);
    expect(await repo.getCrops(), isEmpty);
    await expectLater(crop('Missing', id: id), blocked);
  });
  test('plot CRUD and explicit unlink before deleting a crop', () async {
    final id = await crop('Tomate');
    final key = await plot('Nord', cropId: id);
    await expectLater(repo.deleteCrop(id), blocked);
    expect((await repo.getPlots()).single.cropId, id);
    await expectLater(plot('nord'), blocked);
    await plot('Sud', id: key);
    expect((await repo.getPlots()).single.cropId, isNull);
    await repo.deleteCrop(id);
    await repo.deletePlot(key);
    expect(await repo.getPlots(), isEmpty);
  });
  test('plant protects both parents even on a plot without a crop', () async {
    final id = await crop('Tomate'), key = await plot('Sud');
    final plants = PlantRepository(database);
    final plant =
        await plants.create(Plant.empty().copyWith(cropId: id, plotId: key));
    await expectLater(repo.deleteCrop(id), blocked);
    await expectLater(repo.deletePlot(key), blocked);
    expect((await plants.getById(plant))!.cropId, id);
    expect((await plants.getById(plant))!.plotId, key);
    expect((await repo.getCrops()).single.id, id);
    expect((await repo.getPlots()).single.id, key);
  });
  test('invalid data cannot create rows', () async {
    await expectLater(plot('Nord', latitude: 91), blocked);
    await expectLater(plot('Nord', cropId: 'missing'), blocked);
    await expectLater(crop('  '), blocked);
    expect(await repo.getPlots(), isEmpty);
    expect(await repo.getCrops(), isEmpty);
  });
  test('file database retains edits, coordinates and links after reopening',
      () async {
    final dir = await Directory.systemTemp.createTemp('greenova_catalog');
    final file = File('${dir.path}/catalog.sqlite');
    await database.close();
    database = db.AppDatabase(NativeDatabase(file));
    repo = PlantCatalogRepository(database);
    final c = await crop('Tomate');
    final p = await plot('Est', cropId: c);
    await crop('Tomate rouge', id: c);
    await plot('Ouest', id: p, cropId: c, latitude: -2.75);
    await database.close();
    database = db.AppDatabase(NativeDatabase(file));
    repo = PlantCatalogRepository(database);
    try {
      final saved = (await repo.getPlots()).single;
      expect(saved.name, 'Ouest');
      expect(saved.latitude, -2.75);
      expect(saved.cropId, c);
      expect(saved.id, p);
      expect((await repo.getCrops()).single.name, 'Tomate rouge');
    } finally {
      await database.close();
      database = db.AppDatabase.memory();
      await dir.delete(recursive: true);
    }
  });
}
