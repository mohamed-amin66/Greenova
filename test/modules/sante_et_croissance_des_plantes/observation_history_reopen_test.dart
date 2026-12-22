import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/database/app_database.dart' as db;
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/observation_history_repository.dart';
import 'package:path/path.dart' as p;

void main() {
  test('reopens file database and reads observation photo', () async {
    final directory =
        await Directory.systemTemp.createTemp('greenova_history_reopen');
    final file = File(p.join(directory.path, 'greenova.sqlite'));
    final first = db.AppDatabase(NativeDatabase(file));
    await insertBaseData(first);
    await first.into(first.observations).insert(
          db.ObservationsCompanion.insert(
            id: 'observation-1',
            plantId: 'plant-1',
            observedAt: DateTime.utc(2026),
            createdAt: DateTime.utc(2026),
          ),
        );
    await first.into(first.photos).insert(
          db.PhotosCompanion.insert(
            id: 'photo-1',
            observationId: 'observation-1',
            localPath: p.join(directory.path, 'photo.jpg'),
            source: 'camera',
            capturedAt: DateTime.utc(2026),
            createdAt: DateTime.utc(2026),
          ),
        );
    await first.close();

    final second = db.AppDatabase(NativeDatabase(file));
    final history =
        await ObservationHistoryRepository(second).getByPlantId('plant-1');
    expect(history.single.photos.single.localPath,
        p.join(directory.path, 'photo.jpg'));
    await second.close();
    await directory.delete(recursive: true);
  });
}

Future<void> insertBaseData(db.AppDatabase database) async {
  await database.into(database.crops).insert(
        db.CropsCompanion.insert(
          id: 'crop-1',
          name: 'Tomate',
          scientificName: 'Solanum',
          description: '',
          season: '',
          plantingDaysToMaturity: 90,
          category: 'legume',
          createdAt: DateTime.utc(2026),
        ),
      );
  await database.into(database.plots).insert(
        db.PlotsCompanion.insert(
          id: 'plot-1',
          name: 'Plot',
          latitude: 0,
          longitude: 0,
          areaInHectares: 1,
          cropId: const Value('crop-1'),
          createdAt: DateTime.utc(2026),
        ),
      );
  await database.into(database.plants).insert(
        db.PlantsCompanion.insert(
          id: 'plant-1',
          cropId: 'crop-1',
          plotId: 'plot-1',
          plantedDate: DateTime.utc(2026),
          healthStatus: 'healthy',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        ),
      );
}
