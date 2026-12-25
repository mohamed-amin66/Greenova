// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CropsTable extends Crops with TableInfo<$CropsTable, Crop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scientificNameMeta =
      const VerificationMeta('scientificName');
  @override
  late final GeneratedColumn<String> scientificName = GeneratedColumn<String>(
      'scientific_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _seasonMeta = const VerificationMeta('season');
  @override
  late final GeneratedColumn<String> season = GeneratedColumn<String>(
      'season', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _plantingDaysToMaturityMeta =
      const VerificationMeta('plantingDaysToMaturity');
  @override
  late final GeneratedColumn<int> plantingDaysToMaturity = GeneratedColumn<int>(
      'planting_days_to_maturity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        scientificName,
        description,
        season,
        plantingDaysToMaturity,
        category,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crops';
  @override
  VerificationContext validateIntegrity(Insertable<Crop> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('scientific_name')) {
      context.handle(
          _scientificNameMeta,
          scientificName.isAcceptableOrUnknown(
              data['scientific_name']!, _scientificNameMeta));
    } else if (isInserting) {
      context.missing(_scientificNameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('season')) {
      context.handle(_seasonMeta,
          season.isAcceptableOrUnknown(data['season']!, _seasonMeta));
    } else if (isInserting) {
      context.missing(_seasonMeta);
    }
    if (data.containsKey('planting_days_to_maturity')) {
      context.handle(
          _plantingDaysToMaturityMeta,
          plantingDaysToMaturity.isAcceptableOrUnknown(
              data['planting_days_to_maturity']!, _plantingDaysToMaturityMeta));
    } else if (isInserting) {
      context.missing(_plantingDaysToMaturityMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Crop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Crop(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      scientificName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}scientific_name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      season: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}season'])!,
      plantingDaysToMaturity: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}planting_days_to_maturity'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $CropsTable createAlias(String alias) {
    return $CropsTable(attachedDatabase, alias);
  }
}

class Crop extends DataClass implements Insertable<Crop> {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final String season;
  final int plantingDaysToMaturity;
  final String category;
  final DateTime createdAt;
  const Crop(
      {required this.id,
      required this.name,
      required this.scientificName,
      required this.description,
      required this.season,
      required this.plantingDaysToMaturity,
      required this.category,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['scientific_name'] = Variable<String>(scientificName);
    map['description'] = Variable<String>(description);
    map['season'] = Variable<String>(season);
    map['planting_days_to_maturity'] = Variable<int>(plantingDaysToMaturity);
    map['category'] = Variable<String>(category);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CropsCompanion toCompanion(bool nullToAbsent) {
    return CropsCompanion(
      id: Value(id),
      name: Value(name),
      scientificName: Value(scientificName),
      description: Value(description),
      season: Value(season),
      plantingDaysToMaturity: Value(plantingDaysToMaturity),
      category: Value(category),
      createdAt: Value(createdAt),
    );
  }

  factory Crop.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Crop(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      scientificName: serializer.fromJson<String>(json['scientificName']),
      description: serializer.fromJson<String>(json['description']),
      season: serializer.fromJson<String>(json['season']),
      plantingDaysToMaturity:
          serializer.fromJson<int>(json['plantingDaysToMaturity']),
      category: serializer.fromJson<String>(json['category']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'scientificName': serializer.toJson<String>(scientificName),
      'description': serializer.toJson<String>(description),
      'season': serializer.toJson<String>(season),
      'plantingDaysToMaturity': serializer.toJson<int>(plantingDaysToMaturity),
      'category': serializer.toJson<String>(category),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Crop copyWith(
          {String? id,
          String? name,
          String? scientificName,
          String? description,
          String? season,
          int? plantingDaysToMaturity,
          String? category,
          DateTime? createdAt}) =>
      Crop(
        id: id ?? this.id,
        name: name ?? this.name,
        scientificName: scientificName ?? this.scientificName,
        description: description ?? this.description,
        season: season ?? this.season,
        plantingDaysToMaturity:
            plantingDaysToMaturity ?? this.plantingDaysToMaturity,
        category: category ?? this.category,
        createdAt: createdAt ?? this.createdAt,
      );
  Crop copyWithCompanion(CropsCompanion data) {
    return Crop(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      scientificName: data.scientificName.present
          ? data.scientificName.value
          : this.scientificName,
      description:
          data.description.present ? data.description.value : this.description,
      season: data.season.present ? data.season.value : this.season,
      plantingDaysToMaturity: data.plantingDaysToMaturity.present
          ? data.plantingDaysToMaturity.value
          : this.plantingDaysToMaturity,
      category: data.category.present ? data.category.value : this.category,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Crop(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scientificName: $scientificName, ')
          ..write('description: $description, ')
          ..write('season: $season, ')
          ..write('plantingDaysToMaturity: $plantingDaysToMaturity, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, scientificName, description, season,
      plantingDaysToMaturity, category, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Crop &&
          other.id == this.id &&
          other.name == this.name &&
          other.scientificName == this.scientificName &&
          other.description == this.description &&
          other.season == this.season &&
          other.plantingDaysToMaturity == this.plantingDaysToMaturity &&
          other.category == this.category &&
          other.createdAt == this.createdAt);
}

class CropsCompanion extends UpdateCompanion<Crop> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> scientificName;
  final Value<String> description;
  final Value<String> season;
  final Value<int> plantingDaysToMaturity;
  final Value<String> category;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CropsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.description = const Value.absent(),
    this.season = const Value.absent(),
    this.plantingDaysToMaturity = const Value.absent(),
    this.category = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropsCompanion.insert({
    required String id,
    required String name,
    required String scientificName,
    required String description,
    required String season,
    required int plantingDaysToMaturity,
    required String category,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        scientificName = Value(scientificName),
        description = Value(description),
        season = Value(season),
        plantingDaysToMaturity = Value(plantingDaysToMaturity),
        category = Value(category),
        createdAt = Value(createdAt);
  static Insertable<Crop> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? scientificName,
    Expression<String>? description,
    Expression<String>? season,
    Expression<int>? plantingDaysToMaturity,
    Expression<String>? category,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (scientificName != null) 'scientific_name': scientificName,
      if (description != null) 'description': description,
      if (season != null) 'season': season,
      if (plantingDaysToMaturity != null)
        'planting_days_to_maturity': plantingDaysToMaturity,
      if (category != null) 'category': category,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? scientificName,
      Value<String>? description,
      Value<String>? season,
      Value<int>? plantingDaysToMaturity,
      Value<String>? category,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return CropsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      scientificName: scientificName ?? this.scientificName,
      description: description ?? this.description,
      season: season ?? this.season,
      plantingDaysToMaturity:
          plantingDaysToMaturity ?? this.plantingDaysToMaturity,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (scientificName.present) {
      map['scientific_name'] = Variable<String>(scientificName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (season.present) {
      map['season'] = Variable<String>(season.value);
    }
    if (plantingDaysToMaturity.present) {
      map['planting_days_to_maturity'] =
          Variable<int>(plantingDaysToMaturity.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scientificName: $scientificName, ')
          ..write('description: $description, ')
          ..write('season: $season, ')
          ..write('plantingDaysToMaturity: $plantingDaysToMaturity, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlotsTable extends Plots with TableInfo<$PlotsTable, PlotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _areaInHectaresMeta =
      const VerificationMeta('areaInHectares');
  @override
  late final GeneratedColumn<double> areaInHectares = GeneratedColumn<double>(
      'area_in_hectares', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<String> cropId = GeneratedColumn<String>(
      'crop_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES crops (id) ON DELETE SET NULL'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        latitude,
        longitude,
        areaInHectares,
        cropId,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plots';
  @override
  VerificationContext validateIntegrity(Insertable<PlotRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('area_in_hectares')) {
      context.handle(
          _areaInHectaresMeta,
          areaInHectares.isAcceptableOrUnknown(
              data['area_in_hectares']!, _areaInHectaresMeta));
    } else if (isInserting) {
      context.missing(_areaInHectaresMeta);
    }
    if (data.containsKey('crop_id')) {
      context.handle(_cropIdMeta,
          cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlotRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      areaInHectares: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}area_in_hectares'])!,
      cropId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}crop_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  $PlotsTable createAlias(String alias) {
    return $PlotsTable(attachedDatabase, alias);
  }
}

class PlotRow extends DataClass implements Insertable<PlotRow> {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final double areaInHectares;
  final String? cropId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const PlotRow(
      {required this.id,
      required this.name,
      required this.latitude,
      required this.longitude,
      required this.areaInHectares,
      this.cropId,
      required this.createdAt,
      this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['area_in_hectares'] = Variable<double>(areaInHectares);
    if (!nullToAbsent || cropId != null) {
      map['crop_id'] = Variable<String>(cropId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  PlotsCompanion toCompanion(bool nullToAbsent) {
    return PlotsCompanion(
      id: Value(id),
      name: Value(name),
      latitude: Value(latitude),
      longitude: Value(longitude),
      areaInHectares: Value(areaInHectares),
      cropId:
          cropId == null && nullToAbsent ? const Value.absent() : Value(cropId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory PlotRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlotRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      areaInHectares: serializer.fromJson<double>(json['areaInHectares']),
      cropId: serializer.fromJson<String?>(json['cropId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'areaInHectares': serializer.toJson<double>(areaInHectares),
      'cropId': serializer.toJson<String?>(cropId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  PlotRow copyWith(
          {String? id,
          String? name,
          double? latitude,
          double? longitude,
          double? areaInHectares,
          Value<String?> cropId = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> updatedAt = const Value.absent()}) =>
      PlotRow(
        id: id ?? this.id,
        name: name ?? this.name,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        areaInHectares: areaInHectares ?? this.areaInHectares,
        cropId: cropId.present ? cropId.value : this.cropId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
      );
  PlotRow copyWithCompanion(PlotsCompanion data) {
    return PlotRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      areaInHectares: data.areaInHectares.present
          ? data.areaInHectares.value
          : this.areaInHectares,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlotRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('areaInHectares: $areaInHectares, ')
          ..write('cropId: $cropId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, latitude, longitude, areaInHectares,
      cropId, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlotRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.areaInHectares == this.areaInHectares &&
          other.cropId == this.cropId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PlotsCompanion extends UpdateCompanion<PlotRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> areaInHectares;
  final Value<String?> cropId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> rowid;
  const PlotsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.areaInHectares = const Value.absent(),
    this.cropId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlotsCompanion.insert({
    required String id,
    required String name,
    required double latitude,
    required double longitude,
    required double areaInHectares,
    this.cropId = const Value.absent(),
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        latitude = Value(latitude),
        longitude = Value(longitude),
        areaInHectares = Value(areaInHectares),
        createdAt = Value(createdAt);
  static Insertable<PlotRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? areaInHectares,
    Expression<String>? cropId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (areaInHectares != null) 'area_in_hectares': areaInHectares,
      if (cropId != null) 'crop_id': cropId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlotsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<double>? areaInHectares,
      Value<String?>? cropId,
      Value<DateTime>? createdAt,
      Value<DateTime?>? updatedAt,
      Value<int>? rowid}) {
    return PlotsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      areaInHectares: areaInHectares ?? this.areaInHectares,
      cropId: cropId ?? this.cropId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (areaInHectares.present) {
      map['area_in_hectares'] = Variable<double>(areaInHectares.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<String>(cropId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlotsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('areaInHectares: $areaInHectares, ')
          ..write('cropId: $cropId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlantsTable extends Plants with TableInfo<$PlantsTable, Plant> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<String> cropId = GeneratedColumn<String>(
      'crop_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES crops (id) ON DELETE RESTRICT'));
  static const VerificationMeta _plotIdMeta = const VerificationMeta('plotId');
  @override
  late final GeneratedColumn<String> plotId = GeneratedColumn<String>(
      'plot_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES plots (id) ON DELETE RESTRICT'));
  static const VerificationMeta _plantedDateMeta =
      const VerificationMeta('plantedDate');
  @override
  late final GeneratedColumn<DateTime> plantedDate = GeneratedColumn<DateTime>(
      'planted_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _healthStatusMeta =
      const VerificationMeta('healthStatus');
  @override
  late final GeneratedColumn<String> healthStatus = GeneratedColumn<String>(
      'health_status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        cropId,
        plotId,
        plantedDate,
        healthStatus,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plants';
  @override
  VerificationContext validateIntegrity(Insertable<Plant> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('crop_id')) {
      context.handle(_cropIdMeta,
          cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta));
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('plot_id')) {
      context.handle(_plotIdMeta,
          plotId.isAcceptableOrUnknown(data['plot_id']!, _plotIdMeta));
    } else if (isInserting) {
      context.missing(_plotIdMeta);
    }
    if (data.containsKey('planted_date')) {
      context.handle(
          _plantedDateMeta,
          plantedDate.isAcceptableOrUnknown(
              data['planted_date']!, _plantedDateMeta));
    } else if (isInserting) {
      context.missing(_plantedDateMeta);
    }
    if (data.containsKey('health_status')) {
      context.handle(
          _healthStatusMeta,
          healthStatus.isAcceptableOrUnknown(
              data['health_status']!, _healthStatusMeta));
    } else if (isInserting) {
      context.missing(_healthStatusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Plant map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Plant(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      cropId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}crop_id'])!,
      plotId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plot_id'])!,
      plantedDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}planted_date'])!,
      healthStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}health_status'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PlantsTable createAlias(String alias) {
    return $PlantsTable(attachedDatabase, alias);
  }
}

class Plant extends DataClass implements Insertable<Plant> {
  final String id;
  final String cropId;
  final String plotId;
  final DateTime plantedDate;
  final String healthStatus;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Plant(
      {required this.id,
      required this.cropId,
      required this.plotId,
      required this.plantedDate,
      required this.healthStatus,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['crop_id'] = Variable<String>(cropId);
    map['plot_id'] = Variable<String>(plotId);
    map['planted_date'] = Variable<DateTime>(plantedDate);
    map['health_status'] = Variable<String>(healthStatus);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlantsCompanion toCompanion(bool nullToAbsent) {
    return PlantsCompanion(
      id: Value(id),
      cropId: Value(cropId),
      plotId: Value(plotId),
      plantedDate: Value(plantedDate),
      healthStatus: Value(healthStatus),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Plant.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Plant(
      id: serializer.fromJson<String>(json['id']),
      cropId: serializer.fromJson<String>(json['cropId']),
      plotId: serializer.fromJson<String>(json['plotId']),
      plantedDate: serializer.fromJson<DateTime>(json['plantedDate']),
      healthStatus: serializer.fromJson<String>(json['healthStatus']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cropId': serializer.toJson<String>(cropId),
      'plotId': serializer.toJson<String>(plotId),
      'plantedDate': serializer.toJson<DateTime>(plantedDate),
      'healthStatus': serializer.toJson<String>(healthStatus),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Plant copyWith(
          {String? id,
          String? cropId,
          String? plotId,
          DateTime? plantedDate,
          String? healthStatus,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Plant(
        id: id ?? this.id,
        cropId: cropId ?? this.cropId,
        plotId: plotId ?? this.plotId,
        plantedDate: plantedDate ?? this.plantedDate,
        healthStatus: healthStatus ?? this.healthStatus,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Plant copyWithCompanion(PlantsCompanion data) {
    return Plant(
      id: data.id.present ? data.id.value : this.id,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      plotId: data.plotId.present ? data.plotId.value : this.plotId,
      plantedDate:
          data.plantedDate.present ? data.plantedDate.value : this.plantedDate,
      healthStatus: data.healthStatus.present
          ? data.healthStatus.value
          : this.healthStatus,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Plant(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('plotId: $plotId, ')
          ..write('plantedDate: $plantedDate, ')
          ..write('healthStatus: $healthStatus, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cropId, plotId, plantedDate, healthStatus,
      notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Plant &&
          other.id == this.id &&
          other.cropId == this.cropId &&
          other.plotId == this.plotId &&
          other.plantedDate == this.plantedDate &&
          other.healthStatus == this.healthStatus &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PlantsCompanion extends UpdateCompanion<Plant> {
  final Value<String> id;
  final Value<String> cropId;
  final Value<String> plotId;
  final Value<DateTime> plantedDate;
  final Value<String> healthStatus;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlantsCompanion({
    this.id = const Value.absent(),
    this.cropId = const Value.absent(),
    this.plotId = const Value.absent(),
    this.plantedDate = const Value.absent(),
    this.healthStatus = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlantsCompanion.insert({
    required String id,
    required String cropId,
    required String plotId,
    required DateTime plantedDate,
    required String healthStatus,
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        cropId = Value(cropId),
        plotId = Value(plotId),
        plantedDate = Value(plantedDate),
        healthStatus = Value(healthStatus),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Plant> custom({
    Expression<String>? id,
    Expression<String>? cropId,
    Expression<String>? plotId,
    Expression<DateTime>? plantedDate,
    Expression<String>? healthStatus,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cropId != null) 'crop_id': cropId,
      if (plotId != null) 'plot_id': plotId,
      if (plantedDate != null) 'planted_date': plantedDate,
      if (healthStatus != null) 'health_status': healthStatus,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlantsCompanion copyWith(
      {Value<String>? id,
      Value<String>? cropId,
      Value<String>? plotId,
      Value<DateTime>? plantedDate,
      Value<String>? healthStatus,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return PlantsCompanion(
      id: id ?? this.id,
      cropId: cropId ?? this.cropId,
      plotId: plotId ?? this.plotId,
      plantedDate: plantedDate ?? this.plantedDate,
      healthStatus: healthStatus ?? this.healthStatus,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<String>(cropId.value);
    }
    if (plotId.present) {
      map['plot_id'] = Variable<String>(plotId.value);
    }
    if (plantedDate.present) {
      map['planted_date'] = Variable<DateTime>(plantedDate.value);
    }
    if (healthStatus.present) {
      map['health_status'] = Variable<String>(healthStatus.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlantsCompanion(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('plotId: $plotId, ')
          ..write('plantedDate: $plantedDate, ')
          ..write('healthStatus: $healthStatus, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ObservationsTable extends Observations
    with TableInfo<$ObservationsTable, Observation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _plantIdMeta =
      const VerificationMeta('plantId');
  @override
  late final GeneratedColumn<String> plantId = GeneratedColumn<String>(
      'plant_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES plants (id) ON DELETE CASCADE'));
  static const VerificationMeta _observedAtMeta =
      const VerificationMeta('observedAt');
  @override
  late final GeneratedColumn<DateTime> observedAt = GeneratedColumn<DateTime>(
      'observed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _symptomsMeta =
      const VerificationMeta('symptoms');
  @override
  late final GeneratedColumn<String> symptoms = GeneratedColumn<String>(
      'symptoms', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> diseases =
      GeneratedColumn<String>('diseases', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('[]'))
          .withConverter<List<String>>($ObservationsTable.$converterdiseases);
  static const VerificationMeta _treatmentMeta =
      const VerificationMeta('treatment');
  @override
  late final GeneratedColumn<String> treatment = GeneratedColumn<String>(
      'treatment', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _growthStageMeta =
      const VerificationMeta('growthStage');
  @override
  late final GeneratedColumn<String> growthStage = GeneratedColumn<String>(
      'growth_stage', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        plantId,
        observedAt,
        symptoms,
        diseases,
        treatment,
        notes,
        growthStage,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'observations';
  @override
  VerificationContext validateIntegrity(Insertable<Observation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plant_id')) {
      context.handle(_plantIdMeta,
          plantId.isAcceptableOrUnknown(data['plant_id']!, _plantIdMeta));
    } else if (isInserting) {
      context.missing(_plantIdMeta);
    }
    if (data.containsKey('observed_at')) {
      context.handle(
          _observedAtMeta,
          observedAt.isAcceptableOrUnknown(
              data['observed_at']!, _observedAtMeta));
    } else if (isInserting) {
      context.missing(_observedAtMeta);
    }
    if (data.containsKey('symptoms')) {
      context.handle(_symptomsMeta,
          symptoms.isAcceptableOrUnknown(data['symptoms']!, _symptomsMeta));
    }
    if (data.containsKey('treatment')) {
      context.handle(_treatmentMeta,
          treatment.isAcceptableOrUnknown(data['treatment']!, _treatmentMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('growth_stage')) {
      context.handle(
          _growthStageMeta,
          growthStage.isAcceptableOrUnknown(
              data['growth_stage']!, _growthStageMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Observation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Observation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      plantId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plant_id'])!,
      observedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}observed_at'])!,
      symptoms: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}symptoms']),
      diseases: $ObservationsTable.$converterdiseases.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}diseases'])!),
      treatment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}treatment']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      growthStage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}growth_stage']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ObservationsTable createAlias(String alias) {
    return $ObservationsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterdiseases =
      const DiseaseListConverter();
}

class Observation extends DataClass implements Insertable<Observation> {
  final String id;
  final String plantId;
  final DateTime observedAt;
  final String? symptoms;
  final List<String> diseases;
  final String? treatment;
  final String? notes;
  final String? growthStage;
  final DateTime createdAt;
  const Observation(
      {required this.id,
      required this.plantId,
      required this.observedAt,
      this.symptoms,
      required this.diseases,
      this.treatment,
      this.notes,
      this.growthStage,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plant_id'] = Variable<String>(plantId);
    map['observed_at'] = Variable<DateTime>(observedAt);
    if (!nullToAbsent || symptoms != null) {
      map['symptoms'] = Variable<String>(symptoms);
    }
    {
      map['diseases'] = Variable<String>(
          $ObservationsTable.$converterdiseases.toSql(diseases));
    }
    if (!nullToAbsent || treatment != null) {
      map['treatment'] = Variable<String>(treatment);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || growthStage != null) {
      map['growth_stage'] = Variable<String>(growthStage);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ObservationsCompanion toCompanion(bool nullToAbsent) {
    return ObservationsCompanion(
      id: Value(id),
      plantId: Value(plantId),
      observedAt: Value(observedAt),
      symptoms: symptoms == null && nullToAbsent
          ? const Value.absent()
          : Value(symptoms),
      diseases: Value(diseases),
      treatment: treatment == null && nullToAbsent
          ? const Value.absent()
          : Value(treatment),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      growthStage: growthStage == null && nullToAbsent
          ? const Value.absent()
          : Value(growthStage),
      createdAt: Value(createdAt),
    );
  }

  factory Observation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Observation(
      id: serializer.fromJson<String>(json['id']),
      plantId: serializer.fromJson<String>(json['plantId']),
      observedAt: serializer.fromJson<DateTime>(json['observedAt']),
      symptoms: serializer.fromJson<String?>(json['symptoms']),
      diseases: serializer.fromJson<List<String>>(json['diseases']),
      treatment: serializer.fromJson<String?>(json['treatment']),
      notes: serializer.fromJson<String?>(json['notes']),
      growthStage: serializer.fromJson<String?>(json['growthStage']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'plantId': serializer.toJson<String>(plantId),
      'observedAt': serializer.toJson<DateTime>(observedAt),
      'symptoms': serializer.toJson<String?>(symptoms),
      'diseases': serializer.toJson<List<String>>(diseases),
      'treatment': serializer.toJson<String?>(treatment),
      'notes': serializer.toJson<String?>(notes),
      'growthStage': serializer.toJson<String?>(growthStage),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Observation copyWith(
          {String? id,
          String? plantId,
          DateTime? observedAt,
          Value<String?> symptoms = const Value.absent(),
          List<String>? diseases,
          Value<String?> treatment = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> growthStage = const Value.absent(),
          DateTime? createdAt}) =>
      Observation(
        id: id ?? this.id,
        plantId: plantId ?? this.plantId,
        observedAt: observedAt ?? this.observedAt,
        symptoms: symptoms.present ? symptoms.value : this.symptoms,
        diseases: diseases ?? this.diseases,
        treatment: treatment.present ? treatment.value : this.treatment,
        notes: notes.present ? notes.value : this.notes,
        growthStage: growthStage.present ? growthStage.value : this.growthStage,
        createdAt: createdAt ?? this.createdAt,
      );
  Observation copyWithCompanion(ObservationsCompanion data) {
    return Observation(
      id: data.id.present ? data.id.value : this.id,
      plantId: data.plantId.present ? data.plantId.value : this.plantId,
      observedAt:
          data.observedAt.present ? data.observedAt.value : this.observedAt,
      symptoms: data.symptoms.present ? data.symptoms.value : this.symptoms,
      diseases: data.diseases.present ? data.diseases.value : this.diseases,
      treatment: data.treatment.present ? data.treatment.value : this.treatment,
      notes: data.notes.present ? data.notes.value : this.notes,
      growthStage:
          data.growthStage.present ? data.growthStage.value : this.growthStage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Observation(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('observedAt: $observedAt, ')
          ..write('symptoms: $symptoms, ')
          ..write('diseases: $diseases, ')
          ..write('treatment: $treatment, ')
          ..write('notes: $notes, ')
          ..write('growthStage: $growthStage, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, plantId, observedAt, symptoms, diseases,
      treatment, notes, growthStage, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Observation &&
          other.id == this.id &&
          other.plantId == this.plantId &&
          other.observedAt == this.observedAt &&
          other.symptoms == this.symptoms &&
          other.diseases == this.diseases &&
          other.treatment == this.treatment &&
          other.notes == this.notes &&
          other.growthStage == this.growthStage &&
          other.createdAt == this.createdAt);
}

class ObservationsCompanion extends UpdateCompanion<Observation> {
  final Value<String> id;
  final Value<String> plantId;
  final Value<DateTime> observedAt;
  final Value<String?> symptoms;
  final Value<List<String>> diseases;
  final Value<String?> treatment;
  final Value<String?> notes;
  final Value<String?> growthStage;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ObservationsCompanion({
    this.id = const Value.absent(),
    this.plantId = const Value.absent(),
    this.observedAt = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.diseases = const Value.absent(),
    this.treatment = const Value.absent(),
    this.notes = const Value.absent(),
    this.growthStage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ObservationsCompanion.insert({
    required String id,
    required String plantId,
    required DateTime observedAt,
    this.symptoms = const Value.absent(),
    this.diseases = const Value.absent(),
    this.treatment = const Value.absent(),
    this.notes = const Value.absent(),
    this.growthStage = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        plantId = Value(plantId),
        observedAt = Value(observedAt),
        createdAt = Value(createdAt);
  static Insertable<Observation> custom({
    Expression<String>? id,
    Expression<String>? plantId,
    Expression<DateTime>? observedAt,
    Expression<String>? symptoms,
    Expression<String>? diseases,
    Expression<String>? treatment,
    Expression<String>? notes,
    Expression<String>? growthStage,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plantId != null) 'plant_id': plantId,
      if (observedAt != null) 'observed_at': observedAt,
      if (symptoms != null) 'symptoms': symptoms,
      if (diseases != null) 'diseases': diseases,
      if (treatment != null) 'treatment': treatment,
      if (notes != null) 'notes': notes,
      if (growthStage != null) 'growth_stage': growthStage,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ObservationsCompanion copyWith(
      {Value<String>? id,
      Value<String>? plantId,
      Value<DateTime>? observedAt,
      Value<String?>? symptoms,
      Value<List<String>>? diseases,
      Value<String?>? treatment,
      Value<String?>? notes,
      Value<String?>? growthStage,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return ObservationsCompanion(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      observedAt: observedAt ?? this.observedAt,
      symptoms: symptoms ?? this.symptoms,
      diseases: diseases ?? this.diseases,
      treatment: treatment ?? this.treatment,
      notes: notes ?? this.notes,
      growthStage: growthStage ?? this.growthStage,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (plantId.present) {
      map['plant_id'] = Variable<String>(plantId.value);
    }
    if (observedAt.present) {
      map['observed_at'] = Variable<DateTime>(observedAt.value);
    }
    if (symptoms.present) {
      map['symptoms'] = Variable<String>(symptoms.value);
    }
    if (diseases.present) {
      map['diseases'] = Variable<String>(
          $ObservationsTable.$converterdiseases.toSql(diseases.value));
    }
    if (treatment.present) {
      map['treatment'] = Variable<String>(treatment.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (growthStage.present) {
      map['growth_stage'] = Variable<String>(growthStage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ObservationsCompanion(')
          ..write('id: $id, ')
          ..write('plantId: $plantId, ')
          ..write('observedAt: $observedAt, ')
          ..write('symptoms: $symptoms, ')
          ..write('diseases: $diseases, ')
          ..write('treatment: $treatment, ')
          ..write('notes: $notes, ')
          ..write('growthStage: $growthStage, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhotosTable extends Photos with TableInfo<$PhotosTable, Photo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _observationIdMeta =
      const VerificationMeta('observationId');
  @override
  late final GeneratedColumn<String> observationId = GeneratedColumn<String>(
      'observation_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES observations (id) ON DELETE CASCADE'));
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _capturedAtMeta =
      const VerificationMeta('capturedAt');
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
      'captured_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
      'width', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
      'height', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        observationId,
        localPath,
        source,
        capturedAt,
        mimeType,
        width,
        height,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(Insertable<Photo> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('observation_id')) {
      context.handle(
          _observationIdMeta,
          observationId.isAcceptableOrUnknown(
              data['observation_id']!, _observationIdMeta));
    } else if (isInserting) {
      context.missing(_observationIdMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('captured_at')) {
      context.handle(
          _capturedAtMeta,
          capturedAt.isAcceptableOrUnknown(
              data['captured_at']!, _capturedAtMeta));
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    }
    if (data.containsKey('width')) {
      context.handle(
          _widthMeta, width.isAcceptableOrUnknown(data['width']!, _widthMeta));
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta,
          height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Photo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Photo(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      observationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}observation_id'])!,
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      capturedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}captured_at'])!,
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type']),
      width: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}width']),
      height: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}height']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }
}

class Photo extends DataClass implements Insertable<Photo> {
  final String id;
  final String observationId;
  final String localPath;
  final String source;
  final DateTime capturedAt;
  final String? mimeType;
  final int? width;
  final int? height;
  final DateTime createdAt;
  const Photo(
      {required this.id,
      required this.observationId,
      required this.localPath,
      required this.source,
      required this.capturedAt,
      this.mimeType,
      this.width,
      this.height,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['observation_id'] = Variable<String>(observationId);
    map['local_path'] = Variable<String>(localPath);
    map['source'] = Variable<String>(source);
    map['captured_at'] = Variable<DateTime>(capturedAt);
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      observationId: Value(observationId),
      localPath: Value(localPath),
      source: Value(source),
      capturedAt: Value(capturedAt),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      width:
          width == null && nullToAbsent ? const Value.absent() : Value(width),
      height:
          height == null && nullToAbsent ? const Value.absent() : Value(height),
      createdAt: Value(createdAt),
    );
  }

  factory Photo.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Photo(
      id: serializer.fromJson<String>(json['id']),
      observationId: serializer.fromJson<String>(json['observationId']),
      localPath: serializer.fromJson<String>(json['localPath']),
      source: serializer.fromJson<String>(json['source']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'observationId': serializer.toJson<String>(observationId),
      'localPath': serializer.toJson<String>(localPath),
      'source': serializer.toJson<String>(source),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
      'mimeType': serializer.toJson<String?>(mimeType),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Photo copyWith(
          {String? id,
          String? observationId,
          String? localPath,
          String? source,
          DateTime? capturedAt,
          Value<String?> mimeType = const Value.absent(),
          Value<int?> width = const Value.absent(),
          Value<int?> height = const Value.absent(),
          DateTime? createdAt}) =>
      Photo(
        id: id ?? this.id,
        observationId: observationId ?? this.observationId,
        localPath: localPath ?? this.localPath,
        source: source ?? this.source,
        capturedAt: capturedAt ?? this.capturedAt,
        mimeType: mimeType.present ? mimeType.value : this.mimeType,
        width: width.present ? width.value : this.width,
        height: height.present ? height.value : this.height,
        createdAt: createdAt ?? this.createdAt,
      );
  Photo copyWithCompanion(PhotosCompanion data) {
    return Photo(
      id: data.id.present ? data.id.value : this.id,
      observationId: data.observationId.present
          ? data.observationId.value
          : this.observationId,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      source: data.source.present ? data.source.value : this.source,
      capturedAt:
          data.capturedAt.present ? data.capturedAt.value : this.capturedAt,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Photo(')
          ..write('id: $id, ')
          ..write('observationId: $observationId, ')
          ..write('localPath: $localPath, ')
          ..write('source: $source, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('mimeType: $mimeType, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, observationId, localPath, source,
      capturedAt, mimeType, width, height, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Photo &&
          other.id == this.id &&
          other.observationId == this.observationId &&
          other.localPath == this.localPath &&
          other.source == this.source &&
          other.capturedAt == this.capturedAt &&
          other.mimeType == this.mimeType &&
          other.width == this.width &&
          other.height == this.height &&
          other.createdAt == this.createdAt);
}

class PhotosCompanion extends UpdateCompanion<Photo> {
  final Value<String> id;
  final Value<String> observationId;
  final Value<String> localPath;
  final Value<String> source;
  final Value<DateTime> capturedAt;
  final Value<String?> mimeType;
  final Value<int?> width;
  final Value<int?> height;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.observationId = const Value.absent(),
    this.localPath = const Value.absent(),
    this.source = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotosCompanion.insert({
    required String id,
    required String observationId,
    required String localPath,
    required String source,
    required DateTime capturedAt,
    this.mimeType = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        observationId = Value(observationId),
        localPath = Value(localPath),
        source = Value(source),
        capturedAt = Value(capturedAt),
        createdAt = Value(createdAt);
  static Insertable<Photo> custom({
    Expression<String>? id,
    Expression<String>? observationId,
    Expression<String>? localPath,
    Expression<String>? source,
    Expression<DateTime>? capturedAt,
    Expression<String>? mimeType,
    Expression<int>? width,
    Expression<int>? height,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (observationId != null) 'observation_id': observationId,
      if (localPath != null) 'local_path': localPath,
      if (source != null) 'source': source,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (mimeType != null) 'mime_type': mimeType,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotosCompanion copyWith(
      {Value<String>? id,
      Value<String>? observationId,
      Value<String>? localPath,
      Value<String>? source,
      Value<DateTime>? capturedAt,
      Value<String?>? mimeType,
      Value<int?>? width,
      Value<int?>? height,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return PhotosCompanion(
      id: id ?? this.id,
      observationId: observationId ?? this.observationId,
      localPath: localPath ?? this.localPath,
      source: source ?? this.source,
      capturedAt: capturedAt ?? this.capturedAt,
      mimeType: mimeType ?? this.mimeType,
      width: width ?? this.width,
      height: height ?? this.height,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (observationId.present) {
      map['observation_id'] = Variable<String>(observationId.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('observationId: $observationId, ')
          ..write('localPath: $localPath, ')
          ..write('source: $source, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('mimeType: $mimeType, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PredictionsTable extends Predictions
    with TableInfo<$PredictionsTable, Prediction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PredictionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _observationIdMeta =
      const VerificationMeta('observationId');
  @override
  late final GeneratedColumn<String> observationId = GeneratedColumn<String>(
      'observation_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES observations (id) ON DELETE CASCADE'));
  static const VerificationMeta _photoIdMeta =
      const VerificationMeta('photoId');
  @override
  late final GeneratedColumn<String> photoId = GeneratedColumn<String>(
      'photo_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES photos (id) ON DELETE SET NULL'));
  static const VerificationMeta _resultLabelMeta =
      const VerificationMeta('resultLabel');
  @override
  late final GeneratedColumn<String> resultLabel = GeneratedColumn<String>(
      'result_label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _confidenceMeta =
      const VerificationMeta('confidence');
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
      'confidence', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _modelNameMeta =
      const VerificationMeta('modelName');
  @override
  late final GeneratedColumn<String> modelName = GeneratedColumn<String>(
      'model_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _modelVersionMeta =
      const VerificationMeta('modelVersion');
  @override
  late final GeneratedColumn<String> modelVersion = GeneratedColumn<String>(
      'model_version', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _analyzedAtMeta =
      const VerificationMeta('analyzedAt');
  @override
  late final GeneratedColumn<DateTime> analyzedAt = GeneratedColumn<DateTime>(
      'analyzed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isIndicativeMeta =
      const VerificationMeta('isIndicative');
  @override
  late final GeneratedColumn<bool> isIndicative = GeneratedColumn<bool>(
      'is_indicative', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_indicative" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        observationId,
        photoId,
        resultLabel,
        confidence,
        modelName,
        modelVersion,
        analyzedAt,
        isIndicative
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'predictions';
  @override
  VerificationContext validateIntegrity(Insertable<Prediction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('observation_id')) {
      context.handle(
          _observationIdMeta,
          observationId.isAcceptableOrUnknown(
              data['observation_id']!, _observationIdMeta));
    } else if (isInserting) {
      context.missing(_observationIdMeta);
    }
    if (data.containsKey('photo_id')) {
      context.handle(_photoIdMeta,
          photoId.isAcceptableOrUnknown(data['photo_id']!, _photoIdMeta));
    }
    if (data.containsKey('result_label')) {
      context.handle(
          _resultLabelMeta,
          resultLabel.isAcceptableOrUnknown(
              data['result_label']!, _resultLabelMeta));
    } else if (isInserting) {
      context.missing(_resultLabelMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
          _confidenceMeta,
          confidence.isAcceptableOrUnknown(
              data['confidence']!, _confidenceMeta));
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('model_name')) {
      context.handle(_modelNameMeta,
          modelName.isAcceptableOrUnknown(data['model_name']!, _modelNameMeta));
    } else if (isInserting) {
      context.missing(_modelNameMeta);
    }
    if (data.containsKey('model_version')) {
      context.handle(
          _modelVersionMeta,
          modelVersion.isAcceptableOrUnknown(
              data['model_version']!, _modelVersionMeta));
    } else if (isInserting) {
      context.missing(_modelVersionMeta);
    }
    if (data.containsKey('analyzed_at')) {
      context.handle(
          _analyzedAtMeta,
          analyzedAt.isAcceptableOrUnknown(
              data['analyzed_at']!, _analyzedAtMeta));
    } else if (isInserting) {
      context.missing(_analyzedAtMeta);
    }
    if (data.containsKey('is_indicative')) {
      context.handle(
          _isIndicativeMeta,
          isIndicative.isAcceptableOrUnknown(
              data['is_indicative']!, _isIndicativeMeta));
    } else if (isInserting) {
      context.missing(_isIndicativeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prediction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prediction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      observationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}observation_id'])!,
      photoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_id']),
      resultLabel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}result_label'])!,
      confidence: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}confidence'])!,
      modelName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_name'])!,
      modelVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_version'])!,
      analyzedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}analyzed_at'])!,
      isIndicative: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_indicative'])!,
    );
  }

  @override
  $PredictionsTable createAlias(String alias) {
    return $PredictionsTable(attachedDatabase, alias);
  }
}

class Prediction extends DataClass implements Insertable<Prediction> {
  final String id;
  final String observationId;
  final String? photoId;
  final String resultLabel;
  final double confidence;
  final String modelName;
  final String modelVersion;
  final DateTime analyzedAt;
  final bool isIndicative;
  const Prediction(
      {required this.id,
      required this.observationId,
      this.photoId,
      required this.resultLabel,
      required this.confidence,
      required this.modelName,
      required this.modelVersion,
      required this.analyzedAt,
      required this.isIndicative});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['observation_id'] = Variable<String>(observationId);
    if (!nullToAbsent || photoId != null) {
      map['photo_id'] = Variable<String>(photoId);
    }
    map['result_label'] = Variable<String>(resultLabel);
    map['confidence'] = Variable<double>(confidence);
    map['model_name'] = Variable<String>(modelName);
    map['model_version'] = Variable<String>(modelVersion);
    map['analyzed_at'] = Variable<DateTime>(analyzedAt);
    map['is_indicative'] = Variable<bool>(isIndicative);
    return map;
  }

  PredictionsCompanion toCompanion(bool nullToAbsent) {
    return PredictionsCompanion(
      id: Value(id),
      observationId: Value(observationId),
      photoId: photoId == null && nullToAbsent
          ? const Value.absent()
          : Value(photoId),
      resultLabel: Value(resultLabel),
      confidence: Value(confidence),
      modelName: Value(modelName),
      modelVersion: Value(modelVersion),
      analyzedAt: Value(analyzedAt),
      isIndicative: Value(isIndicative),
    );
  }

  factory Prediction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prediction(
      id: serializer.fromJson<String>(json['id']),
      observationId: serializer.fromJson<String>(json['observationId']),
      photoId: serializer.fromJson<String?>(json['photoId']),
      resultLabel: serializer.fromJson<String>(json['resultLabel']),
      confidence: serializer.fromJson<double>(json['confidence']),
      modelName: serializer.fromJson<String>(json['modelName']),
      modelVersion: serializer.fromJson<String>(json['modelVersion']),
      analyzedAt: serializer.fromJson<DateTime>(json['analyzedAt']),
      isIndicative: serializer.fromJson<bool>(json['isIndicative']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'observationId': serializer.toJson<String>(observationId),
      'photoId': serializer.toJson<String?>(photoId),
      'resultLabel': serializer.toJson<String>(resultLabel),
      'confidence': serializer.toJson<double>(confidence),
      'modelName': serializer.toJson<String>(modelName),
      'modelVersion': serializer.toJson<String>(modelVersion),
      'analyzedAt': serializer.toJson<DateTime>(analyzedAt),
      'isIndicative': serializer.toJson<bool>(isIndicative),
    };
  }

  Prediction copyWith(
          {String? id,
          String? observationId,
          Value<String?> photoId = const Value.absent(),
          String? resultLabel,
          double? confidence,
          String? modelName,
          String? modelVersion,
          DateTime? analyzedAt,
          bool? isIndicative}) =>
      Prediction(
        id: id ?? this.id,
        observationId: observationId ?? this.observationId,
        photoId: photoId.present ? photoId.value : this.photoId,
        resultLabel: resultLabel ?? this.resultLabel,
        confidence: confidence ?? this.confidence,
        modelName: modelName ?? this.modelName,
        modelVersion: modelVersion ?? this.modelVersion,
        analyzedAt: analyzedAt ?? this.analyzedAt,
        isIndicative: isIndicative ?? this.isIndicative,
      );
  Prediction copyWithCompanion(PredictionsCompanion data) {
    return Prediction(
      id: data.id.present ? data.id.value : this.id,
      observationId: data.observationId.present
          ? data.observationId.value
          : this.observationId,
      photoId: data.photoId.present ? data.photoId.value : this.photoId,
      resultLabel:
          data.resultLabel.present ? data.resultLabel.value : this.resultLabel,
      confidence:
          data.confidence.present ? data.confidence.value : this.confidence,
      modelName: data.modelName.present ? data.modelName.value : this.modelName,
      modelVersion: data.modelVersion.present
          ? data.modelVersion.value
          : this.modelVersion,
      analyzedAt:
          data.analyzedAt.present ? data.analyzedAt.value : this.analyzedAt,
      isIndicative: data.isIndicative.present
          ? data.isIndicative.value
          : this.isIndicative,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prediction(')
          ..write('id: $id, ')
          ..write('observationId: $observationId, ')
          ..write('photoId: $photoId, ')
          ..write('resultLabel: $resultLabel, ')
          ..write('confidence: $confidence, ')
          ..write('modelName: $modelName, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('analyzedAt: $analyzedAt, ')
          ..write('isIndicative: $isIndicative')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, observationId, photoId, resultLabel,
      confidence, modelName, modelVersion, analyzedAt, isIndicative);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prediction &&
          other.id == this.id &&
          other.observationId == this.observationId &&
          other.photoId == this.photoId &&
          other.resultLabel == this.resultLabel &&
          other.confidence == this.confidence &&
          other.modelName == this.modelName &&
          other.modelVersion == this.modelVersion &&
          other.analyzedAt == this.analyzedAt &&
          other.isIndicative == this.isIndicative);
}

class PredictionsCompanion extends UpdateCompanion<Prediction> {
  final Value<String> id;
  final Value<String> observationId;
  final Value<String?> photoId;
  final Value<String> resultLabel;
  final Value<double> confidence;
  final Value<String> modelName;
  final Value<String> modelVersion;
  final Value<DateTime> analyzedAt;
  final Value<bool> isIndicative;
  final Value<int> rowid;
  const PredictionsCompanion({
    this.id = const Value.absent(),
    this.observationId = const Value.absent(),
    this.photoId = const Value.absent(),
    this.resultLabel = const Value.absent(),
    this.confidence = const Value.absent(),
    this.modelName = const Value.absent(),
    this.modelVersion = const Value.absent(),
    this.analyzedAt = const Value.absent(),
    this.isIndicative = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PredictionsCompanion.insert({
    required String id,
    required String observationId,
    this.photoId = const Value.absent(),
    required String resultLabel,
    required double confidence,
    required String modelName,
    required String modelVersion,
    required DateTime analyzedAt,
    required bool isIndicative,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        observationId = Value(observationId),
        resultLabel = Value(resultLabel),
        confidence = Value(confidence),
        modelName = Value(modelName),
        modelVersion = Value(modelVersion),
        analyzedAt = Value(analyzedAt),
        isIndicative = Value(isIndicative);
  static Insertable<Prediction> custom({
    Expression<String>? id,
    Expression<String>? observationId,
    Expression<String>? photoId,
    Expression<String>? resultLabel,
    Expression<double>? confidence,
    Expression<String>? modelName,
    Expression<String>? modelVersion,
    Expression<DateTime>? analyzedAt,
    Expression<bool>? isIndicative,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (observationId != null) 'observation_id': observationId,
      if (photoId != null) 'photo_id': photoId,
      if (resultLabel != null) 'result_label': resultLabel,
      if (confidence != null) 'confidence': confidence,
      if (modelName != null) 'model_name': modelName,
      if (modelVersion != null) 'model_version': modelVersion,
      if (analyzedAt != null) 'analyzed_at': analyzedAt,
      if (isIndicative != null) 'is_indicative': isIndicative,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PredictionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? observationId,
      Value<String?>? photoId,
      Value<String>? resultLabel,
      Value<double>? confidence,
      Value<String>? modelName,
      Value<String>? modelVersion,
      Value<DateTime>? analyzedAt,
      Value<bool>? isIndicative,
      Value<int>? rowid}) {
    return PredictionsCompanion(
      id: id ?? this.id,
      observationId: observationId ?? this.observationId,
      photoId: photoId ?? this.photoId,
      resultLabel: resultLabel ?? this.resultLabel,
      confidence: confidence ?? this.confidence,
      modelName: modelName ?? this.modelName,
      modelVersion: modelVersion ?? this.modelVersion,
      analyzedAt: analyzedAt ?? this.analyzedAt,
      isIndicative: isIndicative ?? this.isIndicative,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (observationId.present) {
      map['observation_id'] = Variable<String>(observationId.value);
    }
    if (photoId.present) {
      map['photo_id'] = Variable<String>(photoId.value);
    }
    if (resultLabel.present) {
      map['result_label'] = Variable<String>(resultLabel.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (modelName.present) {
      map['model_name'] = Variable<String>(modelName.value);
    }
    if (modelVersion.present) {
      map['model_version'] = Variable<String>(modelVersion.value);
    }
    if (analyzedAt.present) {
      map['analyzed_at'] = Variable<DateTime>(analyzedAt.value);
    }
    if (isIndicative.present) {
      map['is_indicative'] = Variable<bool>(isIndicative.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PredictionsCompanion(')
          ..write('id: $id, ')
          ..write('observationId: $observationId, ')
          ..write('photoId: $photoId, ')
          ..write('resultLabel: $resultLabel, ')
          ..write('confidence: $confidence, ')
          ..write('modelName: $modelName, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('analyzedAt: $analyzedAt, ')
          ..write('isIndicative: $isIndicative, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlotPointsTable extends PlotPoints
    with TableInfo<$PlotPointsTable, PlotPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlotPointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _plotIdMeta = const VerificationMeta('plotId');
  @override
  late final GeneratedColumn<String> plotId = GeneratedColumn<String>(
      'plot_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES plots (id) ON DELETE CASCADE'));
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _altitudeMeta =
      const VerificationMeta('altitude');
  @override
  late final GeneratedColumn<double> altitude = GeneratedColumn<double>(
      'altitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _accuracyMeta =
      const VerificationMeta('accuracy');
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
      'accuracy', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, plotId, latitude, longitude, altitude, accuracy, timestamp];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plot_points';
  @override
  VerificationContext validateIntegrity(Insertable<PlotPoint> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plot_id')) {
      context.handle(_plotIdMeta,
          plotId.isAcceptableOrUnknown(data['plot_id']!, _plotIdMeta));
    } else if (isInserting) {
      context.missing(_plotIdMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('altitude')) {
      context.handle(_altitudeMeta,
          altitude.isAcceptableOrUnknown(data['altitude']!, _altitudeMeta));
    }
    if (data.containsKey('accuracy')) {
      context.handle(_accuracyMeta,
          accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlotPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlotPoint(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      plotId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plot_id'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      altitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}altitude']),
      accuracy: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}accuracy']),
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
    );
  }

  @override
  $PlotPointsTable createAlias(String alias) {
    return $PlotPointsTable(attachedDatabase, alias);
  }
}

class PlotPoint extends DataClass implements Insertable<PlotPoint> {
  final String id;
  final String plotId;
  final double latitude;
  final double longitude;
  final double? altitude;
  final double? accuracy;
  final DateTime timestamp;
  const PlotPoint(
      {required this.id,
      required this.plotId,
      required this.latitude,
      required this.longitude,
      this.altitude,
      this.accuracy,
      required this.timestamp});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plot_id'] = Variable<String>(plotId);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    if (!nullToAbsent || altitude != null) {
      map['altitude'] = Variable<double>(altitude);
    }
    if (!nullToAbsent || accuracy != null) {
      map['accuracy'] = Variable<double>(accuracy);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  PlotPointsCompanion toCompanion(bool nullToAbsent) {
    return PlotPointsCompanion(
      id: Value(id),
      plotId: Value(plotId),
      latitude: Value(latitude),
      longitude: Value(longitude),
      altitude: altitude == null && nullToAbsent
          ? const Value.absent()
          : Value(altitude),
      accuracy: accuracy == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracy),
      timestamp: Value(timestamp),
    );
  }

  factory PlotPoint.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlotPoint(
      id: serializer.fromJson<String>(json['id']),
      plotId: serializer.fromJson<String>(json['plotId']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      altitude: serializer.fromJson<double?>(json['altitude']),
      accuracy: serializer.fromJson<double?>(json['accuracy']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'plotId': serializer.toJson<String>(plotId),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'altitude': serializer.toJson<double?>(altitude),
      'accuracy': serializer.toJson<double?>(accuracy),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  PlotPoint copyWith(
          {String? id,
          String? plotId,
          double? latitude,
          double? longitude,
          Value<double?> altitude = const Value.absent(),
          Value<double?> accuracy = const Value.absent(),
          DateTime? timestamp}) =>
      PlotPoint(
        id: id ?? this.id,
        plotId: plotId ?? this.plotId,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        altitude: altitude.present ? altitude.value : this.altitude,
        accuracy: accuracy.present ? accuracy.value : this.accuracy,
        timestamp: timestamp ?? this.timestamp,
      );
  PlotPoint copyWithCompanion(PlotPointsCompanion data) {
    return PlotPoint(
      id: data.id.present ? data.id.value : this.id,
      plotId: data.plotId.present ? data.plotId.value : this.plotId,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      altitude: data.altitude.present ? data.altitude.value : this.altitude,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlotPoint(')
          ..write('id: $id, ')
          ..write('plotId: $plotId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitude: $altitude, ')
          ..write('accuracy: $accuracy, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, plotId, latitude, longitude, altitude, accuracy, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlotPoint &&
          other.id == this.id &&
          other.plotId == this.plotId &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.altitude == this.altitude &&
          other.accuracy == this.accuracy &&
          other.timestamp == this.timestamp);
}

class PlotPointsCompanion extends UpdateCompanion<PlotPoint> {
  final Value<String> id;
  final Value<String> plotId;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double?> altitude;
  final Value<double?> accuracy;
  final Value<DateTime> timestamp;
  final Value<int> rowid;
  const PlotPointsCompanion({
    this.id = const Value.absent(),
    this.plotId = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.altitude = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlotPointsCompanion.insert({
    required String id,
    required String plotId,
    required double latitude,
    required double longitude,
    this.altitude = const Value.absent(),
    this.accuracy = const Value.absent(),
    required DateTime timestamp,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        plotId = Value(plotId),
        latitude = Value(latitude),
        longitude = Value(longitude),
        timestamp = Value(timestamp);
  static Insertable<PlotPoint> custom({
    Expression<String>? id,
    Expression<String>? plotId,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? altitude,
    Expression<double>? accuracy,
    Expression<DateTime>? timestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plotId != null) 'plot_id': plotId,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (altitude != null) 'altitude': altitude,
      if (accuracy != null) 'accuracy': accuracy,
      if (timestamp != null) 'timestamp': timestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlotPointsCompanion copyWith(
      {Value<String>? id,
      Value<String>? plotId,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<double?>? altitude,
      Value<double?>? accuracy,
      Value<DateTime>? timestamp,
      Value<int>? rowid}) {
    return PlotPointsCompanion(
      id: id ?? this.id,
      plotId: plotId ?? this.plotId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      accuracy: accuracy ?? this.accuracy,
      timestamp: timestamp ?? this.timestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (plotId.present) {
      map['plot_id'] = Variable<String>(plotId.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (altitude.present) {
      map['altitude'] = Variable<double>(altitude.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlotPointsCompanion(')
          ..write('id: $id, ')
          ..write('plotId: $plotId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitude: $altitude, ')
          ..write('accuracy: $accuracy, ')
          ..write('timestamp: $timestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TerrainMeasurementsTable extends TerrainMeasurements
    with TableInfo<$TerrainMeasurementsTable, TerrainMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TerrainMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _plotIdMeta = const VerificationMeta('plotId');
  @override
  late final GeneratedColumn<String> plotId = GeneratedColumn<String>(
      'plot_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES plots (id) ON DELETE CASCADE'));
  static const VerificationMeta _slopeMeta = const VerificationMeta('slope');
  @override
  late final GeneratedColumn<double> slope = GeneratedColumn<double>(
      'slope', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _directionMeta =
      const VerificationMeta('direction');
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
      'direction', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _measurementsJsonMeta =
      const VerificationMeta('measurementsJson');
  @override
  late final GeneratedColumn<String> measurementsJson = GeneratedColumn<String>(
      'measurements_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, plotId, slope, direction, measurementsJson, timestamp];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'terrain_measurements';
  @override
  VerificationContext validateIntegrity(Insertable<TerrainMeasurement> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plot_id')) {
      context.handle(_plotIdMeta,
          plotId.isAcceptableOrUnknown(data['plot_id']!, _plotIdMeta));
    } else if (isInserting) {
      context.missing(_plotIdMeta);
    }
    if (data.containsKey('slope')) {
      context.handle(
          _slopeMeta, slope.isAcceptableOrUnknown(data['slope']!, _slopeMeta));
    } else if (isInserting) {
      context.missing(_slopeMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(_directionMeta,
          direction.isAcceptableOrUnknown(data['direction']!, _directionMeta));
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('measurements_json')) {
      context.handle(
          _measurementsJsonMeta,
          measurementsJson.isAcceptableOrUnknown(
              data['measurements_json']!, _measurementsJsonMeta));
    } else if (isInserting) {
      context.missing(_measurementsJsonMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TerrainMeasurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TerrainMeasurement(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      plotId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plot_id'])!,
      slope: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}slope'])!,
      direction: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}direction'])!,
      measurementsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}measurements_json'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
    );
  }

  @override
  $TerrainMeasurementsTable createAlias(String alias) {
    return $TerrainMeasurementsTable(attachedDatabase, alias);
  }
}

class TerrainMeasurement extends DataClass
    implements Insertable<TerrainMeasurement> {
  final String id;
  final String plotId;
  final double slope;
  final String direction;
  final String measurementsJson;
  final DateTime timestamp;
  const TerrainMeasurement(
      {required this.id,
      required this.plotId,
      required this.slope,
      required this.direction,
      required this.measurementsJson,
      required this.timestamp});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plot_id'] = Variable<String>(plotId);
    map['slope'] = Variable<double>(slope);
    map['direction'] = Variable<String>(direction);
    map['measurements_json'] = Variable<String>(measurementsJson);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  TerrainMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return TerrainMeasurementsCompanion(
      id: Value(id),
      plotId: Value(plotId),
      slope: Value(slope),
      direction: Value(direction),
      measurementsJson: Value(measurementsJson),
      timestamp: Value(timestamp),
    );
  }

  factory TerrainMeasurement.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TerrainMeasurement(
      id: serializer.fromJson<String>(json['id']),
      plotId: serializer.fromJson<String>(json['plotId']),
      slope: serializer.fromJson<double>(json['slope']),
      direction: serializer.fromJson<String>(json['direction']),
      measurementsJson: serializer.fromJson<String>(json['measurementsJson']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'plotId': serializer.toJson<String>(plotId),
      'slope': serializer.toJson<double>(slope),
      'direction': serializer.toJson<String>(direction),
      'measurementsJson': serializer.toJson<String>(measurementsJson),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  TerrainMeasurement copyWith(
          {String? id,
          String? plotId,
          double? slope,
          String? direction,
          String? measurementsJson,
          DateTime? timestamp}) =>
      TerrainMeasurement(
        id: id ?? this.id,
        plotId: plotId ?? this.plotId,
        slope: slope ?? this.slope,
        direction: direction ?? this.direction,
        measurementsJson: measurementsJson ?? this.measurementsJson,
        timestamp: timestamp ?? this.timestamp,
      );
  TerrainMeasurement copyWithCompanion(TerrainMeasurementsCompanion data) {
    return TerrainMeasurement(
      id: data.id.present ? data.id.value : this.id,
      plotId: data.plotId.present ? data.plotId.value : this.plotId,
      slope: data.slope.present ? data.slope.value : this.slope,
      direction: data.direction.present ? data.direction.value : this.direction,
      measurementsJson: data.measurementsJson.present
          ? data.measurementsJson.value
          : this.measurementsJson,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TerrainMeasurement(')
          ..write('id: $id, ')
          ..write('plotId: $plotId, ')
          ..write('slope: $slope, ')
          ..write('direction: $direction, ')
          ..write('measurementsJson: $measurementsJson, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, plotId, slope, direction, measurementsJson, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerrainMeasurement &&
          other.id == this.id &&
          other.plotId == this.plotId &&
          other.slope == this.slope &&
          other.direction == this.direction &&
          other.measurementsJson == this.measurementsJson &&
          other.timestamp == this.timestamp);
}

class TerrainMeasurementsCompanion extends UpdateCompanion<TerrainMeasurement> {
  final Value<String> id;
  final Value<String> plotId;
  final Value<double> slope;
  final Value<String> direction;
  final Value<String> measurementsJson;
  final Value<DateTime> timestamp;
  final Value<int> rowid;
  const TerrainMeasurementsCompanion({
    this.id = const Value.absent(),
    this.plotId = const Value.absent(),
    this.slope = const Value.absent(),
    this.direction = const Value.absent(),
    this.measurementsJson = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TerrainMeasurementsCompanion.insert({
    required String id,
    required String plotId,
    required double slope,
    required String direction,
    required String measurementsJson,
    required DateTime timestamp,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        plotId = Value(plotId),
        slope = Value(slope),
        direction = Value(direction),
        measurementsJson = Value(measurementsJson),
        timestamp = Value(timestamp);
  static Insertable<TerrainMeasurement> custom({
    Expression<String>? id,
    Expression<String>? plotId,
    Expression<double>? slope,
    Expression<String>? direction,
    Expression<String>? measurementsJson,
    Expression<DateTime>? timestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plotId != null) 'plot_id': plotId,
      if (slope != null) 'slope': slope,
      if (direction != null) 'direction': direction,
      if (measurementsJson != null) 'measurements_json': measurementsJson,
      if (timestamp != null) 'timestamp': timestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TerrainMeasurementsCompanion copyWith(
      {Value<String>? id,
      Value<String>? plotId,
      Value<double>? slope,
      Value<String>? direction,
      Value<String>? measurementsJson,
      Value<DateTime>? timestamp,
      Value<int>? rowid}) {
    return TerrainMeasurementsCompanion(
      id: id ?? this.id,
      plotId: plotId ?? this.plotId,
      slope: slope ?? this.slope,
      direction: direction ?? this.direction,
      measurementsJson: measurementsJson ?? this.measurementsJson,
      timestamp: timestamp ?? this.timestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (plotId.present) {
      map['plot_id'] = Variable<String>(plotId.value);
    }
    if (slope.present) {
      map['slope'] = Variable<double>(slope.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (measurementsJson.present) {
      map['measurements_json'] = Variable<String>(measurementsJson.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TerrainMeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('plotId: $plotId, ')
          ..write('slope: $slope, ')
          ..write('direction: $direction, ')
          ..write('measurementsJson: $measurementsJson, ')
          ..write('timestamp: $timestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CropsTable crops = $CropsTable(this);
  late final $PlotsTable plots = $PlotsTable(this);
  late final $PlantsTable plants = $PlantsTable(this);
  late final $ObservationsTable observations = $ObservationsTable(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final $PredictionsTable predictions = $PredictionsTable(this);
  late final $PlotPointsTable plotPoints = $PlotPointsTable(this);
  late final $TerrainMeasurementsTable terrainMeasurements =
      $TerrainMeasurementsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        crops,
        plots,
        plants,
        observations,
        photos,
        predictions,
        plotPoints,
        terrainMeasurements
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('crops',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('plots', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('plants',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('observations', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('observations',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('photos', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('observations',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('predictions', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('photos',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('predictions', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('plots',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('plot_points', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('plots',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('terrain_measurements', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$CropsTableCreateCompanionBuilder = CropsCompanion Function({
  required String id,
  required String name,
  required String scientificName,
  required String description,
  required String season,
  required int plantingDaysToMaturity,
  required String category,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$CropsTableUpdateCompanionBuilder = CropsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> scientificName,
  Value<String> description,
  Value<String> season,
  Value<int> plantingDaysToMaturity,
  Value<String> category,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$CropsTableReferences
    extends BaseReferences<_$AppDatabase, $CropsTable, Crop> {
  $$CropsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PlotsTable, List<PlotRow>> _plotsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.plots,
          aliasName: 'crops__id__plots__crop_id');

  $$PlotsTableProcessedTableManager get plotsRefs {
    final manager = $$PlotsTableTableManager($_db, $_db.plots)
        .filter((f) => f.cropId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_plotsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PlantsTable, List<Plant>> _plantsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.plants,
          aliasName: 'crops__id__plants__crop_id');

  $$PlantsTableProcessedTableManager get plantsRefs {
    final manager = $$PlantsTableTableManager($_db, $_db.plants)
        .filter((f) => f.cropId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_plantsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CropsTableFilterComposer extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scientificName => $composableBuilder(
      column: $table.scientificName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get season => $composableBuilder(
      column: $table.season, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get plantingDaysToMaturity => $composableBuilder(
      column: $table.plantingDaysToMaturity,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> plotsRefs(
      Expression<bool> Function($$PlotsTableFilterComposer f) f) {
    final $$PlotsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.cropId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableFilterComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> plantsRefs(
      Expression<bool> Function($$PlantsTableFilterComposer f) f) {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plants,
        getReferencedColumn: (t) => t.cropId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlantsTableFilterComposer(
              $db: $db,
              $table: $db.plants,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CropsTableOrderingComposer
    extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scientificName => $composableBuilder(
      column: $table.scientificName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get season => $composableBuilder(
      column: $table.season, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get plantingDaysToMaturity => $composableBuilder(
      column: $table.plantingDaysToMaturity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$CropsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get scientificName => $composableBuilder(
      column: $table.scientificName, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get season =>
      $composableBuilder(column: $table.season, builder: (column) => column);

  GeneratedColumn<int> get plantingDaysToMaturity => $composableBuilder(
      column: $table.plantingDaysToMaturity, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> plotsRefs<T extends Object>(
      Expression<T> Function($$PlotsTableAnnotationComposer a) f) {
    final $$PlotsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.cropId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableAnnotationComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> plantsRefs<T extends Object>(
      Expression<T> Function($$PlantsTableAnnotationComposer a) f) {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plants,
        getReferencedColumn: (t) => t.cropId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlantsTableAnnotationComposer(
              $db: $db,
              $table: $db.plants,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CropsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CropsTable,
    Crop,
    $$CropsTableFilterComposer,
    $$CropsTableOrderingComposer,
    $$CropsTableAnnotationComposer,
    $$CropsTableCreateCompanionBuilder,
    $$CropsTableUpdateCompanionBuilder,
    (Crop, $$CropsTableReferences),
    Crop,
    PrefetchHooks Function({bool plotsRefs, bool plantsRefs})> {
  $$CropsTableTableManager(_$AppDatabase db, $CropsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> scientificName = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> season = const Value.absent(),
            Value<int> plantingDaysToMaturity = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CropsCompanion(
            id: id,
            name: name,
            scientificName: scientificName,
            description: description,
            season: season,
            plantingDaysToMaturity: plantingDaysToMaturity,
            category: category,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String scientificName,
            required String description,
            required String season,
            required int plantingDaysToMaturity,
            required String category,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CropsCompanion.insert(
            id: id,
            name: name,
            scientificName: scientificName,
            description: description,
            season: season,
            plantingDaysToMaturity: plantingDaysToMaturity,
            category: category,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CropsTable, Crop>(table),
                    $$CropsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({plotsRefs = false, plantsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (plotsRefs) db.plots,
                if (plantsRefs) db.plants
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (plotsRefs)
                    await $_getPrefetchedDataByColumns<Crop, $CropsTable,
                            PlotRow, $PlotsTable>(
                        currentTable: table,
                        referencedTable:
                            $$CropsTableReferences._plotsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CropsTableReferences(db, table, p0).plotsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'crop_id',
                        typedResults: items),
                  if (plantsRefs)
                    await $_getPrefetchedDataByColumns<Crop, $CropsTable, Plant,
                            $PlantsTable>(
                        currentTable: table,
                        referencedTable:
                            $$CropsTableReferences._plantsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CropsTableReferences(db, table, p0).plantsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'crop_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CropsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CropsTable,
    Crop,
    $$CropsTableFilterComposer,
    $$CropsTableOrderingComposer,
    $$CropsTableAnnotationComposer,
    $$CropsTableCreateCompanionBuilder,
    $$CropsTableUpdateCompanionBuilder,
    (Crop, $$CropsTableReferences),
    Crop,
    PrefetchHooks Function({bool plotsRefs, bool plantsRefs})>;
typedef $$PlotsTableCreateCompanionBuilder = PlotsCompanion Function({
  required String id,
  required String name,
  required double latitude,
  required double longitude,
  required double areaInHectares,
  Value<String?> cropId,
  required DateTime createdAt,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});
typedef $$PlotsTableUpdateCompanionBuilder = PlotsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<double> latitude,
  Value<double> longitude,
  Value<double> areaInHectares,
  Value<String?> cropId,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});

final class $$PlotsTableReferences
    extends BaseReferences<_$AppDatabase, $PlotsTable, PlotRow> {
  $$PlotsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CropsTable _cropIdTable(_$AppDatabase db) =>
      db.crops.createAlias('plots__crop_id__crops__id');

  $$CropsTableProcessedTableManager? get cropId {
    final $_column = $_itemColumn<String>('crop_id');
    if ($_column == null) return null;
    final manager = $$CropsTableTableManager($_db, $_db.crops)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PlantsTable, List<Plant>> _plantsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.plants,
          aliasName: 'plots__id__plants__plot_id');

  $$PlantsTableProcessedTableManager get plantsRefs {
    final manager = $$PlantsTableTableManager($_db, $_db.plants)
        .filter((f) => f.plotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_plantsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PlotPointsTable, List<PlotPoint>>
      _plotPointsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.plotPoints,
              aliasName: 'plots__id__plot_points__plot_id');

  $$PlotPointsTableProcessedTableManager get plotPointsRefs {
    final manager = $$PlotPointsTableTableManager($_db, $_db.plotPoints)
        .filter((f) => f.plotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_plotPointsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TerrainMeasurementsTable,
      List<TerrainMeasurement>> _terrainMeasurementsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.terrainMeasurements,
          aliasName: 'plots__id__terrain_measurements__plot_id');

  $$TerrainMeasurementsTableProcessedTableManager get terrainMeasurementsRefs {
    final manager =
        $$TerrainMeasurementsTableTableManager($_db, $_db.terrainMeasurements)
            .filter((f) => f.plotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_terrainMeasurementsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PlotsTableFilterComposer extends Composer<_$AppDatabase, $PlotsTable> {
  $$PlotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get areaInHectares => $composableBuilder(
      column: $table.areaInHectares,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$CropsTableFilterComposer get cropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cropId,
        referencedTable: $db.crops,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CropsTableFilterComposer(
              $db: $db,
              $table: $db.crops,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> plantsRefs(
      Expression<bool> Function($$PlantsTableFilterComposer f) f) {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plants,
        getReferencedColumn: (t) => t.plotId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlantsTableFilterComposer(
              $db: $db,
              $table: $db.plants,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> plotPointsRefs(
      Expression<bool> Function($$PlotPointsTableFilterComposer f) f) {
    final $$PlotPointsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plotPoints,
        getReferencedColumn: (t) => t.plotId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotPointsTableFilterComposer(
              $db: $db,
              $table: $db.plotPoints,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> terrainMeasurementsRefs(
      Expression<bool> Function($$TerrainMeasurementsTableFilterComposer f) f) {
    final $$TerrainMeasurementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.terrainMeasurements,
        getReferencedColumn: (t) => t.plotId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TerrainMeasurementsTableFilterComposer(
              $db: $db,
              $table: $db.terrainMeasurements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PlotsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlotsTable> {
  $$PlotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get areaInHectares => $composableBuilder(
      column: $table.areaInHectares,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$CropsTableOrderingComposer get cropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cropId,
        referencedTable: $db.crops,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CropsTableOrderingComposer(
              $db: $db,
              $table: $db.crops,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlotsTable> {
  $$PlotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get areaInHectares => $composableBuilder(
      column: $table.areaInHectares, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CropsTableAnnotationComposer get cropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cropId,
        referencedTable: $db.crops,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CropsTableAnnotationComposer(
              $db: $db,
              $table: $db.crops,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> plantsRefs<T extends Object>(
      Expression<T> Function($$PlantsTableAnnotationComposer a) f) {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plants,
        getReferencedColumn: (t) => t.plotId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlantsTableAnnotationComposer(
              $db: $db,
              $table: $db.plants,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> plotPointsRefs<T extends Object>(
      Expression<T> Function($$PlotPointsTableAnnotationComposer a) f) {
    final $$PlotPointsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.plotPoints,
        getReferencedColumn: (t) => t.plotId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotPointsTableAnnotationComposer(
              $db: $db,
              $table: $db.plotPoints,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> terrainMeasurementsRefs<T extends Object>(
      Expression<T> Function($$TerrainMeasurementsTableAnnotationComposer a)
          f) {
    final $$TerrainMeasurementsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.terrainMeasurements,
            getReferencedColumn: (t) => t.plotId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$TerrainMeasurementsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.terrainMeasurements,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$PlotsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlotsTable,
    PlotRow,
    $$PlotsTableFilterComposer,
    $$PlotsTableOrderingComposer,
    $$PlotsTableAnnotationComposer,
    $$PlotsTableCreateCompanionBuilder,
    $$PlotsTableUpdateCompanionBuilder,
    (PlotRow, $$PlotsTableReferences),
    PlotRow,
    PrefetchHooks Function(
        {bool cropId,
        bool plantsRefs,
        bool plotPointsRefs,
        bool terrainMeasurementsRefs})> {
  $$PlotsTableTableManager(_$AppDatabase db, $PlotsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<double> areaInHectares = const Value.absent(),
            Value<String?> cropId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlotsCompanion(
            id: id,
            name: name,
            latitude: latitude,
            longitude: longitude,
            areaInHectares: areaInHectares,
            cropId: cropId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required double latitude,
            required double longitude,
            required double areaInHectares,
            Value<String?> cropId = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlotsCompanion.insert(
            id: id,
            name: name,
            latitude: latitude,
            longitude: longitude,
            areaInHectares: areaInHectares,
            cropId: cropId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PlotsTable, PlotRow>(table),
                    $$PlotsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {cropId = false,
              plantsRefs = false,
              plotPointsRefs = false,
              terrainMeasurementsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (plantsRefs) db.plants,
                if (plotPointsRefs) db.plotPoints,
                if (terrainMeasurementsRefs) db.terrainMeasurements
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (cropId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cropId,
                    referencedTable: $$PlotsTableReferences._cropIdTable(db),
                    referencedColumn:
                        $$PlotsTableReferences._cropIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (plantsRefs)
                    await $_getPrefetchedDataByColumns<PlotRow, $PlotsTable,
                            Plant, $PlantsTable>(
                        currentTable: table,
                        referencedTable:
                            $$PlotsTableReferences._plantsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PlotsTableReferences(db, table, p0).plantsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'plot_id',
                        typedResults: items),
                  if (plotPointsRefs)
                    await $_getPrefetchedDataByColumns<PlotRow, $PlotsTable,
                            PlotPoint, $PlotPointsTable>(
                        currentTable: table,
                        referencedTable:
                            $$PlotsTableReferences._plotPointsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PlotsTableReferences(db, table, p0)
                                .plotPointsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'plot_id',
                        typedResults: items),
                  if (terrainMeasurementsRefs)
                    await $_getPrefetchedDataByColumns<PlotRow, $PlotsTable,
                            TerrainMeasurement, $TerrainMeasurementsTable>(
                        currentTable: table,
                        referencedTable: $$PlotsTableReferences
                            ._terrainMeasurementsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PlotsTableReferences(db, table, p0)
                                .terrainMeasurementsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'plot_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PlotsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlotsTable,
    PlotRow,
    $$PlotsTableFilterComposer,
    $$PlotsTableOrderingComposer,
    $$PlotsTableAnnotationComposer,
    $$PlotsTableCreateCompanionBuilder,
    $$PlotsTableUpdateCompanionBuilder,
    (PlotRow, $$PlotsTableReferences),
    PlotRow,
    PrefetchHooks Function(
        {bool cropId,
        bool plantsRefs,
        bool plotPointsRefs,
        bool terrainMeasurementsRefs})>;
typedef $$PlantsTableCreateCompanionBuilder = PlantsCompanion Function({
  required String id,
  required String cropId,
  required String plotId,
  required DateTime plantedDate,
  required String healthStatus,
  Value<String?> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$PlantsTableUpdateCompanionBuilder = PlantsCompanion Function({
  Value<String> id,
  Value<String> cropId,
  Value<String> plotId,
  Value<DateTime> plantedDate,
  Value<String> healthStatus,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$PlantsTableReferences
    extends BaseReferences<_$AppDatabase, $PlantsTable, Plant> {
  $$PlantsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CropsTable _cropIdTable(_$AppDatabase db) =>
      db.crops.createAlias('plants__crop_id__crops__id');

  $$CropsTableProcessedTableManager get cropId {
    final $_column = $_itemColumn<String>('crop_id')!;

    final manager = $$CropsTableTableManager($_db, $_db.crops)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PlotsTable _plotIdTable(_$AppDatabase db) =>
      db.plots.createAlias('plants__plot_id__plots__id');

  $$PlotsTableProcessedTableManager get plotId {
    final $_column = $_itemColumn<String>('plot_id')!;

    final manager = $$PlotsTableTableManager($_db, $_db.plots)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ObservationsTable, List<Observation>>
      _observationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.observations,
              aliasName: 'plants__id__observations__plant_id');

  $$ObservationsTableProcessedTableManager get observationsRefs {
    final manager = $$ObservationsTableTableManager($_db, $_db.observations)
        .filter((f) => f.plantId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_observationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PlantsTableFilterComposer
    extends Composer<_$AppDatabase, $PlantsTable> {
  $$PlantsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get plantedDate => $composableBuilder(
      column: $table.plantedDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get healthStatus => $composableBuilder(
      column: $table.healthStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$CropsTableFilterComposer get cropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cropId,
        referencedTable: $db.crops,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CropsTableFilterComposer(
              $db: $db,
              $table: $db.crops,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PlotsTableFilterComposer get plotId {
    final $$PlotsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableFilterComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> observationsRefs(
      Expression<bool> Function($$ObservationsTableFilterComposer f) f) {
    final $$ObservationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.plantId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableFilterComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PlantsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlantsTable> {
  $$PlantsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get plantedDate => $composableBuilder(
      column: $table.plantedDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get healthStatus => $composableBuilder(
      column: $table.healthStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$CropsTableOrderingComposer get cropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cropId,
        referencedTable: $db.crops,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CropsTableOrderingComposer(
              $db: $db,
              $table: $db.crops,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PlotsTableOrderingComposer get plotId {
    final $$PlotsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableOrderingComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlantsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlantsTable> {
  $$PlantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get plantedDate => $composableBuilder(
      column: $table.plantedDate, builder: (column) => column);

  GeneratedColumn<String> get healthStatus => $composableBuilder(
      column: $table.healthStatus, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CropsTableAnnotationComposer get cropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cropId,
        referencedTable: $db.crops,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CropsTableAnnotationComposer(
              $db: $db,
              $table: $db.crops,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PlotsTableAnnotationComposer get plotId {
    final $$PlotsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableAnnotationComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> observationsRefs<T extends Object>(
      Expression<T> Function($$ObservationsTableAnnotationComposer a) f) {
    final $$ObservationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.plantId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableAnnotationComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PlantsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlantsTable,
    Plant,
    $$PlantsTableFilterComposer,
    $$PlantsTableOrderingComposer,
    $$PlantsTableAnnotationComposer,
    $$PlantsTableCreateCompanionBuilder,
    $$PlantsTableUpdateCompanionBuilder,
    (Plant, $$PlantsTableReferences),
    Plant,
    PrefetchHooks Function({bool cropId, bool plotId, bool observationsRefs})> {
  $$PlantsTableTableManager(_$AppDatabase db, $PlantsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> cropId = const Value.absent(),
            Value<String> plotId = const Value.absent(),
            Value<DateTime> plantedDate = const Value.absent(),
            Value<String> healthStatus = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlantsCompanion(
            id: id,
            cropId: cropId,
            plotId: plotId,
            plantedDate: plantedDate,
            healthStatus: healthStatus,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String cropId,
            required String plotId,
            required DateTime plantedDate,
            required String healthStatus,
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PlantsCompanion.insert(
            id: id,
            cropId: cropId,
            plotId: plotId,
            plantedDate: plantedDate,
            healthStatus: healthStatus,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PlantsTable, Plant>(table),
                    $$PlantsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {cropId = false, plotId = false, observationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (observationsRefs) db.observations],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (cropId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cropId,
                    referencedTable: $$PlantsTableReferences._cropIdTable(db),
                    referencedColumn:
                        $$PlantsTableReferences._cropIdTable(db).id,
                  ) as T;
                }
                if (plotId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.plotId,
                    referencedTable: $$PlantsTableReferences._plotIdTable(db),
                    referencedColumn:
                        $$PlantsTableReferences._plotIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (observationsRefs)
                    await $_getPrefetchedDataByColumns<Plant, $PlantsTable,
                            Observation, $ObservationsTable>(
                        currentTable: table,
                        referencedTable:
                            $$PlantsTableReferences._observationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PlantsTableReferences(db, table, p0)
                                .observationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'plant_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PlantsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlantsTable,
    Plant,
    $$PlantsTableFilterComposer,
    $$PlantsTableOrderingComposer,
    $$PlantsTableAnnotationComposer,
    $$PlantsTableCreateCompanionBuilder,
    $$PlantsTableUpdateCompanionBuilder,
    (Plant, $$PlantsTableReferences),
    Plant,
    PrefetchHooks Function({bool cropId, bool plotId, bool observationsRefs})>;
typedef $$ObservationsTableCreateCompanionBuilder = ObservationsCompanion
    Function({
  required String id,
  required String plantId,
  required DateTime observedAt,
  Value<String?> symptoms,
  Value<List<String>> diseases,
  Value<String?> treatment,
  Value<String?> notes,
  Value<String?> growthStage,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ObservationsTableUpdateCompanionBuilder = ObservationsCompanion
    Function({
  Value<String> id,
  Value<String> plantId,
  Value<DateTime> observedAt,
  Value<String?> symptoms,
  Value<List<String>> diseases,
  Value<String?> treatment,
  Value<String?> notes,
  Value<String?> growthStage,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$ObservationsTableReferences
    extends BaseReferences<_$AppDatabase, $ObservationsTable, Observation> {
  $$ObservationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlantsTable _plantIdTable(_$AppDatabase db) =>
      db.plants.createAlias('observations__plant_id__plants__id');

  $$PlantsTableProcessedTableManager get plantId {
    final $_column = $_itemColumn<String>('plant_id')!;

    final manager = $$PlantsTableTableManager($_db, $_db.plants)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plantIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PhotosTable, List<Photo>> _photosRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.photos,
          aliasName: 'observations__id__photos__observation_id');

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager($_db, $_db.photos).filter(
        (f) => f.observationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PredictionsTable, List<Prediction>>
      _predictionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.predictions,
              aliasName: 'observations__id__predictions__observation_id');

  $$PredictionsTableProcessedTableManager get predictionsRefs {
    final manager = $$PredictionsTableTableManager($_db, $_db.predictions)
        .filter(
            (f) => f.observationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_predictionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get observedAt => $composableBuilder(
      column: $table.observedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get symptoms => $composableBuilder(
      column: $table.symptoms, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
      get diseases => $composableBuilder(
          column: $table.diseases,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get treatment => $composableBuilder(
      column: $table.treatment, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get growthStage => $composableBuilder(
      column: $table.growthStage, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$PlantsTableFilterComposer get plantId {
    final $$PlantsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plantId,
        referencedTable: $db.plants,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlantsTableFilterComposer(
              $db: $db,
              $table: $db.plants,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> photosRefs(
      Expression<bool> Function($$PhotosTableFilterComposer f) f) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.photos,
        getReferencedColumn: (t) => t.observationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PhotosTableFilterComposer(
              $db: $db,
              $table: $db.photos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> predictionsRefs(
      Expression<bool> Function($$PredictionsTableFilterComposer f) f) {
    final $$PredictionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.predictions,
        getReferencedColumn: (t) => t.observationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PredictionsTableFilterComposer(
              $db: $db,
              $table: $db.predictions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get observedAt => $composableBuilder(
      column: $table.observedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get symptoms => $composableBuilder(
      column: $table.symptoms, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get diseases => $composableBuilder(
      column: $table.diseases, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get treatment => $composableBuilder(
      column: $table.treatment, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get growthStage => $composableBuilder(
      column: $table.growthStage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$PlantsTableOrderingComposer get plantId {
    final $$PlantsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plantId,
        referencedTable: $db.plants,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlantsTableOrderingComposer(
              $db: $db,
              $table: $db.plants,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get observedAt => $composableBuilder(
      column: $table.observedAt, builder: (column) => column);

  GeneratedColumn<String> get symptoms =>
      $composableBuilder(column: $table.symptoms, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get diseases =>
      $composableBuilder(column: $table.diseases, builder: (column) => column);

  GeneratedColumn<String> get treatment =>
      $composableBuilder(column: $table.treatment, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get growthStage => $composableBuilder(
      column: $table.growthStage, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PlantsTableAnnotationComposer get plantId {
    final $$PlantsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plantId,
        referencedTable: $db.plants,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlantsTableAnnotationComposer(
              $db: $db,
              $table: $db.plants,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> photosRefs<T extends Object>(
      Expression<T> Function($$PhotosTableAnnotationComposer a) f) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.photos,
        getReferencedColumn: (t) => t.observationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PhotosTableAnnotationComposer(
              $db: $db,
              $table: $db.photos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> predictionsRefs<T extends Object>(
      Expression<T> Function($$PredictionsTableAnnotationComposer a) f) {
    final $$PredictionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.predictions,
        getReferencedColumn: (t) => t.observationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PredictionsTableAnnotationComposer(
              $db: $db,
              $table: $db.predictions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ObservationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ObservationsTable,
    Observation,
    $$ObservationsTableFilterComposer,
    $$ObservationsTableOrderingComposer,
    $$ObservationsTableAnnotationComposer,
    $$ObservationsTableCreateCompanionBuilder,
    $$ObservationsTableUpdateCompanionBuilder,
    (Observation, $$ObservationsTableReferences),
    Observation,
    PrefetchHooks Function(
        {bool plantId, bool photosRefs, bool predictionsRefs})> {
  $$ObservationsTableTableManager(_$AppDatabase db, $ObservationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> plantId = const Value.absent(),
            Value<DateTime> observedAt = const Value.absent(),
            Value<String?> symptoms = const Value.absent(),
            Value<List<String>> diseases = const Value.absent(),
            Value<String?> treatment = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> growthStage = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ObservationsCompanion(
            id: id,
            plantId: plantId,
            observedAt: observedAt,
            symptoms: symptoms,
            diseases: diseases,
            treatment: treatment,
            notes: notes,
            growthStage: growthStage,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String plantId,
            required DateTime observedAt,
            Value<String?> symptoms = const Value.absent(),
            Value<List<String>> diseases = const Value.absent(),
            Value<String?> treatment = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> growthStage = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ObservationsCompanion.insert(
            id: id,
            plantId: plantId,
            observedAt: observedAt,
            symptoms: symptoms,
            diseases: diseases,
            treatment: treatment,
            notes: notes,
            growthStage: growthStage,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ObservationsTable, Observation>(table),
                    $$ObservationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {plantId = false, photosRefs = false, predictionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (photosRefs) db.photos,
                if (predictionsRefs) db.predictions
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (plantId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.plantId,
                    referencedTable:
                        $$ObservationsTableReferences._plantIdTable(db),
                    referencedColumn:
                        $$ObservationsTableReferences._plantIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (photosRefs)
                    await $_getPrefetchedDataByColumns<Observation,
                            $ObservationsTable, Photo, $PhotosTable>(
                        currentTable: table,
                        referencedTable:
                            $$ObservationsTableReferences._photosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ObservationsTableReferences(db, table, p0)
                                .photosRefs,
                        currentColumn: 'id',
                        referencedColumn: 'observation_id',
                        typedResults: items),
                  if (predictionsRefs)
                    await $_getPrefetchedDataByColumns<Observation,
                            $ObservationsTable, Prediction, $PredictionsTable>(
                        currentTable: table,
                        referencedTable: $$ObservationsTableReferences
                            ._predictionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ObservationsTableReferences(db, table, p0)
                                .predictionsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'observation_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ObservationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ObservationsTable,
    Observation,
    $$ObservationsTableFilterComposer,
    $$ObservationsTableOrderingComposer,
    $$ObservationsTableAnnotationComposer,
    $$ObservationsTableCreateCompanionBuilder,
    $$ObservationsTableUpdateCompanionBuilder,
    (Observation, $$ObservationsTableReferences),
    Observation,
    PrefetchHooks Function(
        {bool plantId, bool photosRefs, bool predictionsRefs})>;
typedef $$PhotosTableCreateCompanionBuilder = PhotosCompanion Function({
  required String id,
  required String observationId,
  required String localPath,
  required String source,
  required DateTime capturedAt,
  Value<String?> mimeType,
  Value<int?> width,
  Value<int?> height,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$PhotosTableUpdateCompanionBuilder = PhotosCompanion Function({
  Value<String> id,
  Value<String> observationId,
  Value<String> localPath,
  Value<String> source,
  Value<DateTime> capturedAt,
  Value<String?> mimeType,
  Value<int?> width,
  Value<int?> height,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$PhotosTableReferences
    extends BaseReferences<_$AppDatabase, $PhotosTable, Photo> {
  $$PhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ObservationsTable _observationIdTable(_$AppDatabase db) =>
      db.observations.createAlias('photos__observation_id__observations__id');

  $$ObservationsTableProcessedTableManager get observationId {
    final $_column = $_itemColumn<String>('observation_id')!;

    final manager = $$ObservationsTableTableManager($_db, $_db.observations)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_observationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PredictionsTable, List<Prediction>>
      _predictionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.predictions,
              aliasName: 'photos__id__predictions__photo_id');

  $$PredictionsTableProcessedTableManager get predictionsRefs {
    final manager = $$PredictionsTableTableManager($_db, $_db.predictions)
        .filter((f) => f.photoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_predictionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
      column: $table.capturedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get width => $composableBuilder(
      column: $table.width, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ObservationsTableFilterComposer get observationId {
    final $$ObservationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.observationId,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableFilterComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> predictionsRefs(
      Expression<bool> Function($$PredictionsTableFilterComposer f) f) {
    final $$PredictionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.predictions,
        getReferencedColumn: (t) => t.photoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PredictionsTableFilterComposer(
              $db: $db,
              $table: $db.predictions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
      column: $table.capturedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get width => $composableBuilder(
      column: $table.width, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ObservationsTableOrderingComposer get observationId {
    final $$ObservationsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.observationId,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableOrderingComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
      column: $table.capturedAt, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ObservationsTableAnnotationComposer get observationId {
    final $$ObservationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.observationId,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableAnnotationComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> predictionsRefs<T extends Object>(
      Expression<T> Function($$PredictionsTableAnnotationComposer a) f) {
    final $$PredictionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.predictions,
        getReferencedColumn: (t) => t.photoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PredictionsTableAnnotationComposer(
              $db: $db,
              $table: $db.predictions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PhotosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PhotosTable,
    Photo,
    $$PhotosTableFilterComposer,
    $$PhotosTableOrderingComposer,
    $$PhotosTableAnnotationComposer,
    $$PhotosTableCreateCompanionBuilder,
    $$PhotosTableUpdateCompanionBuilder,
    (Photo, $$PhotosTableReferences),
    Photo,
    PrefetchHooks Function({bool observationId, bool predictionsRefs})> {
  $$PhotosTableTableManager(_$AppDatabase db, $PhotosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> observationId = const Value.absent(),
            Value<String> localPath = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<DateTime> capturedAt = const Value.absent(),
            Value<String?> mimeType = const Value.absent(),
            Value<int?> width = const Value.absent(),
            Value<int?> height = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PhotosCompanion(
            id: id,
            observationId: observationId,
            localPath: localPath,
            source: source,
            capturedAt: capturedAt,
            mimeType: mimeType,
            width: width,
            height: height,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String observationId,
            required String localPath,
            required String source,
            required DateTime capturedAt,
            Value<String?> mimeType = const Value.absent(),
            Value<int?> width = const Value.absent(),
            Value<int?> height = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PhotosCompanion.insert(
            id: id,
            observationId: observationId,
            localPath: localPath,
            source: source,
            capturedAt: capturedAt,
            mimeType: mimeType,
            width: width,
            height: height,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PhotosTable, Photo>(table),
                    $$PhotosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {observationId = false, predictionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (predictionsRefs) db.predictions],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (observationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.observationId,
                    referencedTable:
                        $$PhotosTableReferences._observationIdTable(db),
                    referencedColumn:
                        $$PhotosTableReferences._observationIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (predictionsRefs)
                    await $_getPrefetchedDataByColumns<Photo, $PhotosTable,
                            Prediction, $PredictionsTable>(
                        currentTable: table,
                        referencedTable:
                            $$PhotosTableReferences._predictionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PhotosTableReferences(db, table, p0)
                                .predictionsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'photo_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PhotosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PhotosTable,
    Photo,
    $$PhotosTableFilterComposer,
    $$PhotosTableOrderingComposer,
    $$PhotosTableAnnotationComposer,
    $$PhotosTableCreateCompanionBuilder,
    $$PhotosTableUpdateCompanionBuilder,
    (Photo, $$PhotosTableReferences),
    Photo,
    PrefetchHooks Function({bool observationId, bool predictionsRefs})>;
typedef $$PredictionsTableCreateCompanionBuilder = PredictionsCompanion
    Function({
  required String id,
  required String observationId,
  Value<String?> photoId,
  required String resultLabel,
  required double confidence,
  required String modelName,
  required String modelVersion,
  required DateTime analyzedAt,
  required bool isIndicative,
  Value<int> rowid,
});
typedef $$PredictionsTableUpdateCompanionBuilder = PredictionsCompanion
    Function({
  Value<String> id,
  Value<String> observationId,
  Value<String?> photoId,
  Value<String> resultLabel,
  Value<double> confidence,
  Value<String> modelName,
  Value<String> modelVersion,
  Value<DateTime> analyzedAt,
  Value<bool> isIndicative,
  Value<int> rowid,
});

final class $$PredictionsTableReferences
    extends BaseReferences<_$AppDatabase, $PredictionsTable, Prediction> {
  $$PredictionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ObservationsTable _observationIdTable(_$AppDatabase db) =>
      db.observations
          .createAlias('predictions__observation_id__observations__id');

  $$ObservationsTableProcessedTableManager get observationId {
    final $_column = $_itemColumn<String>('observation_id')!;

    final manager = $$ObservationsTableTableManager($_db, $_db.observations)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_observationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PhotosTable _photoIdTable(_$AppDatabase db) =>
      db.photos.createAlias('predictions__photo_id__photos__id');

  $$PhotosTableProcessedTableManager? get photoId {
    final $_column = $_itemColumn<String>('photo_id');
    if ($_column == null) return null;
    final manager = $$PhotosTableTableManager($_db, $_db.photos)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_photoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PredictionsTableFilterComposer
    extends Composer<_$AppDatabase, $PredictionsTable> {
  $$PredictionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get resultLabel => $composableBuilder(
      column: $table.resultLabel, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modelName => $composableBuilder(
      column: $table.modelName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modelVersion => $composableBuilder(
      column: $table.modelVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get analyzedAt => $composableBuilder(
      column: $table.analyzedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isIndicative => $composableBuilder(
      column: $table.isIndicative, builder: (column) => ColumnFilters(column));

  $$ObservationsTableFilterComposer get observationId {
    final $$ObservationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.observationId,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableFilterComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PhotosTableFilterComposer get photoId {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.photoId,
        referencedTable: $db.photos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PhotosTableFilterComposer(
              $db: $db,
              $table: $db.photos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PredictionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PredictionsTable> {
  $$PredictionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get resultLabel => $composableBuilder(
      column: $table.resultLabel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modelName => $composableBuilder(
      column: $table.modelName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modelVersion => $composableBuilder(
      column: $table.modelVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get analyzedAt => $composableBuilder(
      column: $table.analyzedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isIndicative => $composableBuilder(
      column: $table.isIndicative,
      builder: (column) => ColumnOrderings(column));

  $$ObservationsTableOrderingComposer get observationId {
    final $$ObservationsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.observationId,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableOrderingComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PhotosTableOrderingComposer get photoId {
    final $$PhotosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.photoId,
        referencedTable: $db.photos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PhotosTableOrderingComposer(
              $db: $db,
              $table: $db.photos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PredictionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PredictionsTable> {
  $$PredictionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get resultLabel => $composableBuilder(
      column: $table.resultLabel, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => column);

  GeneratedColumn<String> get modelName =>
      $composableBuilder(column: $table.modelName, builder: (column) => column);

  GeneratedColumn<String> get modelVersion => $composableBuilder(
      column: $table.modelVersion, builder: (column) => column);

  GeneratedColumn<DateTime> get analyzedAt => $composableBuilder(
      column: $table.analyzedAt, builder: (column) => column);

  GeneratedColumn<bool> get isIndicative => $composableBuilder(
      column: $table.isIndicative, builder: (column) => column);

  $$ObservationsTableAnnotationComposer get observationId {
    final $$ObservationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.observationId,
        referencedTable: $db.observations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ObservationsTableAnnotationComposer(
              $db: $db,
              $table: $db.observations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PhotosTableAnnotationComposer get photoId {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.photoId,
        referencedTable: $db.photos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PhotosTableAnnotationComposer(
              $db: $db,
              $table: $db.photos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PredictionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PredictionsTable,
    Prediction,
    $$PredictionsTableFilterComposer,
    $$PredictionsTableOrderingComposer,
    $$PredictionsTableAnnotationComposer,
    $$PredictionsTableCreateCompanionBuilder,
    $$PredictionsTableUpdateCompanionBuilder,
    (Prediction, $$PredictionsTableReferences),
    Prediction,
    PrefetchHooks Function({bool observationId, bool photoId})> {
  $$PredictionsTableTableManager(_$AppDatabase db, $PredictionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PredictionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PredictionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PredictionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> observationId = const Value.absent(),
            Value<String?> photoId = const Value.absent(),
            Value<String> resultLabel = const Value.absent(),
            Value<double> confidence = const Value.absent(),
            Value<String> modelName = const Value.absent(),
            Value<String> modelVersion = const Value.absent(),
            Value<DateTime> analyzedAt = const Value.absent(),
            Value<bool> isIndicative = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PredictionsCompanion(
            id: id,
            observationId: observationId,
            photoId: photoId,
            resultLabel: resultLabel,
            confidence: confidence,
            modelName: modelName,
            modelVersion: modelVersion,
            analyzedAt: analyzedAt,
            isIndicative: isIndicative,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String observationId,
            Value<String?> photoId = const Value.absent(),
            required String resultLabel,
            required double confidence,
            required String modelName,
            required String modelVersion,
            required DateTime analyzedAt,
            required bool isIndicative,
            Value<int> rowid = const Value.absent(),
          }) =>
              PredictionsCompanion.insert(
            id: id,
            observationId: observationId,
            photoId: photoId,
            resultLabel: resultLabel,
            confidence: confidence,
            modelName: modelName,
            modelVersion: modelVersion,
            analyzedAt: analyzedAt,
            isIndicative: isIndicative,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PredictionsTable, Prediction>(table),
                    $$PredictionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({observationId = false, photoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (observationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.observationId,
                    referencedTable:
                        $$PredictionsTableReferences._observationIdTable(db),
                    referencedColumn:
                        $$PredictionsTableReferences._observationIdTable(db).id,
                  ) as T;
                }
                if (photoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.photoId,
                    referencedTable:
                        $$PredictionsTableReferences._photoIdTable(db),
                    referencedColumn:
                        $$PredictionsTableReferences._photoIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PredictionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PredictionsTable,
    Prediction,
    $$PredictionsTableFilterComposer,
    $$PredictionsTableOrderingComposer,
    $$PredictionsTableAnnotationComposer,
    $$PredictionsTableCreateCompanionBuilder,
    $$PredictionsTableUpdateCompanionBuilder,
    (Prediction, $$PredictionsTableReferences),
    Prediction,
    PrefetchHooks Function({bool observationId, bool photoId})>;
typedef $$PlotPointsTableCreateCompanionBuilder = PlotPointsCompanion Function({
  required String id,
  required String plotId,
  required double latitude,
  required double longitude,
  Value<double?> altitude,
  Value<double?> accuracy,
  required DateTime timestamp,
  Value<int> rowid,
});
typedef $$PlotPointsTableUpdateCompanionBuilder = PlotPointsCompanion Function({
  Value<String> id,
  Value<String> plotId,
  Value<double> latitude,
  Value<double> longitude,
  Value<double?> altitude,
  Value<double?> accuracy,
  Value<DateTime> timestamp,
  Value<int> rowid,
});

final class $$PlotPointsTableReferences
    extends BaseReferences<_$AppDatabase, $PlotPointsTable, PlotPoint> {
  $$PlotPointsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlotsTable _plotIdTable(_$AppDatabase db) =>
      db.plots.createAlias('plot_points__plot_id__plots__id');

  $$PlotsTableProcessedTableManager get plotId {
    final $_column = $_itemColumn<String>('plot_id')!;

    final manager = $$PlotsTableTableManager($_db, $_db.plots)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PlotPointsTableFilterComposer
    extends Composer<_$AppDatabase, $PlotPointsTable> {
  $$PlotPointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get altitude => $composableBuilder(
      column: $table.altitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get accuracy => $composableBuilder(
      column: $table.accuracy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  $$PlotsTableFilterComposer get plotId {
    final $$PlotsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableFilterComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlotPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlotPointsTable> {
  $$PlotPointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get altitude => $composableBuilder(
      column: $table.altitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get accuracy => $composableBuilder(
      column: $table.accuracy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  $$PlotsTableOrderingComposer get plotId {
    final $$PlotsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableOrderingComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlotPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlotPointsTable> {
  $$PlotPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get altitude =>
      $composableBuilder(column: $table.altitude, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  $$PlotsTableAnnotationComposer get plotId {
    final $$PlotsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableAnnotationComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlotPointsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlotPointsTable,
    PlotPoint,
    $$PlotPointsTableFilterComposer,
    $$PlotPointsTableOrderingComposer,
    $$PlotPointsTableAnnotationComposer,
    $$PlotPointsTableCreateCompanionBuilder,
    $$PlotPointsTableUpdateCompanionBuilder,
    (PlotPoint, $$PlotPointsTableReferences),
    PlotPoint,
    PrefetchHooks Function({bool plotId})> {
  $$PlotPointsTableTableManager(_$AppDatabase db, $PlotPointsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlotPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlotPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlotPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> plotId = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<double?> altitude = const Value.absent(),
            Value<double?> accuracy = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlotPointsCompanion(
            id: id,
            plotId: plotId,
            latitude: latitude,
            longitude: longitude,
            altitude: altitude,
            accuracy: accuracy,
            timestamp: timestamp,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String plotId,
            required double latitude,
            required double longitude,
            Value<double?> altitude = const Value.absent(),
            Value<double?> accuracy = const Value.absent(),
            required DateTime timestamp,
            Value<int> rowid = const Value.absent(),
          }) =>
              PlotPointsCompanion.insert(
            id: id,
            plotId: plotId,
            latitude: latitude,
            longitude: longitude,
            altitude: altitude,
            accuracy: accuracy,
            timestamp: timestamp,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PlotPointsTable, PlotPoint>(table),
                    $$PlotPointsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({plotId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (plotId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.plotId,
                    referencedTable:
                        $$PlotPointsTableReferences._plotIdTable(db),
                    referencedColumn:
                        $$PlotPointsTableReferences._plotIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PlotPointsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlotPointsTable,
    PlotPoint,
    $$PlotPointsTableFilterComposer,
    $$PlotPointsTableOrderingComposer,
    $$PlotPointsTableAnnotationComposer,
    $$PlotPointsTableCreateCompanionBuilder,
    $$PlotPointsTableUpdateCompanionBuilder,
    (PlotPoint, $$PlotPointsTableReferences),
    PlotPoint,
    PrefetchHooks Function({bool plotId})>;
typedef $$TerrainMeasurementsTableCreateCompanionBuilder
    = TerrainMeasurementsCompanion Function({
  required String id,
  required String plotId,
  required double slope,
  required String direction,
  required String measurementsJson,
  required DateTime timestamp,
  Value<int> rowid,
});
typedef $$TerrainMeasurementsTableUpdateCompanionBuilder
    = TerrainMeasurementsCompanion Function({
  Value<String> id,
  Value<String> plotId,
  Value<double> slope,
  Value<String> direction,
  Value<String> measurementsJson,
  Value<DateTime> timestamp,
  Value<int> rowid,
});

final class $$TerrainMeasurementsTableReferences extends BaseReferences<
    _$AppDatabase, $TerrainMeasurementsTable, TerrainMeasurement> {
  $$TerrainMeasurementsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $PlotsTable _plotIdTable(_$AppDatabase db) =>
      db.plots.createAlias('terrain_measurements__plot_id__plots__id');

  $$PlotsTableProcessedTableManager get plotId {
    final $_column = $_itemColumn<String>('plot_id')!;

    final manager = $$PlotsTableTableManager($_db, $_db.plots)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TerrainMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $TerrainMeasurementsTable> {
  $$TerrainMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get slope => $composableBuilder(
      column: $table.slope, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get measurementsJson => $composableBuilder(
      column: $table.measurementsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  $$PlotsTableFilterComposer get plotId {
    final $$PlotsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableFilterComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TerrainMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $TerrainMeasurementsTable> {
  $$TerrainMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get slope => $composableBuilder(
      column: $table.slope, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get measurementsJson => $composableBuilder(
      column: $table.measurementsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  $$PlotsTableOrderingComposer get plotId {
    final $$PlotsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableOrderingComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TerrainMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TerrainMeasurementsTable> {
  $$TerrainMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get slope =>
      $composableBuilder(column: $table.slope, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get measurementsJson => $composableBuilder(
      column: $table.measurementsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  $$PlotsTableAnnotationComposer get plotId {
    final $$PlotsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.plotId,
        referencedTable: $db.plots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlotsTableAnnotationComposer(
              $db: $db,
              $table: $db.plots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TerrainMeasurementsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TerrainMeasurementsTable,
    TerrainMeasurement,
    $$TerrainMeasurementsTableFilterComposer,
    $$TerrainMeasurementsTableOrderingComposer,
    $$TerrainMeasurementsTableAnnotationComposer,
    $$TerrainMeasurementsTableCreateCompanionBuilder,
    $$TerrainMeasurementsTableUpdateCompanionBuilder,
    (TerrainMeasurement, $$TerrainMeasurementsTableReferences),
    TerrainMeasurement,
    PrefetchHooks Function({bool plotId})> {
  $$TerrainMeasurementsTableTableManager(
      _$AppDatabase db, $TerrainMeasurementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TerrainMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TerrainMeasurementsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TerrainMeasurementsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> plotId = const Value.absent(),
            Value<double> slope = const Value.absent(),
            Value<String> direction = const Value.absent(),
            Value<String> measurementsJson = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TerrainMeasurementsCompanion(
            id: id,
            plotId: plotId,
            slope: slope,
            direction: direction,
            measurementsJson: measurementsJson,
            timestamp: timestamp,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String plotId,
            required double slope,
            required String direction,
            required String measurementsJson,
            required DateTime timestamp,
            Value<int> rowid = const Value.absent(),
          }) =>
              TerrainMeasurementsCompanion.insert(
            id: id,
            plotId: plotId,
            slope: slope,
            direction: direction,
            measurementsJson: measurementsJson,
            timestamp: timestamp,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$TerrainMeasurementsTable, TerrainMeasurement>(
                        table),
                    $$TerrainMeasurementsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({plotId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (plotId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.plotId,
                    referencedTable:
                        $$TerrainMeasurementsTableReferences._plotIdTable(db),
                    referencedColumn: $$TerrainMeasurementsTableReferences
                        ._plotIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TerrainMeasurementsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TerrainMeasurementsTable,
    TerrainMeasurement,
    $$TerrainMeasurementsTableFilterComposer,
    $$TerrainMeasurementsTableOrderingComposer,
    $$TerrainMeasurementsTableAnnotationComposer,
    $$TerrainMeasurementsTableCreateCompanionBuilder,
    $$TerrainMeasurementsTableUpdateCompanionBuilder,
    (TerrainMeasurement, $$TerrainMeasurementsTableReferences),
    TerrainMeasurement,
    PrefetchHooks Function({bool plotId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CropsTableTableManager get crops =>
      $$CropsTableTableManager(_db, _db.crops);
  $$PlotsTableTableManager get plots =>
      $$PlotsTableTableManager(_db, _db.plots);
  $$PlantsTableTableManager get plants =>
      $$PlantsTableTableManager(_db, _db.plants);
  $$ObservationsTableTableManager get observations =>
      $$ObservationsTableTableManager(_db, _db.observations);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
  $$PredictionsTableTableManager get predictions =>
      $$PredictionsTableTableManager(_db, _db.predictions);
  $$PlotPointsTableTableManager get plotPoints =>
      $$PlotPointsTableTableManager(_db, _db.plotPoints);
  $$TerrainMeasurementsTableTableManager get terrainMeasurements =>
      $$TerrainMeasurementsTableTableManager(_db, _db.terrainMeasurements);
}
