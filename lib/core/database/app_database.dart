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

@DriftDatabase(
  tables: [
    Crops,
    Plots,
    Plants,
    Observations,
    Photos,
    Predictions,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.memory() : this(NativeDatabase.memory());

  AppDatabase.local() : this(LazyDatabase(_connection));

  static Future<AppDatabase> open() async => AppDatabase(await _connection());

  static Future<QueryExecutor> _connection() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'greenova.sqlite'));
    return NativeDatabase(file);
  }

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) => migrator.createAll(),
        onUpgrade: (migrator, from, to) async {
          if (from == 1 && to == 2) {
            await migrator.addColumn(observations, observations.diseases);
            return;
          }
          throw StateError('Migration Greenova non prise en charge ($from → $to)');
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
