// Provider - Module 6 : planning, suivi et historique d'irrigation

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/irrigation_models.dart';
import '../repositories/irrigation_repository.dart';
import '../services/recurrence.dart';
import '../services/reminder_service.dart';

/// Résumé de l'historique d'une parcelle.
class PlotWaterSummary {
  const PlotWaterSummary({required this.plotName, required this.count, required this.litres, required this.minutes, this.last});

  final String plotName;
  final int count;
  final double litres;
  final int minutes;
  final DateTime? last;
}

class IrrigationProvider extends ChangeNotifier {
  IrrigationProvider({
    required IrrigationRepository repository,
    required IrrigationReminders reminders,
    DateTime Function()? clock,
  })  : _repository = repository,
        _reminders = reminders,
        _clock = clock ?? DateTime.now;

  /// Après l'heure prévue, un arrosage reste « à faire maintenant » pendant ce délai.
  static const dueGrace = Duration(hours: 2);

  /// Nombre de jours passés pendant lesquels un arrosage oublié reste affiché.
  static const missedLookbackDays = 3;

  final IrrigationRepository _repository;
  final IrrigationReminders _reminders;
  final DateTime Function() _clock;

  List<IrrigationSchedule> _schedules = [];
  List<IrrigationRecord> _records = [];
  bool _loaded = false;
  bool _remindersPermitted = false;
  int _scheduledReminders = 0;

  DateTime get now => _clock();
  bool get loaded => _loaded;
  bool get remindersSupported => _reminders.supported;
  bool get remindersPermitted => _remindersPermitted;
  int get scheduledReminders => _scheduledReminders;

  List<IrrigationSchedule> get schedules => List.unmodifiable(_schedules);
  List<IrrigationSchedule> get activeSchedules => _schedules.where((s) => s.isActive).toList();

  /// Historique, du plus récent au plus ancien.
  List<IrrigationRecord> get records => List.unmodifiable(_records);

  IrrigationSchedule? scheduleById(String? id) {
    if (id == null) return null;
    for (final s in _schedules) {
      if (s.id == id) return s;
    }
    return null;
  }

  Future<void> load() async {
    _schedules = await _repository.loadSchedules();
    _records = await _repository.loadRecords();
    _sort();
    await _reminders.init();
    _remindersPermitted = await _reminders.isPermitted();
    _loaded = true;
    notifyListeners();
    await _reschedule();
  }

  // ------------------------------------------------------------------
  // Programmes
  // ------------------------------------------------------------------

  Future<void> saveSchedule(IrrigationSchedule schedule) async {
    final updated = schedule.copyWith(updatedAt: now);
    final index = _schedules.indexWhere((s) => s.id == schedule.id);
    if (index >= 0) {
      _schedules[index] = updated;
    } else {
      _schedules.add(updated);
    }
    _sort();
    await _repository.saveSchedules(_schedules);
    notifyListeners();
    // Premier programme : on demande l'autorisation des notifications au bon moment.
    if (_reminders.supported && !_remindersPermitted && updated.isActive) {
      _remindersPermitted = await _reminders.requestPermission();
    }
    await _reschedule();
  }

  Future<void> setScheduleActive(String id, bool active) async {
    final s = scheduleById(id);
    if (s == null) return;
    await saveSchedule(s.copyWith(isActive: active));
  }

  /// Supprime un programme. L'historique des arrosages déjà effectués est conservé.
  Future<void> deleteSchedule(String id) async {
    _schedules.removeWhere((s) => s.id == id);
    await _repository.saveSchedules(_schedules);
    notifyListeners();
    await _reschedule();
  }

  /// Demande (à nouveau) l'autorisation des rappels puis les reprogramme.
  Future<bool> enableReminders() async {
    _remindersPermitted = await _reminders.requestPermission();
    notifyListeners();
    await _reschedule();
    return _remindersPermitted;
  }

  Future<void> sendTestReminder() => _reminders.showTest();

  /// À appeler au retour dans l'application (la fenêtre glissante avance).
  Future<void> refreshReminders() async {
    _remindersPermitted = await _reminders.isPermitted();
    await _reschedule();
  }

  Future<void> _reschedule() async {
    _scheduledReminders = await _reminders.reschedule(activeSchedules, now);
    notifyListeners();
  }

  // ------------------------------------------------------------------
  // Arrosages effectués
  // ------------------------------------------------------------------

  Future<void> saveRecord(IrrigationRecord record) async {
    final index = _records.indexWhere((r) => r.id == record.id);
    if (index >= 0) {
      _records[index] = record;
    } else {
      _records.add(record);
    }
    _sort();
    await _repository.saveRecords(_records);
    notifyListeners();
  }

  Future<void> deleteRecord(String id) async {
    _records.removeWhere((r) => r.id == id);
    await _repository.saveRecords(_records);
    notifyListeners();
  }

  /// Arrosage pré-rempli à partir d'une occurrence du planning.
  IrrigationRecord draftFromPlanned(PlannedIrrigation planned) {
    final s = planned.schedule;
    final at = planned.at.isAfter(now) ? now : planned.at;
    return IrrigationRecord(
      id: const Uuid().v4(),
      scheduleId: s.id,
      plotId: s.plotId,
      plotName: s.plotName,
      cropName: s.cropName,
      performedAt: DateTime(planned.at.year, planned.at.month, planned.at.day, at.hour, at.minute),
      durationMinutes: s.durationMinutes,
      waterLitres: s.waterLitres,
      soilCondition: SoilCondition.moist,
      createdAt: now,
    );
  }

