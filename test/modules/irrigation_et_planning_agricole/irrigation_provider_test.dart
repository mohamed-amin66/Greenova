import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/storage/local_json_store.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/models/irrigation_models.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/providers/irrigation_provider.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/repositories/irrigation_repository.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/services/location_service.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/services/reminder_service.dart';

import 'recurrence_test.dart' show schedule;

void main() {
  late DateTime now;
  late MemoryJsonStore store;
  late NoopReminders reminders;
  late IrrigationProvider provider;

  IrrigationProvider build() => IrrigationProvider(
        repository: IrrigationRepository(store),
        reminders: reminders,
        clock: () => now,
      );

  setUp(() async {
    now = DateTime(2026, 12, 21, 9); // lundi
    store = MemoryJsonStore();
    reminders = NoopReminders(supported: true);
    provider = build();
    await provider.load();
  });

  test('créer un programme : sauvegardé, permission demandée, rappels programmés', () async {
    await provider.saveSchedule(schedule(hour: 18, minute: 0));
    expect(provider.schedules, hasLength(1));
    expect(reminders.permitted, isTrue);
    expect(provider.remindersPermitted, isTrue);
    expect(provider.scheduledReminders, greaterThan(0));
    expect(reminders.lastSchedules.single.plotName, 'A3');

    // Les données survivent à un redémarrage de l'application.
    final restarted = build();
    await restarted.load();
    expect(restarted.schedules.single.rhythmLabel, 'Chaque jour à 18h00');
  });

  test('mettre en pause un programme annule ses rappels', () async {
    await provider.saveSchedule(schedule());
    await provider.setScheduleActive('s1', false);
    expect(reminders.lastSchedules, isEmpty);
    expect(provider.scheduledReminders, 0);
    expect(provider.next, isNull);
  });

  test('statuts de l\'agenda : oublié, maintenant, prévu, fait', () async {
    await provider.saveSchedule(schedule(hour: 8, minute: 30, start: DateTime(2026, 12, 18)));
    // 18, 19, 20 déc. : oubliés (aucun enregistrement)
    expect(provider.missed.map((p) => p.at.day), [18, 19, 20]);
    // Aujourd'hui 8h30, il est 9h : à faire maintenant
    final today = provider.today.single;
    expect(today.status, PlannedStatus.dueNow);
    expect(provider.next!.at, DateTime(2026, 12, 21, 8, 30));

    // On note l'arrosage depuis le planning
    final draft = provider.draftFromPlanned(today);
    expect(draft.waterLitres, 800);
    expect(draft.scheduleId, 's1');
    await provider.saveRecord(draft.copyWith(durationMinutes: 50, notes: 'Goutteur bouché rang 3'));
    expect(provider.today.single.status, PlannedStatus.done);
    expect(provider.next!.at, DateTime(2026, 12, 22, 8, 30));
    expect(provider.next!.status, PlannedStatus.upcoming);

    // À 11h30, sans le noter, l'arrosage aurait été considéré comme oublié
    now = DateTime(2026, 12, 21, 11, 31);
    await provider.deleteRecord(draft.id);
    expect(provider.today.single.status, PlannedStatus.missed);
  });

  test('historique filtré par parcelle et par culture + statistiques', () async {
    IrrigationRecord rec(String plot, String crop, DateTime at, double litres) => IrrigationRecord(
          id: '$plot$crop${at.day}',
          plotName: plot,
          cropName: crop,
          performedAt: at,
          durationMinutes: 30,
          waterLitres: litres,
          soilCondition: SoilCondition.dry,
          createdAt: at,
        );
    await provider.saveRecord(rec('A3', 'Tomates', DateTime(2026, 12, 21, 7), 500));
    await provider.saveRecord(rec('A3', 'Tomates', DateTime(2026, 12, 19, 7), 400));
    await provider.saveRecord(rec('B1', 'Oliviers', DateTime(2026, 12, 20, 7), 1200));
    await provider.saveRecord(rec('B1', 'Oliviers', DateTime(2026, 12, 1, 7), 900));

    expect(provider.plotNames, ['A3', 'B1']);
    expect(provider.cropNames, ['Oliviers', 'Tomates']);
    expect(provider.history(plotName: 'A3'), hasLength(2));
    expect(provider.history(cropName: 'Oliviers'), hasLength(2));
    expect(provider.history().first.performedAt.day, 21); // plus récent d'abord

    final week = provider.waterByDay();
    expect(week, hasLength(7));
    expect(week.last.key, DateTime(2026, 12, 21));
    expect(week.last.value, 500);
    expect(week.fold<double>(0, (s, e) => s + e.value), 2100); // le 1er déc. est hors fenêtre

    final summaries = provider.plotSummaries();
    expect(summaries.first.plotName, 'B1');
    expect(summaries.first.litres, 2100);
    expect(summaries.first.count, 2);
    expect(summaries.last.last, DateTime(2026, 12, 21, 7));
  });

  test('supprimer un programme garde l\'historique', () async {
    await provider.saveSchedule(schedule(hour: 8, minute: 0));
    final planned = provider.today.single;
    await provider.saveRecord(provider.draftFromPlanned(planned));
    await provider.deleteSchedule('s1');
    expect(provider.schedules, isEmpty);
    expect(provider.records, hasLength(1));
    expect(provider.records.single.plotName, 'A3');
  });

  test('fichier corrompu : l\'application repart d\'une liste vide', () async {
    store.documents[IrrigationRepository.schedulesDocument] = '{pas du json';
    final p = build();
    await p.load();
    expect(p.schedules, isEmpty);
  });

  test('distance GPS entre deux points', () {
    // Tunis centre → Carthage ≈ 14 km
    final d = distanceMeters(const GeoPoint(36.8065, 10.1815), const GeoPoint(36.8528, 10.3233));
    expect(d, closeTo(13700, 600));
    expect(formatDistance(42.4), '42 m');
    expect(formatDistance(13700), '13,7 km');
  });
}
