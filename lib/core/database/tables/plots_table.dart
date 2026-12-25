import 'package:drift/drift.dart';

import 'crops_table.dart';

@DataClassName('PlotRow')
class Plots extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  RealColumn get latitude => real()();

  RealColumn get longitude => real()();

  RealColumn get areaInHectares => real()();

  TextColumn get cropId =>
      text().nullable().references(Crops, #id, onDelete: KeyAction.setNull)();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
