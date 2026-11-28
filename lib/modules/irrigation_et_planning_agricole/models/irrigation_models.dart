// Template de Modèles - Module 6: Irrigation et planning

import 'package:uuid/uuid.dart';

class IrrigationSchedule {
  final String id;
  final String plotId;
  final String cropId;
  final String name;
  final String frequency; // daily, weekly, bi-weekly, monthly, custom
  final String startTime; // HH:mm format
  final int estimatedDurationMinutes;
  final double estimatedWaterQuantityLitres;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  IrrigationSchedule({
    required this.id,
    required this.plotId,
    required this.cropId,
    required this.name,
    required this.frequency,
    required this.startTime,
    required this.estimatedDurationMinutes,
    required this.estimatedWaterQuantityLitres,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory IrrigationSchedule.empty() {
    final now = DateTime.now();
    return IrrigationSchedule(
      id: const Uuid().v4(),
      plotId: '',
      cropId: '',
      name: '',
      frequency: 'weekly',
      startTime: '08:00',
      estimatedDurationMinutes: 60,
      estimatedWaterQuantityLitres: 1000,
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );
  }

  IrrigationSchedule copyWith({
    String? id,
    String? plotId,
    String? cropId,
    String? name,
    String? frequency,
    String? startTime,
    int? estimatedDurationMinutes,
    double? estimatedWaterQuantityLitres,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return IrrigationSchedule(
      id: id ?? this.id,
      plotId: plotId ?? this.plotId,
      cropId: cropId ?? this.cropId,
      name: name ?? this.name,
      frequency: frequency ?? this.frequency,
      startTime: startTime ?? this.startTime,
      estimatedDurationMinutes: estimatedDurationMinutes ?? this.estimatedDurationMinutes,
      estimatedWaterQuantityLitres: estimatedWaterQuantityLitres ?? this.estimatedWaterQuantityLitres,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class IrrigationRecord {
  final String id;
  final String scheduleId;
  final String plotId;
  final String cropId;
  final DateTime date;
  final String startTime; // HH:mm format
  final String? endTime; // HH:mm format
  final int actualDurationMinutes;
  final double estimatedWaterUsedLitres;
  final double? latitude;
  final double? longitude;
  final String soilCondition; // dry, moist, wet
  final String? weatherCondition;
  final String notes;
  final String? photoPath;
  final bool completed;
  final DateTime createdAt;

  IrrigationRecord({
    required this.id,
    required this.scheduleId,
    required this.plotId,
    required this.cropId,
    required this.date,
    required this.startTime,
    this.endTime,
    required this.actualDurationMinutes,
    required this.estimatedWaterUsedLitres,
    this.latitude,
    this.longitude,
    required this.soilCondition,
    this.weatherCondition,
    required this.notes,
    this.photoPath,
    required this.completed,
    required this.createdAt,
  });

  factory IrrigationRecord.empty() {
    final now = DateTime.now();
    return IrrigationRecord(
      id: const Uuid().v4(),
      scheduleId: '',
      plotId: '',
      cropId: '',
      date: now,
      startTime: '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}',
      actualDurationMinutes: 0,
      estimatedWaterUsedLitres: 0,
      soilCondition: 'dry',
      notes: '',
      completed: false,
      createdAt: now,
    );
  }

  IrrigationRecord copyWith({
    String? id,
    String? scheduleId,
    String? plotId,
    String? cropId,
    DateTime? date,
    String? startTime,
    String? endTime,
    int? actualDurationMinutes,
    double? estimatedWaterUsedLitres,
    double? latitude,
    double? longitude,
    String? soilCondition,
    String? weatherCondition,
    String? notes,
    String? photoPath,
    bool? completed,
    DateTime? createdAt,
  }) {
    return IrrigationRecord(
      id: id ?? this.id,
      scheduleId: scheduleId ?? this.scheduleId,
      plotId: plotId ?? this.plotId,
      cropId: cropId ?? this.cropId,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      actualDurationMinutes: actualDurationMinutes ?? this.actualDurationMinutes,
      estimatedWaterUsedLitres: estimatedWaterUsedLitres ?? this.estimatedWaterUsedLitres,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      soilCondition: soilCondition ?? this.soilCondition,
      weatherCondition: weatherCondition ?? this.weatherCondition,
      notes: notes ?? this.notes,
      photoPath: photoPath ?? this.photoPath,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class IrrigationPlan {
  final String id;
  final String plotId;
  final String cropId;
  final String season;
  final int totalSchedules;
  final double totalWaterBudgetLitres;
  final DateTime createdAt;
  final DateTime updatedAt;

  IrrigationPlan({
    required this.id,
    required this.plotId,
    required this.cropId,
    required this.season,
    required this.totalSchedules,
    required this.totalWaterBudgetLitres,
    required this.createdAt,
    required this.updatedAt,
  });

  factory IrrigationPlan.empty() {
    final now = DateTime.now();
    return IrrigationPlan(
      id: const Uuid().v4(),
      plotId: '',
      cropId: '',
      season: '',
      totalSchedules: 0,
      totalWaterBudgetLitres: 0,
      createdAt: now,
      updatedAt: now,
    );
  }
}
