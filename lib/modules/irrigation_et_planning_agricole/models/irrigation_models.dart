// Modèles - Module 6 : Irrigation et planning agricole

import 'package:uuid/uuid.dart';

/// Rythme d'un programme d'irrigation.
enum IrrigationFrequency {
  /// Tous les jours à la même heure.
  daily,

  /// Tous les N jours à partir de la date de début.
  everyNDays,

  /// Certains jours de la semaine (ex. lundi et jeudi).
  weekdays,
}

extension IrrigationFrequencyLabel on IrrigationFrequency {
  String get label {
    switch (this) {
      case IrrigationFrequency.daily:
        return 'Chaque jour';
      case IrrigationFrequency.everyNDays:
        return 'Tous les N jours';
      case IrrigationFrequency.weekdays:
        return 'Jours fixes';
    }
  }
}

/// État du sol observé par l'agriculteur (pas de capteur : saisie manuelle).
enum SoilCondition { dry, moist, wet, flooded }

extension SoilConditionLabel on SoilCondition {
  String get label {
    switch (this) {
      case SoilCondition.dry:
        return 'Sec';
      case SoilCondition.moist:
        return 'Frais';
      case SoilCondition.wet:
        return 'Humide';
      case SoilCondition.flooded:
        return 'Détrempé';
    }
  }
}

/// Météo observée au moment de l'arrosage.
enum WeatherCondition { sunny, cloudy, windy, rainy, hot }

extension WeatherConditionLabel on WeatherCondition {
  String get label {
    switch (this) {
      case WeatherCondition.sunny:
        return 'Ensoleillé';
      case WeatherCondition.cloudy:
        return 'Nuageux';
      case WeatherCondition.windy:
        return 'Venteux';
      case WeatherCondition.rainy:
        return 'Pluvieux';
      case WeatherCondition.hot:
        return 'Forte chaleur';
    }
  }
}

const weekdayShortLabels = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];

