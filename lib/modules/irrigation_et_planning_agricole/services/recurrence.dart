// Moteur de récurrence - Module 6
//
// Calcule les dates d'arrosage d'un programme. Fonctions pures (aucun état),
// faciles à tester, utilisées par l'agenda ET par la programmation des rappels.

import '../models/irrigation_models.dart';

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Nombre de jours calendaires entre deux dates (insensible au changement d'heure).
int daysBetween(DateTime a, DateTime b) {
  final ua = DateTime.utc(a.year, a.month, a.day);
  final ub = DateTime.utc(b.year, b.month, b.day);
  return ub.difference(ua).inDays;
}

bool isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// Le programme prévoit-il un arrosage ce jour-là ?
bool occursOn(IrrigationSchedule s, DateTime day) {
  final d = dateOnly(day);
  if (d.isBefore(s.startDate)) return false;
  final end = s.endDate;
  if (end != null && d.isAfter(end)) return false;
  switch (s.frequency) {
    case IrrigationFrequency.daily:
      return true;
    case IrrigationFrequency.everyNDays:
      final n = s.intervalDays < 1 ? 1 : s.intervalDays;
      return daysBetween(s.startDate, d) % n == 0;
    case IrrigationFrequency.weekdays:
      return s.weekdays.contains(d.weekday);
  }
}

DateTime _at(IrrigationSchedule s, DateTime day) => DateTime(day.year, day.month, day.day, s.hour, s.minute);

/// Occurrences du programme dans l'intervalle [from, to[ (ordre chronologique).
List<DateTime> occurrencesBetween(IrrigationSchedule s, DateTime from, DateTime to) {
  final result = <DateTime>[];
  if (!to.isAfter(from)) return result;
  var day = dateOnly(from).isBefore(s.startDate) ? s.startDate : dateOnly(from);
  final lastDay = dateOnly(to);
  while (!day.isAfter(lastDay)) {
    final end = s.endDate;
    if (end != null && day.isAfter(end)) break;
    if (occursOn(s, day)) {
      final at = _at(s, day);
      if (!at.isBefore(from) && at.isBefore(to)) result.add(at);
    }
    day = DateTime(day.year, day.month, day.day + 1);
  }
  return result;
}

/// Prochaine occurrence strictement après [after], ou null (programme terminé
/// ou aucun jour sélectionné). Recherche limitée à un peu plus d'un an.
DateTime? nextOccurrence(IrrigationSchedule s, DateTime after, {int horizonDays = 400}) {
  if (s.frequency == IrrigationFrequency.weekdays && s.weekdays.isEmpty) return null;
  var day = dateOnly(after).isBefore(s.startDate) ? s.startDate : dateOnly(after);
  for (var i = 0; i <= horizonDays; i++) {
    final end = s.endDate;
    if (end != null && day.isAfter(end)) return null;
    if (occursOn(s, day)) {
      final at = _at(s, day);
      if (at.isAfter(after)) return at;
    }
    day = DateTime(day.year, day.month, day.day + 1);
  }
  return null;
}
