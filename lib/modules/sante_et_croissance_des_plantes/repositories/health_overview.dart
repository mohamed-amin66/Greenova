import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import 'plant_catalog_repository.dart';

class HealthOverview {
  const HealthOverview(
      {this.crops = const {},
      this.plots = const {},
      this.latest = const [],
      this.total = 0});
  final Map<String, String> crops, plots;
  final List<Observation> latest;
  final int total;

  static Stream<int> watchPlantCount(AppDatabase db) {
    final count = db.plants.id.count();
    return (db.selectOnly(db.plants)..addColumns([count]))
        .watchSingle()
        .map((row) => row.read(count) ?? 0)
        .distinct();
  }

  static Future<HealthOverview> read(AppDatabase db,
      {bool summary = true}) async {
    final catalog = PlantCatalogRepository(db);
    final crops = await catalog.getCrops();
    final plots = await catalog.getPlots();
    final count = db.observations.id.count();
    return HealthOverview(
        crops: {for (final c in crops) c.id: c.name},
        plots: {for (final p in plots) p.id: p.name},
        total: summary
            ? (await (db.selectOnly(db.observations)..addColumns([count]))
                        .getSingle())
                    .read(count) ??
                0
            : 0,
        latest: summary ? await (ordered(db)..limit(3)).get() : const []);
  }

  static SimpleSelectStatement<$ObservationsTable, Observation> ordered(
          AppDatabase db) =>
      db.select(db.observations)
        ..orderBy([
          (o) => OrderingTerm.desc(o.observedAt),
          (o) => OrderingTerm.desc(o.createdAt),
          (o) => OrderingTerm.desc(o.id)
        ]);
}