T _enumByName<T extends Enum>(List<T> values, Object? name, T fallback) {
  for (final v in values) {
    if (v.name == name) return v;
  }
  return fallback;
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Programme d'irrigation récurrent pour une parcelle.
class IrrigationSchedule {
  final String id;
  final String name;

  /// Parcelle : identifiant du module 2 (vide tant qu'il n'est pas branché) et nom affiché.
  final String plotId;
  final String plotName;
  final String cropName;

  final IrrigationFrequency frequency;

  /// Utilisé avec [IrrigationFrequency.everyNDays].
  final int intervalDays;

  /// Utilisé avec [IrrigationFrequency.weekdays] : 1 = lundi … 7 = dimanche.
  final List<int> weekdays;

  /// Premier jour du programme (date seule).
  final DateTime startDate;

  /// Dernier jour inclus, ou null si le programme n'a pas de fin.
  final DateTime? endDate;

  final int hour;
  final int minute;
  final int durationMinutes;
  final double waterLitres;

  /// Délai du rappel avant l'heure prévue (0 = à l'heure).
  final int reminderMinutesBefore;
  final bool isActive;

  /// Position de la parcelle, relevée par GPS.
  final double? plotLatitude;
  final double? plotLongitude;

  final DateTime createdAt;
  final DateTime updatedAt;

  IrrigationSchedule({
    required this.id,
    required this.name,
    this.plotId = '',
    required this.plotName,
    this.cropName = '',
    required this.frequency,
    this.intervalDays = 2,
    this.weekdays = const [],
    required DateTime startDate,
    DateTime? endDate,
    required this.hour,
    required this.minute,
    required this.durationMinutes,
    required this.waterLitres,
    this.reminderMinutesBefore = 15,
    this.isActive = true,
    this.plotLatitude,
    this.plotLongitude,
    required this.createdAt,
    required this.updatedAt,
  })  : startDate = _dateOnly(startDate),
        endDate = endDate == null ? null : _dateOnly(endDate);

  factory IrrigationSchedule.empty({DateTime? now}) {
    final t = now ?? DateTime.now();
    return IrrigationSchedule(
      id: const Uuid().v4(),
      name: '',
      plotName: '',
      frequency: IrrigationFrequency.everyNDays,
      intervalDays: 2,
      weekdays: const [1, 4],
      startDate: t,
      hour: 7,
      minute: 0,
      durationMinutes: 45,
      waterLitres: 800,
      createdAt: t,
      updatedAt: t,
    );
  }

  String get timeLabel =>
      '${hour.toString().padLeft(2, '0')}h${minute.toString().padLeft(2, '0')}';

  bool get hasPlotLocation => plotLatitude != null && plotLongitude != null;

  /// Débit estimé (litres par minute), utile pour estimer l'eau d'un arrosage réel.
  double get litresPerMinute => durationMinutes <= 0 ? 0 : waterLitres / durationMinutes;

  /// Description lisible du rythme : « Tous les 3 jours à 07h00 ».
  String get rhythmLabel {
    switch (frequency) {
      case IrrigationFrequency.daily:
        return 'Chaque jour à $timeLabel';
      case IrrigationFrequency.everyNDays:
        return intervalDays == 1
            ? 'Chaque jour à $timeLabel'
            : 'Tous les $intervalDays jours à $timeLabel';
      case IrrigationFrequency.weekdays:
        final days = [...weekdays]..sort();
        final names = days.map((d) => weekdayShortLabels[d - 1]).join(', ');
        return '${names.isEmpty ? 'Aucun jour' : names} à $timeLabel';
    }
  }

  IrrigationSchedule copyWith({
    String? name,
    String? plotId,
    String? plotName,
    String? cropName,
    IrrigationFrequency? frequency,
    int? intervalDays,
    List<int>? weekdays,
    DateTime? startDate,
    DateTime? endDate,
    bool clearEndDate = false,
    int? hour,
    int? minute,
    int? durationMinutes,
    double? waterLitres,
    int? reminderMinutesBefore,
    bool? isActive,
    double? plotLatitude,
    double? plotLongitude,
    bool clearPlotLocation = false,
    DateTime? updatedAt,
  }) {
    return IrrigationSchedule(
      id: id,
      name: name ?? this.name,
      plotId: plotId ?? this.plotId,
      plotName: plotName ?? this.plotName,
      cropName: cropName ?? this.cropName,
      frequency: frequency ?? this.frequency,
      intervalDays: intervalDays ?? this.intervalDays,
      weekdays: weekdays ?? this.weekdays,
      startDate: startDate ?? this.startDate,
      endDate: clearEndDate ? null : (endDate ?? this.endDate),
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      waterLitres: waterLitres ?? this.waterLitres,
      reminderMinutesBefore: reminderMinutesBefore ?? this.reminderMinutesBefore,
      isActive: isActive ?? this.isActive,
      plotLatitude: clearPlotLocation ? null : (plotLatitude ?? this.plotLatitude),
      plotLongitude: clearPlotLocation ? null : (plotLongitude ?? this.plotLongitude),
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'plotId': plotId,
        'plotName': plotName,
        'cropName': cropName,
        'frequency': frequency.name,
        'intervalDays': intervalDays,
        'weekdays': weekdays,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'hour': hour,
        'minute': minute,
        'durationMinutes': durationMinutes,
        'waterLitres': waterLitres,
        'reminderMinutesBefore': reminderMinutesBefore,
        'isActive': isActive,
        'plotLatitude': plotLatitude,
        'plotLongitude': plotLongitude,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory IrrigationSchedule.fromMap(Map<String, dynamic> map) {
    return IrrigationSchedule(
      id: map['id'] as String,
      name: map['name'] as String? ?? '',
      plotId: map['plotId'] as String? ?? '',
      plotName: map['plotName'] as String? ?? '',
      cropName: map['cropName'] as String? ?? '',
      frequency: _enumByName(IrrigationFrequency.values, map['frequency'], IrrigationFrequency.daily),
      intervalDays: (map['intervalDays'] as num?)?.toInt() ?? 1,
      weekdays: ((map['weekdays'] as List?) ?? const []).map((e) => (e as num).toInt()).toList(),
      startDate: DateTime.parse(map['startDate'] as String),
      endDate: map['endDate'] == null ? null : DateTime.parse(map['endDate'] as String),
      hour: (map['hour'] as num).toInt(),
      minute: (map['minute'] as num).toInt(),
      durationMinutes: (map['durationMinutes'] as num?)?.toInt() ?? 0,
      waterLitres: (map['waterLitres'] as num?)?.toDouble() ?? 0,
      reminderMinutesBefore: (map['reminderMinutesBefore'] as num?)?.toInt() ?? 0,
      isActive: map['isActive'] as bool? ?? true,
      plotLatitude: (map['plotLatitude'] as num?)?.toDouble(),
      plotLongitude: (map['plotLongitude'] as num?)?.toDouble(),
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }
}

/// Opération d'irrigation réellement effectuée (saisie par l'agriculteur).
class IrrigationRecord {
  final String id;

  /// Programme d'origine, ou null pour un arrosage hors planning.
  final String? scheduleId;
  final String plotId;
  final String plotName;
  final String cropName;

  /// Date et heure de début de l'arrosage.
  final DateTime performedAt;
  final int durationMinutes;

  /// Quantité d'eau estimée (le téléphone ne la mesure pas).
  final double waterLitres;
  final SoilCondition soilCondition;
  final WeatherCondition? weather;
  final String notes;

  /// Position GPS relevée au moment de la saisie.
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;

  IrrigationRecord({
    required this.id,
    this.scheduleId,
    this.plotId = '',
    required this.plotName,
    this.cropName = '',
    required this.performedAt,
    required this.durationMinutes,
    required this.waterLitres,
    required this.soilCondition,
    this.weather,
    this.notes = '',
    this.latitude,
    this.longitude,
    required this.createdAt,
  });

  bool get hasLocation => latitude != null && longitude != null;

  IrrigationRecord copyWith({
    String? plotName,
    String? cropName,
    DateTime? performedAt,
    int? durationMinutes,
    double? waterLitres,
    SoilCondition? soilCondition,
    WeatherCondition? weather,
    bool clearWeather = false,
    String? notes,
    double? latitude,
    double? longitude,
    bool clearLocation = false,
  }) {
    return IrrigationRecord(
      id: id,
      scheduleId: scheduleId,
      plotId: plotId,
      plotName: plotName ?? this.plotName,
      cropName: cropName ?? this.cropName,
      performedAt: performedAt ?? this.performedAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      waterLitres: waterLitres ?? this.waterLitres,
      soilCondition: soilCondition ?? this.soilCondition,
      weather: clearWeather ? null : (weather ?? this.weather),
      notes: notes ?? this.notes,
      latitude: clearLocation ? null : (latitude ?? this.latitude),
      longitude: clearLocation ? null : (longitude ?? this.longitude),
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'scheduleId': scheduleId,
        'plotId': plotId,
        'plotName': plotName,
        'cropName': cropName,
        'performedAt': performedAt.toIso8601String(),
        'durationMinutes': durationMinutes,
        'waterLitres': waterLitres,
        'soilCondition': soilCondition.name,
        'weather': weather?.name,
        'notes': notes,
        'latitude': latitude,
        'longitude': longitude,
        'createdAt': createdAt.toIso8601String(),
      };

  factory IrrigationRecord.fromMap(Map<String, dynamic> map) {
    return IrrigationRecord(
      id: map['id'] as String,
      scheduleId: map['scheduleId'] as String?,
      plotId: map['plotId'] as String? ?? '',
      plotName: map['plotName'] as String? ?? '',
      cropName: map['cropName'] as String? ?? '',
      performedAt: DateTime.parse(map['performedAt'] as String),
      durationMinutes: (map['durationMinutes'] as num?)?.toInt() ?? 0,
      waterLitres: (map['waterLitres'] as num?)?.toDouble() ?? 0,
      soilCondition: _enumByName(SoilCondition.values, map['soilCondition'], SoilCondition.moist),
      weather: map['weather'] == null
          ? null
          : _enumByName(WeatherCondition.values, map['weather'], WeatherCondition.sunny),
      notes: map['notes'] as String? ?? '',
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}

/// Statut d'un arrosage prévu dans l'agenda.
enum PlannedStatus { done, upcoming, dueNow, missed }

/// Une occurrence d'un programme à une date précise.
class PlannedIrrigation {
  const PlannedIrrigation({required this.schedule, required this.at, this.record, required this.status});

  final IrrigationSchedule schedule;
  final DateTime at;

  /// Arrosage enregistré pour cette occurrence, s'il existe.
  final IrrigationRecord? record;
  final PlannedStatus status;
}
