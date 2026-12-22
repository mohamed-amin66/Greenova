import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as database;

class ObservationHistoryEntry {
  const ObservationHistoryEntry({
    required this.id,
    required this.plantId,
    required this.observedAt,
    required this.createdAt,
    this.symptoms,
    this.diseases = const [],
    this.treatment,
    this.notes,
    this.growthStage,
    required this.photos,
  });

  final String id;
  final String plantId;
  final DateTime observedAt;
  final DateTime createdAt;
  final String? symptoms;
  final List<String> diseases;
  final String? treatment;
  final String? notes;
  final String? growthStage;
  final List<ObservationPhoto> photos;
}

class ObservationPhoto {
  const ObservationPhoto({
    required this.id,
    required this.localPath,
    required this.source,
    required this.capturedAt,
  });

  final String id;
  final String localPath;
  final String source;
  final DateTime capturedAt;
}

class ObservationHistoryRepository {
  ObservationHistoryRepository(this._database);

  final database.AppDatabase _database;

  Future<List<ObservationHistoryEntry>> getByPlantId(String plantId) async {
    final observations = await (_database.select(_database.observations)
          ..where((table) => table.plantId.equals(plantId))
          ..orderBy([
            (table) => OrderingTerm(
                  expression: table.observedAt,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();

    final result = <ObservationHistoryEntry>[];
    for (final observation in observations) {
      final photos = await (_database.select(_database.photos)
            ..where((table) => table.observationId.equals(observation.id))
            ..orderBy([
              (table) => OrderingTerm(
                    expression: table.capturedAt,
                    mode: OrderingMode.asc,
                  ),
            ]))
          .get();
      result.add(
        ObservationHistoryEntry(
          id: observation.id,
          plantId: observation.plantId,
          observedAt: observation.observedAt,
          createdAt: observation.createdAt,
          symptoms: observation.symptoms,
          diseases: observation.diseases,
          treatment: observation.treatment,
          notes: observation.notes,
          growthStage: observation.growthStage,
          photos: photos
              .map(
                (photo) => ObservationPhoto(
                  id: photo.id,
                  localPath: photo.localPath,
                  source: photo.source,
                  capturedAt: photo.capturedAt,
                ),
              )
              .toList(),
        ),
      );
    }
    return result;
  }
}
