import 'dart:convert';

import 'package:drift/drift.dart';

import 'plants_table.dart';

class DiseaseListConverter extends TypeConverter<List<String>, String> {
  const DiseaseListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      List<String>.from(jsonDecode(fromDb) as List);

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

class Observations extends Table {
  TextColumn get id => text()();

  TextColumn get plantId =>
      text().references(Plants, #id, onDelete: KeyAction.cascade)();

  DateTimeColumn get observedAt => dateTime()();

  TextColumn get symptoms => text().nullable()();

  TextColumn get diseases =>
      text().map(const DiseaseListConverter()).withDefault(const Constant('[]'))();

  TextColumn get treatment => text().nullable()();

  TextColumn get notes => text().nullable()();

  TextColumn get growthStage => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
