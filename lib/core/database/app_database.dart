import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/crops_table.dart';
import 'tables/observations_table.dart';
import 'tables/photos_table.dart';
import 'tables/plants_table.dart';
import 'tables/plots_table.dart';
import 'tables/predictions_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Crops,
  Plots,
  Plants,
  Observations,
  Photos,
  Predictions,
  PlotPoints,
  TerrainMeasurements,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? LazyDatabase(_connection));

  AppDatabase.memory() : this(NativeDatabase.memory());

  AppDatabase.local() : this(LazyDatabase(_connection));

  static Future<QueryExecutor> _connection() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'greenova.sqlite'));
    return NativeDatabase.createInBackground(file);
  }

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) => migrator.createAll(),
        onUpgrade: (migrator, from, to) async {
          if (from == 1 && to == 3) {
            final observationColumns = await customSelect(
              "PRAGMA table_info('observations')",
            ).get();
            if (observationColumns.isNotEmpty) {
              final observationColumnNames = observationColumns
                  .map((row) => row.read<String>('name'))
                  .toSet();
              if (!observationColumnNames.contains('diseases')) {
                await migrator.addColumn(observations, observations.diseases);
              }

              final plotColumns = await customSelect(
                "PRAGMA table_info('plots')",
              ).get();
              if (plotColumns.isNotEmpty &&
                  !plotColumns
                      .map((row) => row.read<String>('name'))
                      .contains('updated_at')) {
                await migrator.addColumn(plots, plots.updatedAt);
              }

              final existingTables = await customSelect(
                "SELECT name FROM sqlite_master WHERE type = 'table'",
              ).get();
              final tableNames =
                  existingTables.map((row) => row.read<String>('name')).toSet();
              if (!tableNames.contains('plot_points')) {
                await migrator.createTable(plotPoints);
              }
              if (!tableNames.contains('terrain_measurements')) {
                await migrator.createTable(terrainMeasurements);
              }
              return;
            }

            // v1 from the stable parcel module had no health tables.
            await migrator.createTable(crops);
            await migrator.createTable(plants);
            await migrator.createTable(observations);
            await migrator.createTable(photos);
            await migrator.createTable(predictions);

            // Module 2 let farmers type the crop freely: give each of those
            // values a crop record so the parcels keep their crop.
            await customStatement('''
              INSERT INTO crops (id, name, scientific_name, description, season,
                planting_days_to_maturity, category, created_at)
              SELECT crop_id, crop_id, 'À compléter',
                'Fiche créée depuis les parcelles, à compléter', 'À compléter',
                90, 'À compléter', MIN(created_at)
              FROM plots WHERE TRIM(COALESCE(crop_id, '')) <> ''
              GROUP BY crop_id''');
            await customStatement(
                "UPDATE plots SET crop_id = NULL WHERE TRIM(crop_id) = ''");
            // Rebuild the table to get the crop reference and the nullable
            // updatedAt of the shared schema.
            await migrator.alterTable(TableMigration(plots));
            return;
          }

          // v2 was the plant health module: add the parcel detail tables and
          // updatedAt while retaining all existing health records.
          if (from == 2 && to == 3) {
            await migrator.addColumn(plots, plots.updatedAt);
            await customStatement('UPDATE plots SET updated_at = created_at');
            await migrator.createTable(plotPoints);
            await migrator.createTable(terrainMeasurements);
            return;
          }

          throw StateError(
              'Migration Greenova non prise en charge ($from → $to)');
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}

class PlotPoints extends Table {
  TextColumn get id => text()();
  TextColumn get plotId =>
      text().references(Plots, #id, onDelete: KeyAction.cascade)();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get altitude => real().nullable()();
  RealColumn get accuracy => real().nullable()();
  DateTimeColumn get timestamp => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class TerrainMeasurements extends Table {
  TextColumn get id => text()();
  TextColumn get plotId =>
      text().references(Plots, #id, onDelete: KeyAction.cascade)();
  RealColumn get slope => real()();
  TextColumn get direction => text()();
  TextColumn get measurementsJson => text()();
  DateTimeColumn get timestamp => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