  /// Arrosage hors planning.
  IrrigationRecord draftFree() {
    final t = now;
    final last = _records.isEmpty ? null : _records.first;
    return IrrigationRecord(
      id: const Uuid().v4(),
      plotName: last?.plotName ?? '',
      cropName: last?.cropName ?? '',
      performedAt: DateTime(t.year, t.month, t.day, t.hour, t.minute),
      durationMinutes: 30,
      waterLitres: 500,
      soilCondition: SoilCondition.dry,
      createdAt: t,
    );
  }

  IrrigationRecord? recordFor(IrrigationSchedule s, DateTime day) {
    for (final r in _records) {
      if (r.scheduleId == s.id && isSameDay(r.performedAt, day)) return r;
    }
    return null;
  }

  // ------------------------------------------------------------------
  // Agenda
  // ------------------------------------------------------------------

  PlannedStatus _statusFor(IrrigationSchedule s, DateTime at, IrrigationRecord? record) {
    if (record != null) return PlannedStatus.done;
    final t = now;
    if (at.isAfter(t)) return PlannedStatus.upcoming;
    final dueUntil = at.add(Duration(minutes: s.durationMinutes)).add(dueGrace);
    return t.isBefore(dueUntil) ? PlannedStatus.dueNow : PlannedStatus.missed;
  }

  /// Arrosages prévus du jour [from] (inclus) pendant [days] jours.
  List<PlannedIrrigation> agenda(DateTime from, int days) {
    final start = dateOnly(from);
    final end = DateTime(start.year, start.month, start.day + days);
    final items = <PlannedIrrigation>[];
    for (final s in activeSchedules) {
      for (final at in occurrencesBetween(s, start, end)) {
        final record = recordFor(s, at);
        items.add(PlannedIrrigation(schedule: s, at: at, record: record, status: _statusFor(s, at, record)));
      }
    }
    items.sort((a, b) => a.at.compareTo(b.at));
    return items;
  }

  /// Arrosages oubliés des derniers jours (aujourd'hui compris).
  List<PlannedIrrigation> get missed {
    final today = dateOnly(now);
    final from = DateTime(today.year, today.month, today.day - missedLookbackDays);
    return agenda(from, missedLookbackDays + 1).where((p) => p.status == PlannedStatus.missed).toList();
  }

  List<PlannedIrrigation> get today => agenda(now, 1);

  /// Prochain arrosage à faire (en cours ou à venir).
  PlannedIrrigation? get next {
    for (final p in agenda(now, 32)) {
      if (p.status == PlannedStatus.dueNow || p.status == PlannedStatus.upcoming) return p;
    }
    return null;
  }

  // ------------------------------------------------------------------
  // Historique et statistiques
  // ------------------------------------------------------------------

  List<String> get plotNames => _distinct([
        ..._schedules.map((s) => s.plotName),
        ..._records.map((r) => r.plotName),
      ]);

  List<String> get cropNames => _distinct([
        ..._schedules.map((s) => s.cropName),
        ..._records.map((r) => r.cropName),
      ]);

  List<IrrigationRecord> history({String? plotName, String? cropName}) => _records
      .where((r) => plotName == null || r.plotName == plotName)
      .where((r) => cropName == null || r.cropName == cropName)
      .toList();

  /// Eau utilisée par jour sur les [days] derniers jours (le dernier = aujourd'hui).
  List<MapEntry<DateTime, double>> waterByDay({int days = 7}) {
    final today = dateOnly(now);
    return [
      for (var i = days - 1; i >= 0; i--)
        () {
          final day = DateTime(today.year, today.month, today.day - i);
          final litres = _records
              .where((r) => isSameDay(r.performedAt, day))
              .fold<double>(0, (sum, r) => sum + r.waterLitres);
          return MapEntry(day, litres);
        }(),
    ];
  }

  List<PlotWaterSummary> plotSummaries({String? cropName}) {
    final byPlot = <String, List<IrrigationRecord>>{};
    for (final r in history(cropName: cropName)) {
      byPlot.putIfAbsent(r.plotName, () => []).add(r);
    }
    final summaries = byPlot.entries.map((e) {
      final list = e.value;
      return PlotWaterSummary(
        plotName: e.key,
        count: list.length,
        litres: list.fold(0, (s, r) => s + r.waterLitres),
        minutes: list.fold(0, (s, r) => s + r.durationMinutes),
        last: list.map((r) => r.performedAt).reduce((a, b) => a.isAfter(b) ? a : b),
      );
    }).toList()
      ..sort((a, b) => b.litres.compareTo(a.litres));
    return summaries;
  }

  Future<void> clear() async {
    _schedules = [];
    _records = [];
    await _repository.clearAll();
    notifyListeners();
    await _reschedule();
  }

  void _sort() {
    _schedules.sort((a, b) => a.plotName.toLowerCase().compareTo(b.plotName.toLowerCase()));
    _records.sort((a, b) => b.performedAt.compareTo(a.performedAt));
  }

  static List<String> _distinct(Iterable<String> values) {
    final set = <String>{};
    for (final v in values) {
      final t = v.trim();
      if (t.isNotEmpty) set.add(t);
    }
    return set.toList()..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  }
}
