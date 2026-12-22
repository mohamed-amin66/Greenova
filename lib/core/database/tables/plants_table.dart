import 'package:drift/drift.dart';

import 'crops_table.dart';
import 'plots_table.dart';

class Plants extends Table {
  TextColumn get id => text()();

  TextColumn get cropId =>
      text().references(Crops, #id, onDelete: KeyAction.restrict)();

  TextColumn get plotId =>
      text().references(Plots, #id, onDelete: KeyAction.restrict)();

  DateTimeColumn get plantedDate => dateTime()();

  TextColumn get healthStatus => text()();

  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
