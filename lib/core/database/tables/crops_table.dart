import 'package:drift/drift.dart';

class Crops extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get scientificName => text()();

  TextColumn get description => text()();

  TextColumn get season => text()();

  IntColumn get plantingDaysToMaturity => integer()();

  TextColumn get category => text()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
