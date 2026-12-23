import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('PlotRow')
class Plots extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get cropId => text().nullable()();
  RealColumn get areaInHectares => real()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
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

@DriftDatabase(tables: [Plots, PlotPoints, TerrainMeasurements])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'greenova.sqlite'));

    return NativeDatabase.createInBackground(file);
  });
}
