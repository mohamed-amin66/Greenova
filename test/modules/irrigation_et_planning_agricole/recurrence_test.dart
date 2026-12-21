import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/models/irrigation_models.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/services/recurrence.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/services/reminder_service.dart';

/// Lundi 21 décembre 2026, 9h00.
final monday = DateTime(2026, 12, 21, 9);

IrrigationSchedule schedule({
  IrrigationFrequency frequency = IrrigationFrequency.daily,
  int interval = 2,
  List<int> weekdays = const [],
  DateTime? start,
  DateTime? end,
  int hour = 7,
  int minute = 30,
  int reminder = 15,
  bool active = true,
}) =>
    IrrigationSchedule(
      id: 's1',
      name: 'A3 · Tomates',
      plotName: 'A3',
      cropName: 'Tomates',
      frequency: frequency,
      intervalDays: interval,
      weekdays: weekdays,
      startDate: start ?? monday,
      endDate: end,
      hour: hour,
      minute: minute,
      durationMinutes: 40,
      waterLitres: 800,
      reminderMinutesBefore: reminder,
      isActive: active,
      createdAt: monday,
      updatedAt: monday,
    );

void main() {
  group('occurrences', () {
    test('chaque jour : une occurrence par jour à la bonne heure', () {
      final s = schedule();
      final list = occurrencesBetween(s, monday, monday.add(const Duration(days: 3)));
      // Lundi 7h30 est déjà passé à 9h : mardi, mercredi, jeudi.
      expect(list, [
        DateTime(2026, 12, 22, 7, 30),
        DateTime(2026, 12, 23, 7, 30),
        DateTime(2026, 12, 24, 7, 30),
      ]);
    });

    test('tous les 3 jours à partir de la date de début', () {
      final s = schedule(frequency: IrrigationFrequency.everyNDays, interval: 3, hour: 18, minute: 0);
      final list = occurrencesBetween(s, DateTime(2026, 12, 21), DateTime(2027, 1, 3));
      expect(list.map((d) => d.day), [21, 24, 27, 30, 2]);
      expect(list.every((d) => d.hour == 18), isTrue);
    });

    test('jours fixes : lundi et jeudi uniquement', () {
      final s = schedule(frequency: IrrigationFrequency.weekdays, weekdays: [1, 4]);
      final list = occurrencesBetween(s, DateTime(2026, 12, 21), DateTime(2027, 1, 4));
      expect(list.map((d) => d.weekday).toSet(), {1, 4});
      expect(list.length, 4); // 21, 24, 28, 31 décembre
    });

    test('la date de fin est incluse puis le programme s\'arrête', () {
      final s = schedule(end: DateTime(2026, 12, 23));
      final list = occurrencesBetween(s, DateTime(2026, 12, 21), DateTime(2027, 1, 31));
      expect(list.map((d) => d.day), [21, 22, 23]);
      expect(nextOccurrence(s, DateTime(2026, 12, 23, 8)), isNull);
    });

    test('rien avant la date de début', () {
      final s = schedule(start: DateTime(2027, 1, 10));
      expect(occursOn(s, DateTime(2027, 1, 9)), isFalse);
      expect(nextOccurrence(s, monday), DateTime(2027, 1, 10, 7, 30));
    });

    test('prochaine occurrence : le jour même si l\'heure n\'est pas passée', () {
      final s = schedule(hour: 18, minute: 0);
      expect(nextOccurrence(s, monday), DateTime(2026, 12, 21, 18));
      expect(nextOccurrence(s, DateTime(2026, 12, 21, 18)), DateTime(2026, 12, 22, 18));
    });

    test('jours fixes sans jour choisi : aucune occurrence', () {
      final s = schedule(frequency: IrrigationFrequency.weekdays, weekdays: []);
      expect(nextOccurrence(s, monday), isNull);
    });

    test('tous les N jours traverse le changement d\'année et d\'heure', () {
      final s = schedule(frequency: IrrigationFrequency.everyNDays, interval: 7, start: DateTime(2027, 3, 1));
      final list = occurrencesBetween(s, DateTime(2027, 3, 1), DateTime(2027, 4, 15));
      expect(list.every((d) => d.weekday == DateTime(2027, 3, 1).weekday), isTrue);
      expect(list.every((d) => d.hour == 7 && d.minute == 30), isTrue);
    });
  });

  group('rappels', () {
    test('le rappel sonne N minutes avant et ignore le passé', () {
      final s = schedule(hour: 9, minute: 10, reminder: 15);
      final slots = planReminders([s], monday, windowDays: 2);
      // Aujourd'hui 9h10 - 15 min = 8h55 : déjà passé, ignoré.
      expect(slots.first.fireAt, DateTime(2026, 12, 22, 8, 55));
      expect(slots.first.occurrence, DateTime(2026, 12, 22, 9, 10));
      expect(slots.first.id, reminderIdBase);
    });

    test('l\'arrosage proche dont le rappel est encore à venir est gardé', () {
      final s = schedule(hour: 9, minute: 20, reminder: 15);
      final slots = planReminders([s], monday, windowDays: 1);
      expect(slots.first.fireAt, DateTime(2026, 12, 21, 9, 5));
    });

    test('programmes en pause ignorés, plafond respecté, ids uniques', () {
      final a = schedule();
      final paused = schedule(active: false);
      final slots = planReminders([a, paused], monday, windowDays: 90, max: 10);
      expect(slots.length, 10);
      expect(slots.map((s) => s.id).toSet().length, 10);
      expect(slots.every((s) => s.schedule.isActive), isTrue);
      for (var i = 1; i < slots.length; i++) {
        expect(slots[i].fireAt.isAfter(slots[i - 1].fireAt), isTrue);
      }
    });

    test('texte du rappel lisible', () {
      final slot = planReminders([schedule()], monday, windowDays: 2).first;
      expect(slot.title, 'Irrigation · A3');
      expect(slot.body, contains('40 min'));
      expect(slot.body, contains('800 L'));
    });
  });

  test('sérialisation aller-retour', () {
    final s = schedule(frequency: IrrigationFrequency.weekdays, weekdays: [2, 5], end: DateTime(2027, 2, 1))
        .copyWith(plotLatitude: 36.8, plotLongitude: 10.18);
    final back = IrrigationSchedule.fromMap(s.toMap());
    expect(back.toMap(), s.toMap());
    expect(back.rhythmLabel, 'Mar, Ven à 07h30');
  });
}
