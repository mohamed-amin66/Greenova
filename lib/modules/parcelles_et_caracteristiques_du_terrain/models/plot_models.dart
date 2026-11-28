// Template de Modèles - Module 2: Parcelles et caractéristiques du terrain

import 'package:uuid/uuid.dart';

class Plot {
  final String id;
  final String name;
  final String cropId;
  final double areaInHectares;
  final double latitude;
  final double longitude;
  final List<GPSPoint> points;
  final TerrainData? terrain;
  final DateTime createdAt;
  final DateTime updatedAt;

  Plot({
    required this.id,
    required this.name,
    required this.cropId,
    required this.areaInHectares,
    required this.latitude,
    required this.longitude,
    required this.points,
    this.terrain,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Plot.empty() {
    final now = DateTime.now();
    return Plot(
      id: const Uuid().v4(),
      name: '',
      cropId: '',
      areaInHectares: 0,
      latitude: 0,
      longitude: 0,
      points: [],
      createdAt: now,
      updatedAt: now,
    );
  }

  Plot copyWith({
    String? id,
    String? name,
    String? cropId,
    double? areaInHectares,
    double? latitude,
    double? longitude,
    List<GPSPoint>? points,
    TerrainData? terrain,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Plot(
      id: id ?? this.id,
      name: name ?? this.name,
      cropId: cropId ?? this.cropId,
      areaInHectares: areaInHectares ?? this.areaInHectares,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      points: points ?? this.points,
      terrain: terrain ?? this.terrain,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class GPSPoint {
  final String id;
  final String plotId;
  final double latitude;
  final double longitude;
  final double? altitude;
  final double? accuracy;
  final DateTime timestamp;

  GPSPoint({
    required this.id,
    required this.plotId,
    required this.latitude,
    required this.longitude,
    this.altitude,
    this.accuracy,
    required this.timestamp,
  });

  factory GPSPoint.empty() {
    return GPSPoint(
      id: const Uuid().v4(),
      plotId: '',
      latitude: 0,
      longitude: 0,
      timestamp: DateTime.now(),
    );
  }
}

class TerrainData {
  final String id;
  final String plotId;
  final double slope;
  final String direction;
  final List<double> measurements;
  final DateTime timestamp;

  TerrainData({
    required this.id,
    required this.plotId,
    required this.slope,
    required this.direction,
    required this.measurements,
    required this.timestamp,
  });

  factory TerrainData.empty() {
    return TerrainData(
      id: const Uuid().v4(),
      plotId: '',
      slope: 0,
      direction: 'N',
      measurements: [],
      timestamp: DateTime.now(),
    );
  }
}
