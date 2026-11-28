// Template de Modèle - Pour Module 1: Santé et croissance des plantes

import 'package:uuid/uuid.dart';

class Plant {
  final String id;
  final String cropId;
  final String plotId;
  final DateTime plantedDate;
  final String healthStatus; // healthy, sick, treated
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Plant({
    required this.id,
    required this.cropId,
    required this.plotId,
    required this.plantedDate,
    required this.healthStatus,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Plant.empty() {
    final now = DateTime.now();
    return Plant(
      id: const Uuid().v4(),
      cropId: '',
      plotId: '',
      plantedDate: now,
      healthStatus: 'healthy',
      notes: '',
      createdAt: now,
      updatedAt: now,
    );
  }

  Plant copyWith({
    String? id,
    String? cropId,
    String? plotId,
    DateTime? plantedDate,
    String? healthStatus,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Plant(
      id: id ?? this.id,
      cropId: cropId ?? this.cropId,
      plotId: plotId ?? this.plotId,
      plantedDate: plantedDate ?? this.plantedDate,
      healthStatus: healthStatus ?? this.healthStatus,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() => '''Plant(
    id: $id,
    cropId: $cropId,
    plotId: $plotId,
    plantedDate: $plantedDate,
    healthStatus: $healthStatus,
    notes: $notes,
    createdAt: $createdAt,
    updatedAt: $updatedAt
  )''';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Plant &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          cropId == other.cropId &&
          plotId == other.plotId &&
          plantedDate == other.plantedDate &&
          healthStatus == other.healthStatus &&
          notes == other.notes;

  @override
  int get hashCode =>
      id.hashCode ^
      cropId.hashCode ^
      plotId.hashCode ^
      plantedDate.hashCode ^
      healthStatus.hashCode ^
      notes.hashCode;
}

class Observation {
  final String id;
  final String plantId;
  final DateTime date;
  final String photoPath;
  final String symptoms;
  final String treatment;
  final List<String> diseases;
  final String notes;
  final DateTime createdAt;

  Observation({
    required this.id,
    required this.plantId,
    required this.date,
    required this.photoPath,
    required this.symptoms,
    required this.treatment,
    required this.diseases,
    required this.notes,
    required this.createdAt,
  });

  factory Observation.empty() {
    final now = DateTime.now();
    return Observation(
      id: const Uuid().v4(),
      plantId: '',
      date: now,
      photoPath: '',
      symptoms: '',
      treatment: '',
      diseases: [],
      notes: '',
      createdAt: now,
    );
  }

  Observation copyWith({
    String? id,
    String? plantId,
    DateTime? date,
    String? photoPath,
    String? symptoms,
    String? treatment,
    List<String>? diseases,
    String? notes,
    DateTime? createdAt,
  }) {
    return Observation(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      date: date ?? this.date,
      photoPath: photoPath ?? this.photoPath,
      symptoms: symptoms ?? this.symptoms,
      treatment: treatment ?? this.treatment,
      diseases: diseases ?? this.diseases,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class Disease {
  final String id;
  final String name;
  final String severity; // low, medium, high
  final int confidence; // 0-100
  final String treatment;

  Disease({
    required this.id,
    required this.name,
    required this.severity,
    required this.confidence,
    required this.treatment,
  });

  factory Disease.empty() {
    return Disease(
      id: const Uuid().v4(),
      name: '',
      severity: 'low',
      confidence: 0,
      treatment: '',
    );
  }
}
