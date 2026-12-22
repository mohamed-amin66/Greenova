import 'package:drift/drift.dart';

import 'observations_table.dart';
import 'photos_table.dart';

class Predictions extends Table {
  TextColumn get id => text()();

  TextColumn get observationId =>
      text().references(Observations, #id, onDelete: KeyAction.cascade)();

  TextColumn get photoId =>
      text().nullable().references(Photos, #id, onDelete: KeyAction.setNull)();

  TextColumn get resultLabel => text()();

  RealColumn get confidence => real()();

  TextColumn get modelName => text()();

  TextColumn get modelVersion => text()();

  DateTimeColumn get analyzedAt => dateTime()();

  BoolColumn get isIndicative => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'CHECK (confidence >= 0.0 AND confidence <= 1.0)',
      ];
}
