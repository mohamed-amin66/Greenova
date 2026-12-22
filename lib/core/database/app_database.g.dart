// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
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
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<String> cropId = GeneratedColumn<String>(
      'crop_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _areaInHectaresMeta =
      const VerificationMeta('areaInHectares');
  @override
  late final GeneratedColumn<double> areaInHectares = GeneratedColumn<double>(
      'area_in_hectares', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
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
        name,
        cropId,
        areaInHectares,
        latitude,
        longitude,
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
    if (data.containsKey('crop_id')) {
      context.handle(_cropIdMeta,
          cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta));
    }
    if (data.containsKey('area_in_hectares')) {
      context.handle(
          _areaInHectaresMeta,
          areaInHectares.isAcceptableOrUnknown(
              data['area_in_hectares']!, _areaInHectaresMeta));
    } else if (isInserting) {
      context.missing(_areaInHectaresMeta);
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
  PlotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlotRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      cropId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}crop_id']),
      areaInHectares: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}area_in_hectares'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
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
  final String? cropId;
  final double areaInHectares;
  final double latitude;
  final double longitude;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PlotRow(
      {required this.id,
      required this.name,
      this.cropId,
      required this.areaInHectares,
      required this.latitude,
      required this.longitude,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || cropId != null) {
      map['crop_id'] = Variable<String>(cropId);
    }
    map['area_in_hectares'] = Variable<double>(areaInHectares);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlotsCompanion toCompanion(bool nullToAbsent) {
    return PlotsCompanion(
      id: Value(id),
      name: Value(name),
      cropId:
          cropId == null && nullToAbsent ? const Value.absent() : Value(cropId),
      areaInHectares: Value(areaInHectares),
      latitude: Value(latitude),
      longitude: Value(longitude),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PlotRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlotRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      cropId: serializer.fromJson<String?>(json['cropId']),
      areaInHectares: serializer.fromJson<double>(json['areaInHectares']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'cropId': serializer.toJson<String?>(cropId),
      'areaInHectares': serializer.toJson<double>(areaInHectares),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PlotRow copyWith(
          {String? id,
          String? name,
          Value<String?> cropId = const Value.absent(),
          double? areaInHectares,
          double? latitude,
          double? longitude,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      PlotRow(
        id: id ?? this.id,
        name: name ?? this.name,
        cropId: cropId.present ? cropId.value : this.cropId,
        areaInHectares: areaInHectares ?? this.areaInHectares,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PlotRow copyWithCompanion(PlotsCompanion data) {
    return PlotRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      areaInHectares: data.areaInHectares.present
          ? data.areaInHectares.value
          : this.areaInHectares,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlotRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('cropId: $cropId, ')
          ..write('areaInHectares: $areaInHectares, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, cropId, areaInHectares, latitude,
      longitude, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlotRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.cropId == this.cropId &&
          other.areaInHectares == this.areaInHectares &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PlotsCompanion extends UpdateCompanion<PlotRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> cropId;
  final Value<double> areaInHectares;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlotsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.cropId = const Value.absent(),
    this.areaInHectares = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlotsCompanion.insert({
    required String id,
    required String name,
    this.cropId = const Value.absent(),
    required double areaInHectares,
    required double latitude,
    required double longitude,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        areaInHectares = Value(areaInHectares),
        latitude = Value(latitude),
        longitude = Value(longitude),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<PlotRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? cropId,
    Expression<double>? areaInHectares,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (cropId != null) 'crop_id': cropId,
      if (areaInHectares != null) 'area_in_hectares': areaInHectares,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlotsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? cropId,
      Value<double>? areaInHectares,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return PlotsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      cropId: cropId ?? this.cropId,
      areaInHectares: areaInHectares ?? this.areaInHectares,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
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
    if (cropId.present) {
      map['crop_id'] = Variable<String>(cropId.value);
    }
    if (areaInHectares.present) {
      map['area_in_hectares'] = Variable<double>(areaInHectares.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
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
          ..write('cropId: $cropId, ')
          ..write('areaInHectares: $areaInHectares, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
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
  late final $PlotsTable plots = $PlotsTable(this);
  late final $PlotPointsTable plotPoints = $PlotPointsTable(this);
  late final $TerrainMeasurementsTable terrainMeasurements =
      $TerrainMeasurementsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [plots, plotPoints, terrainMeasurements];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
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

typedef $$PlotsTableCreateCompanionBuilder = PlotsCompanion Function({
  required String id,
  required String name,
  Value<String?> cropId,
  required double areaInHectares,
  required double latitude,
  required double longitude,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$PlotsTableUpdateCompanionBuilder = PlotsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> cropId,
  Value<double> areaInHectares,
  Value<double> latitude,
  Value<double> longitude,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$PlotsTableReferences
    extends BaseReferences<_$AppDatabase, $PlotsTable, PlotRow> {
  $$PlotsTableReferences(super.$_db, super.$_table, super.$_typedResult);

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

  ColumnFilters<String> get cropId => $composableBuilder(
      column: $table.cropId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get areaInHectares => $composableBuilder(
      column: $table.areaInHectares,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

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

  ColumnOrderings<String> get cropId => $composableBuilder(
      column: $table.cropId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get areaInHectares => $composableBuilder(
      column: $table.areaInHectares,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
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

  GeneratedColumn<String> get cropId =>
      $composableBuilder(column: $table.cropId, builder: (column) => column);

  GeneratedColumn<double> get areaInHectares => $composableBuilder(
      column: $table.areaInHectares, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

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
        {bool plotPointsRefs, bool terrainMeasurementsRefs})> {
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
            Value<String?> cropId = const Value.absent(),
            Value<double> areaInHectares = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlotsCompanion(
            id: id,
            name: name,
            cropId: cropId,
            areaInHectares: areaInHectares,
            latitude: latitude,
            longitude: longitude,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> cropId = const Value.absent(),
            required double areaInHectares,
            required double latitude,
            required double longitude,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PlotsCompanion.insert(
            id: id,
            name: name,
            cropId: cropId,
            areaInHectares: areaInHectares,
            latitude: latitude,
            longitude: longitude,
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
              {plotPointsRefs = false, terrainMeasurementsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (plotPointsRefs) db.plotPoints,
                if (terrainMeasurementsRefs) db.terrainMeasurements
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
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
        {bool plotPointsRefs, bool terrainMeasurementsRefs})>;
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
  $$PlotsTableTableManager get plots =>
      $$PlotsTableTableManager(_db, _db.plots);
  $$PlotPointsTableTableManager get plotPoints =>
      $$PlotPointsTableTableManager(_db, _db.plotPoints);
  $$TerrainMeasurementsTableTableManager get terrainMeasurements =>
      $$TerrainMeasurementsTableTableManager(_db, _db.terrainMeasurements);
}
