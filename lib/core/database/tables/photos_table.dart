import 'package:drift/drift.dart';

import 'observations_table.dart';

class Photos extends Table {
  TextColumn get id => text()();

  TextColumn get observationId =>
      text().references(Observations, #id, onDelete: KeyAction.cascade)();

  TextColumn get localPath => text()();

  TextColumn get source => text()();

  DateTimeColumn get capturedAt => dateTime()();

  TextColumn get mimeType => text().nullable()();

  IntColumn get width => integer().nullable()();

  IntColumn get height => integer().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
